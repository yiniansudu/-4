"""Rebuild transition, save and memory measures from an uninstrumented single process."""

from statistics import median

if __package__:
    from .stats import align, checked_usage, combat, metrics
    from .summary import checked_saves, read, save_stages
else:
    from stats import align, checked_usage, combat, metrics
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


def check_battle_steps(steps):
    for i in range(5):
        offset = i * 54000
        required = {
            11300: ["click", "s2"],
            11500: ["perf", True],
            38300: ["key", "keyUp", 67],
            41000: ["key", "keyUp", 67],
            42900: ["key", "keyUp", 13],
            64800: ["checkpoint"],
        }
        for t in (27500, 31500):
            required[t] = ["key", "keyDown", 85]
            required[t + 350] = ["key", "keyUp", 85]
        for t, label in (
            (17100, "left"),
            (40000, "bag"),
            (48700, "town"),
            (49500, "closed"),
            (61300, "rest"),
        ):
            if steps.get(t + offset, [])[:2] != ["exists", label + str(i)]:
                raise ValueError("缺少实战状态检查")
        if any(steps.get(t + offset) != args for t, args in required.items()):
            raise ValueError("实战输入或静置步骤不符")


def verify_battle(fight, presses):
    if (
        fight["levels"] != [2]
        or fight["peakLiving"] != 3
        or fight["deaths"] != 6
        or fight["combo"] <= 0
        or 41 not in fight["states"]
        or fight["position"][0] >= fight["position"][1]
        or len(fight["spent"]) != 2
        or len(presses) != 2
    ):
        raise ValueError("朱雀街实战未达到六次死亡、两次 U 和连击条件")
    for event, (press, release) in zip(fight["spent"], presses):
        verify_cycle(dict(levels=fight["levels"], spent=[event]), 2, press, release)


def battle_rest(samples, frames, usage, offset, times, observations, deaths):
    """Return one early and one late low point for each fully matched encounter."""
    check_deaths(samples, deaths)
    result = []
    for i in range(5):
        labels = ("left", "bag", "town", "closed", "rest")
        if [observations[name + str(i)] for name in labels] != [False, True, True, False, True]:
            raise ValueError("未按顺序实战、开关背包并回到城镇")
        shift = i * 54000
        start, back, town, rest, end = [times[x + shift] for x in (11300, 42900, 48700, 61300, 64800)]
        rows = [x for x in samples if start < x["t"] <= end]
        combatants = [x for x in rows if x["t"] < back]
        fight = combat(combatants)
        fight["deaths"] = sum(start < t < back for t, *_ in deaths)
        fight["peakLiving"] = max(
            sum(unit[1] > 0 for unit in x["enemies"].values()) for x in combatants
        )
        presses = [(times[x + shift], times[x + 350 + shift]) for x in (27500, 31500)]
        verify_battle(fight, presses)
        if any(x["state"] != -1 for x in rows if x["t"] > town - 2250):
            raise ValueError("回图静置时仍有战斗角色")
        result.append(
            dict(
                fight=fight,
                whole=metrics(frames, start, end),
                entry=metrics(frames, start, times[17100 + shift]),
                controls=metrics(frames, times[18000 + shift], times[38300 + shift]),
                back=metrics(frames, back, town),
                early=resting(rows, usage, town - 2250, town, offset),
                **resting(rows, usage, rest, end, offset),
            )
        )
        for key in ("whole", "entry", "controls", "back"):
            window = result[-1][key]
            window["top"] = [list(item) for item in window["top"]]
    return result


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
    rows = checked_usage(usage)
    offset, spread = align(marks.get("clocks", []), usage["created"])
    if (
        len(entries) != (5 if kind == "battleRest" else COUNTS[kind])
        or usage["pid"] != run["pid"]
        or offset != run["alignOffsetMs"]
        or spread != run["clockSpreadMs"]
        or rows[-1][1] - rows[0][1] != run["cpu"]
        or rows[-1][4] / 1048576 != run["peakMiB"]
    ):
        raise ValueError("循环次数、进程采样或时钟对齐记录不符")
    saves = checked_saves(read(folder / "saves.json"), run)
    steps = {t: args for t, *args in run["steps"]}
    deaths = read(folder / "combat.json")["terminal"]
    if kind == "battleRest":
        check_battle_steps(steps)
        observed = {
            name + str(i): read(folder / f"obs-{name}{i}.json")
            for i in range(5)
            for name in ("left", "bag", "town", "closed", "rest")
        }
        raw = battle_rest(samples, frames, rows, offset, times, observed, deaths)
        if observed != run["observations"] or entries != raw or len(deaths) != 30:
            raise ValueError("朱雀街实战原始记录与摘要不符")
        returns = [return_peak(frames, saves, times[42900 + i * 54000]) for i in range(5)]
        peaks, overlaps = zip(*returns)
        result = totals(run, deaths, saves, peaks, overlaps)
        first, last = entries[0], entries[-1]
        result.update(
            earlyFirstWS=first["early"]["wsMiB"],
            earlyLastWS=last["early"]["wsMiB"],
            firstWS=first["wsMiB"],
            growthWS=last["wsMiB"] - first["wsMiB"],
            growthPrivate=last["privateMiB"] - first["privateMiB"],
            growthHeap=(last["heapKiB"] - first["heapKiB"]) / 1024,
            growthHandles=last["handles"] - first["handles"],
            battleMax=max(x["controls"]["worst"] for x in entries),
            battleOver100=sum(x["controls"]["over100"] for x in entries),
        )
        return result
    check_deaths(samples, deaths)
    peaks = []
    overlaps = []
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
    return totals(run, deaths, saves, peaks, overlaps)


def totals(run, deaths, saves, peaks, overlaps):
    entries = run["cycles"]
    hits = sum(len(x["fight"]["hits"]) for x in entries)
    hurt = sum(len(x["fight"]["hurt"]) for x in entries)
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
