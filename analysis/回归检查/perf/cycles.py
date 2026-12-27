"""Rebuild transition, save and memory measures from an uninstrumented single process."""

from statistics import median

if __package__:
    from .stats import align, combat, metrics
    from .summary import checked_saves, read, save_stages
else:
    from stats import align, combat, metrics
    from summary import checked_saves, read, save_stages

COUNTS = {"reentry": 2, "cross": 3, "long": 10, "endurance": 20, "soak": 50}


def resting(samples, usage, start, end, offset):
    heap = [r["heap"] for r in samples if start < r["t"] <= end]
    rows = [r for r in usage if start < r[0] + offset <= end]
    if len(rows) < 10 or not heap:
        raise ValueError("缺少静置样本")
    return dict(
        restSamples=len(rows),
        heapKiB=min(heap),
        wsMiB=min(r[2] for r in rows) / 1048576,
        privateMiB=min(r[3] for r in rows) / 1048576,
        handles=min(r[5] for r in rows),
    )


def verify_cycle(fight, level, press, release):
    if fight["levels"] != [level] or len(fight["spent"]) != 1:
        raise ValueError("关卡或用蓝次数不符")
    when, _, cost, action = fight["spent"][0]
    if cost != 19 or action != 72 or not (press < release and press <= when < press + 1500):
        raise ValueError("U 未对应动作 72 和实际扣蓝")


def return_peak(frames, saves, sent):
    """Choose the earliest maximum, matching the frame-end convention."""
    end, peak = max(((t, dt) for t, dt in frames if sent < t <= sent + 1500), key=lambda row: row[1])
    return peak, sum(save_stages(saves, end - peak, end))


def check_deaths(samples, events):
    """A death must refer to a live enemy in the immediately preceding sample."""
    seen = set()
    for t, frame, uid, enemy, life, _ in events:
        i = frame - samples[0]["frame"]
        if (
            not 0 < i < len(samples)
            or samples[i]["t"] != t
            or life <= 0
            or samples[i - 1]["enemies"].get(uid, ())[:2] != (enemy, life)
            or (frame, uid) in seen
        ):
            raise ValueError("确认死亡和上一帧敌人不符")
        seen.add((frame, uid))


def measure(run, folder, samples, frames, times):
    kind = run["kind"]
    entries = run["cycles"]
    marks = read(folder / "marks.json")
    usage = read(folder / "usage.json")
    rows = usage["rows"]
    offset, spread = align(marks.get("clocks", []), usage["created"])
    if (
        len(entries) != COUNTS[kind]
        or usage["pid"] != run["pid"]
        or offset != run["alignOffsetMs"]
        or spread != run["clockSpreadMs"]
        or len(rows) < 2
        or any(x[0] >= y[0] for x, y in zip(rows, rows[1:]))
        or rows[-1][1] - rows[0][1] != run["cpu"]
        or rows[-1][4] / 1048576 != run["peakMiB"]
    ):
        raise ValueError("循环次数、进程采样或时钟对齐记录不符")
    saves = checked_saves(read(folder / "saves.json"), run)
    steps = {t: args for t, *args in run["steps"]}
    deaths = read(folder / "combat.json")["terminal"]
    check_deaths(samples, deaths)
    peaks = []
    overlaps = []
    hits = hurt = 0
    for i, data in enumerate(entries):
        plan = 11300 + i * 24500
        level = 3 if kind == "cross" and i % 2 else 2
        if not (
            steps[plan] == ["click", f"s{level}"]
            and steps[plan + 5600] == ["key", "keyDown", 68]
            and steps[plan + 8400] == ["key", "keyUp", 68]
            and steps[plan + 8750] == ["key", "keyDown", 85]
            and steps[plan + 9100] == ["key", "keyUp", 85]
            and steps[plan + 11500] == ["key", "keyUp", 13]
            and steps[plan + 16600] == ["click", "btn_bb"]
            and steps[plan + 18700][0] == "nth"
            and steps[plan + 18700][-2:] == ["btn_close", 0]
            and steps[plan + 24000] == ["checkpoint"]
        ):
            raise ValueError("缺少选关、技能、回图或静置操作")
        begin, entered, sent, closed, last = [times[plan + dt] for dt in (0, 5200, 11500, 20500, 24000)]
        for key, expected in (("left", False), ("town", True), ("bag", True), ("closed", False)):
            name = key + str(i)
            if (
                read(folder / ("obs-" + name + ".json")) is not expected
                or run["observations"][name] is not expected
            ):
                raise ValueError("进出关或背包状态不符")
        fight = combat([s for s in samples if begin < s["t"] < sent])
        verify_cycle(fight, level, times[plan + 8750], times[plan + 9100])
        values = resting(samples, rows, closed, last, offset)
        if data["fight"] != fight or any(data.get(k) != v for k, v in values.items()):
            raise ValueError("战斗或静置低点与原始数据不符")
        for label, stop in (("entry", entered), ("whole", last)):
            window = metrics(frames, begin, stop)
            window["top"] = [list(x) for x in window["top"]]
            if data[label] != window:
                raise ValueError("进关或循环的原始帧与统计不一致")
        peak, overlap = return_peak(frames, saves, sent)
        peaks.append(peak)
        overlaps.append(overlap)
        hits += len(fight["hits"])
        hurt += len(fight["hurt"])
    last = entries[-1]
    return dict(
        entry=entries[0]["entry"]["worst"],
        second=entries[1]["entry"]["worst"],
        finalEntry=last["entry"]["worst"],
        firstReturn=peaks[0],
        firstWrite=overlaps[0],
        medianReturn=median(peaks),
        maxReturn=max(peaks),
        over50=sum(c["whole"]["over50"] for c in entries),
        over100=sum(c["whole"]["over100"] for c in entries),
        saves=run["saveMs"],
        cpu=run["cpu"],
        peak=run["peakMiB"],
        lastWS=last["wsMiB"],
        lastPrivate=last["privateMiB"],
        lastHeap=last["heapKiB"] / 1024,
        lastHandles=last["handles"],
        work=(len(entries), hits, len(deaths), hurt, len(saves), tuple(peaks), tuple(overlaps)),
    )
