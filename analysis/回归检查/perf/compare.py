"""Rebuild adjacent A/B or B/A comparisons from isolated sessions and required reloads."""

import argparse
import re
from statistics import median

if __package__:
    from . import cycles
    from .stats import (
        actors,
        arrival,
        combat,
        fire_casts,
        first_cast,
        first_move,
        left_turn,
        metrics,
        rush_cast,
        validate,
    )
    from .summary import ROOT, checked_saves, read, save_stages
else:
    import cycles
    from stats import (
        actors,
        arrival,
        combat,
        fire_casts,
        first_cast,
        first_move,
        left_turn,
        metrics,
        rush_cast,
        validate,
    )
    from summary import ROOT, checked_saves, read, save_stages


def require(ok, message):
    if not ok:
        raise ValueError(message)


FIRST = ("first", "firstDense")
RUSH = ("rush", "rushDense")
CAST = ("cast", "castDense")
RELOAD = {"gear": "gearReload", "field": "gearReload", "upgrade": "check"}
MODES = FIRST + ("battle", "battleRest", "dense", "fire", "cross") + RUSH + CAST + tuple(RELOAD)


def check_actor_frames(samples, frames):
    """Include observations without a player to keep frame indices aligned."""
    require(
        samples
        and samples[0]["frame"] > 0
        and samples[-1]["frame"] == len(frames)
        and all(
            index == row["frame"] and index <= len(frames) and frames[index - 1][0] == row["t"]
            for index, row in enumerate(samples, samples[0]["frame"])
        ),
        "角色记录有缺帧或错位",
    )


def checked_combat(samples, evidence, frames, summary):
    check_actor_frames(samples, frames)
    observed = combat(samples)
    alive = [sum(unit[1] > 0 for unit in row["enemies"].values()) for row in samples]
    observed.update(
        enabled=next((t for t, _, value in evidence["control"] if value == 1), None),
        terminal=evidence["terminal"],
        firstEnemy=next((row["t"] for row, n in zip(samples, alive) if n), None),
        peakLiving=max(alive),
    )
    for key, value in observed.items():
        require(key in summary and value == summary[key], f"战斗工作量不符 {key}")
    return observed


def check_windows(data, run, frames, times, windows):
    for label, begin, end in windows:
        current = metrics(frames, times[begin], times[end])
        current["top"] = [list(x) for x in current["top"]]
        require(current == run[label], "原始帧和摘要不一致")
        data[label] = current["worst"]


def first_measurements(run, samples, control, events, frames, times, notice):
    kind = run["kind"]
    level = 3 if kind.endswith("Dense") else 2
    require(run["observations"] == dict(left=False, town=True), "未离开和返回城镇")
    start = times[11300]
    arrived = arrival(samples, control, frames, start, level)
    require(arrived == run["arrival"], "实际可控时点与报告不一致")
    fight = run["combat"]
    require(fight["levels"] == [level], "未进入目标关卡")
    data = dict(enabled=arrived["enabled"], notice=notice, cpu=run["cpu"], peak=run["peakMiB"])
    back = ("return", 18400, 23200) if kind in FIRST else ("return", 22500, 27600)
    check_windows(data, run, frames, times, (("entry", 11300, 17100), back))
    if kind in FIRST:
        move = first_move(samples, frames, events, arrived, start)
        move["window"]["top"] = [list(x) for x in move["window"]["top"]]
        require(move == run["firstMove"], "实际位移与报告不一致")
        data.update(
            sent=move["sent"],
            move=move["move"],
            shift=move["shift"],
            clickToShift=move["clickToShift"],
            afterKey=move["window"]["worst"],
            work=(arrived["before"], move["held"], move["x0"], move["x1"]),
        )
        return data
    if kind in RUSH:
        dash = rush_cast(samples, frames, events, arrived, fight, start)
        casts = [dash]
        data.update(
            shift=dash["shift"],
            enemy=dash["enemy"],
            work=(dash["distance"], fight["peakLiving"], len(fight["hurt"])),
        )
    else:
        turn = left_turn(samples, frames, events, arrived, control)
        require(turn == run["turnInput"], "转身与报告不一致")
        casts = first_cast(samples, frames, events[2:], turn["frame"], fight, start, times[19200])
        data.update(
            warm=casts[1]["delay"],
            afterWarm=casts[1]["window"]["worst"],
            work=(turn["held"], turn["wait"], turn["x0"], turn["x1"]),
        )
    for item in casts:
        item["window"]["top"] = [list(x) for x in item["window"]["top"]]
    require(casts == run["casts"], "实际技能与报告不一致")
    data.update(
        clickToCast=casts[0]["clickToCast"],
        cast=casts[0]["delay"],
        afterKey=casts[0]["window"]["worst"],
    )
    return data


def gear_state(rows):
    """The eight switches include removing both items and restoring the first pair."""
    require(
        [row["label"] for row in rows] == ["start", *map(str, range(8)), "again", "reload"],
        "换装、再开或重载观测不全",
    )
    gear = [[n, f"gear-{n}"] for n in (200001001, 201001001, 210001001, 211001001)]
    a, b, c, d = gear
    expected = [
        [None, None],
        [a, None],
        [a, b],
        [c, b],
        [c, d],
        [None, d],
        [None, None],
        [a, None],
        [a, b],
        [a, b],
        [a, b],
    ]
    for row, equipped in zip(rows, expected):
        require(
            row["bag"]
            and row["live"] == row["stored"] == equipped
            and sorted(row["items"])
            == sorted(row["savedItems"])
            == sorted(x for x in gear if x not in equipped),
            "换装或读档后的装备与背包不符",
        )
        require(
            sorted(row["buffs"]) == sorted(rows[0]["buffs"]) and row["spirit"] == rows[0]["spirit"],
            "BUFF 或灵魂不符",
        )
    require(
        rows[0]["stats"] == rows[6]["stats"]
        and rows[0]["stats"][-1] < rows[2]["stats"][-1] < rows[4]["stats"][-1],
        "穿脱战力不符",
    )
    for row in rows[-3:]:
        require(
            row["stats"] == rows[2]["stats"] and row["equipmentBuffs"] == rows[2]["equipmentBuffs"],
            "重复装备、重开或读档的属性不符",
        )


def gear_measurements(run, folder, frames, times, restart):
    gear_state(read(folder / "gear.json") + read(restart / "gear.json"))
    ops = [t for t, cmd, *_ in run["steps"] if cmd in ("r3-wear", "gear-off")]
    opener = ["click", "btn_bb"]
    for label in ("closed", "closedAgain"):
        require(read(folder / f"obs-{label}.json") is False, "背包关闭失败")
    if run["kind"] == "field":
        opener = ["key", "keyUp", 67]
        samples = list(actors(folder / "actors.csv"))
        check_actor_frames(samples, frames)
        state = combat(samples)
        require(
            not read(folder / "obs-left.json")
            and read(folder / "obs-town.json")
            and state["levels"] == [2]
            and not state["hurt"]
            and not any(hp > 0 for row in samples for _, hp, *_ in row["enemies"].values()),
            "未进入朱雀街空场或未回镇",
        )
    opens = [t for t, *cmd in run["steps"] if cmd == opener]
    require(len(ops) == 8 and len(opens) == 2, "穿脱或开包步骤数不符")
    saves = checked_saves(read(folder / "saves.json"), run)

    def worst(t):
        window = metrics(frames, times[t], times[t] + 1500)
        window["top"] = [list(r) for r in window["top"]]
        require(window == run["windows"][str(t)], "换装帧统计不一致")
        return window["worst"]

    peaks = [worst(t) for t in ops]
    starts = [times[t] for t in ops]
    require(all(b - a >= 1500 for a, b in zip(starts, starts[1:])), "操作窗口重叠")
    active = [(t, dt) for t, dt in frames if any(start < t <= start + 1500 for start in starts)]
    slow = [(t, dt) for t, dt in active if dt >= 100]
    return dict(
        openBag=worst(opens[0]),
        reopen=worst(opens[1]),
        typical=median(peaks),
        worst=max(peaks),
        over50=sum(dt >= 50 for _, dt in active),
        over100=len(slow),
        slowMs=sum(dt for _, dt in slow),
        overlap=sum(sum(save_stages(saves, t - dt, t)) for t, dt in slow),
        saves=run["saveMs"],
        cpu=run["cpu"],
        peak=run["peakMiB"],
        work=(len(active), len(saves), run["saveBytes"], peaks),
    )


def upgrade_measurements(data, evidence, frames, restart, saves):
    rewards = evidence["rewards"]
    require(len(rewards) > 1 and rewards[0][2:4] == [6, 699], "升级起点不符")
    t, n, level, _, _ = rewards[1]
    end = read(restart / "state-reload.json")
    require(
        level == rewards[-1][2] == end["level"] == 7 and end["diskExp"] == rewards[-1][3],
        "升级或重载经验不符",
    )
    require(
        1 < n <= len(frames) - 2
        and frames[n - 1][0] == t
        and any(row[1] == n for row in evidence["terminal"]),
        "未对齐升级帧与死亡事件",
    )
    duration = frames[n - 1][1]
    data.update(
        level=duration,
        three=sum(row[1] for row in frames[n - 1 : n + 2]),
        overlap=sum(save_stages(saves, t - duration, t)),
        work=(*data["work"], n, sum(row[1] == n for row in evidence["terminal"]), end["diskExp"]),
    )


def checked_session(run, folder):
    require(run["exit"] == 0 and read(folder / "process.json")["exit"] == 0, "进程退出异常")
    require(not (folder / "trace.json").exists(), "诊断版不得参与性能对照")
    require(not (folder / "gpu.json").exists(), "GPU 观察轮不纳入计时对比")
    result = read(folder / "result.json")
    require(
        result == run["result"]
        and result["entry"] == "Preload"
        and result["configs"] == 225
        and not any(result[k] for k in ("errors", "blocked", "denied", "requests")),
        "初始化或离线边界异常",
    )
    frames = read(folder / "frames.json")
    times = validate(frames, read(folder / "marks.json"), run["steps"])
    require({str(k): v for k, v in times.items()} == run["times"], "步骤时间不一致")
    require(not any(row[1] == "shot" for row in run["steps"]), "计时窗口包含截图")
    return frames, times


def measurements(run, folder, restart=None):
    frames, times = checked_session(run, folder)
    if run["kind"] in cycles.COUNTS or run["kind"] == "battleRest":
        samples = list(actors(folder / "actors.csv"))
        check_actor_frames(samples, frames)
        return cycles.measure(run, folder, samples, frames, times)
    if run["kind"] in ("gear", "field"):
        return gear_measurements(run, folder, frames, times, restart)
    event = (folder / "events.log").read_text(encoding="utf-8", errors="replace")
    (notice,) = re.findall(r"NF_START_BATTLE,(\d+)", event)
    samples = list(actors(folder / "actors.csv"))
    raw = read(folder / "combat.json")
    evidence = checked_combat(samples, raw, frames, run["combat"])
    if run["kind"] in FIRST + RUSH + CAST:
        return first_measurements(
            run, samples, raw["control"], read(folder / "inputs.json"), frames, times, int(notice)
        )
    if "arrival" in run:
        arrived = arrival(samples, raw["control"], frames, times[11300], evidence["levels"][0])
        require(arrived == run["arrival"], "实际可控时点与报告不一致")
    start = times[11300]
    require(
        evidence.get("enabled")
        and evidence.get("firstEnemy")
        and evidence["peakLiving"] > 0
        and evidence["levels"] == ([3] if run["kind"] in ("dense", "fire") else [2])
        and evidence["combo"]
        and (evidence["hits"] or evidence["terminal"])
        and evidence["spent"],
        "没有进入指定关卡、命中或耗蓝的证据",
    )
    data = {}
    check_windows(
        data,
        run,
        frames,
        times,
        (
            ("entry", 11300, 17100),
            ("controls", 18000, 38300),
            ("return", 42900, 48700),
        ),
    )
    data.update(
        notice=int(notice),
        enabled=evidence["enabled"] - start,
        enemy=evidence["firstEnemy"] - start,
        cpu=run["cpu"],
        peak=run["peakMiB"],
    )
    if run["kind"] == "fire":
        require(
            [step for step in run["steps"] if step[1] == "key" and step[-1] == 76]
            == [
                [t + dt, "key", change, 76]
                for t in (19300, 26650)
                for dt, change in ((0, "keyDown"), (250, "keyUp"))
            ],
            "两次 L 的按下和释放不符",
        )
        casts = fire_casts(samples, evidence, frames, times)
        require(casts == run["fire"], "火魔斩复算与报告不符")
        first, second = casts
        data.update(
            firstL=first["latency"],
            repeatL=second["latency"],
            firstFull=first["full"]["worst"],
            repeatFull=second["full"]["worst"],
            landed=second["firstHit"],
            work=(
                first["count"],
                second["count"],
                len(second["targets"]),
                second["combo"],
                len(evidence["hurt"]),
            ),
        )
        return data
    releases = []
    for key in (27500, 31500):
        sent = times[key]
        releases.append(
            next(
                (
                    str(ms - sent)
                    for ms, _, loss, state in evidence["spent"]
                    if sent <= ms < sent + 1500 and state == 72 and loss > 0
                ),
                "缺失",
            )
        )
    data["work"] = (
        evidence["peakLiving"],
        len(evidence["terminal"]),
        len(evidence["hurt"]),
        "/".join(releases),
    )
    if run["kind"] == "upgrade":
        require(raw["rewards"] == run["combat"]["rewards"], "角色升级记录与报告不一致")
        upgrade_measurements(
            data, raw, frames, restart, checked_saves(read(folder / "saves.json"), run)
        )
    return data


def load(prefixes, root=ROOT):
    previous = None
    sessions = set()
    runs = []
    for key in prefixes:
        require(re.fullmatch("[0-9a-f]{4,32}", key), "请输入至少四位报告前缀")
        (path,) = (root / "reports").glob("ZaomengRegression-" + key + "*.json")
        p = read(path)
        require(
            p.get("exit") == 0
            and p.get("workerExit") == 0
            and p["ok"]
            and p["保护检查"]["变化路径"] == []
            and p["保护检查"]["对比路径数"] > 0,
            "报告无效或保护变化",
        )
        require(not p.get("treeProbe"), "进程树观察轮不纳入计时对比")
        require(not p.get("gpuProbe"), "GPU 观察轮不纳入计时对比")
        digest = p["sha256"]
        require(
            re.fullmatch("[0-9a-f]{64}", digest) and p["game"] == "game-" + digest[:16] + ".swf",
            "版本不符",
        )
        require(
            (p["mode"] in MODES or p["mode"] in cycles.COUNTS) and p["runs"],
            "不支持该模式或缺少计时轮",
        )
        reload_kind = RELOAD.get(p["mode"])
        stride = 2 if reload_kind else 1
        require(len(p["runs"]) % stride == 0, "缺少重启会话")
        for run in p["runs"]:
            name = run["session"]
            require(re.fullmatch("run-[0-9a-f]{12}", name) and name not in sessions, "会话名异常或重复")
            sessions.add(name)
        directory = root / "造梦西游4/sessions"
        for index in range(0, len(p["runs"]), stride):
            run = p["runs"][index]
            restart = restart_steps = None
            if reload_kind:
                check = p["runs"][index + 1]
                require(check["kind"] == reload_kind, "重启会话类型不符")
                restart = directory / check["session"]
                restart_steps = check["steps"]
                checked_session(check, restart)
                checked_saves(read(restart / "saves.json"), check)
            env = (
                p["mode"],
                p["fixture"],
                p["system"],
                p["python"],
                p["dpi"],
                run["steps"],
                restart_steps,
                p.get("probeSource"),
            )
            require(
                run["kind"] == p["mode"] and (previous is None or previous == env),
                "夹具、系统、模式或操作序列不同",
            )
            previous = env
            data = measurements(run, directory / run["session"], restart)
            runs.append((digest, key + "." + str(index + 1), data))
    return runs


def pair(runs, baseline):
    hashes = {x[0] for x in runs}
    require(len(hashes) == 2 and len(runs) % 2 == 0 and runs, "需要两版及完整的相邻配对")
    (a_hash,) = (s for s in hashes if s.startswith(baseline))
    result = []
    for i in range(0, len(runs), 2):
        a, b = runs[i : i + 2]
        require(a[0] != b[0], "相邻两轮不是 A/B 或 B/A")
        result.append((a, b) if a[0] == a_hash else (b, a))
    return result


def describe(pairs):
    print("A", pairs[0][0][0], "\nB", pairs[0][1][0])
    if "finalEntry" in pairs[0][0][2]:
        fields = tuple(k for k in pairs[0][0][2] if k != "work")
        print(
            "entry、second、finalEntry 为首次、第二次和末次进关最大。firstWrite 为首次回图最大帧与写入重叠毫秒。"
        )
        if "growthWS" in pairs[0][0][2]:
            print("battleRest 的 growth 为第五圈与第一圈静置末段低点之差，early 为首尾两圈的早期低点。")
        print("回图按 1.5 秒窗口最大值汇总。last 为末次静置低点，内存为 MiB。阈值次数合计各圈全段。")
        print(
            "工作量为圈数、连续帧中可见的敌方掉血次数、确认死亡数、自身掉血次数、写入数、逐圈回图最大和对应写入重叠。"
        )
    elif "firstL" in pairs[0][0][2]:
        fields = (
            "entry",
            "enabled",
            "firstL",
            "firstFull",
            "repeatL",
            "repeatFull",
            "landed",
            "controls",
            "return",
            "cpu",
            "peak",
        )
        print(
            "firstL、repeatL 是两次 L 至动作 75 且扣蓝 66 的间隔。Full 为按下至收招的最长帧。landed 从再次起手到出现敌方掉血或死亡。"
        )
        print("工作量依次是两次动作的观测帧数、第二次命中目标数、最高连击和全程自身掉血次数。")
    elif "openBag" in pairs[0][0][2]:
        fields = (
            "openBag",
            "reopen",
            "typical",
            "worst",
            "over50",
            "over100",
            "slowMs",
            "overlap",
            "saves",
            "cpu",
            "peak",
        )
        print(
            "八步 1.5 秒窗口最大间隔的中位和最大值为 typical、worst。over50、over100 含等号，slowMs 和 overlap 为 ≥100 ms 的间隔与其中写入重叠总长。"
        )
        print(
            "saves 是主会话写入总耗时。工作量依次为窗口内间隔数、主会话写入次数、写入字节和各步最长帧。"
        )
    elif "clickToShift" in pairs[0][0][2]:
        fields = (
            "entry",
            "notice",
            "enabled",
            "sent",
            "move",
            "shift",
            "clickToShift",
            "afterKey",
            "return",
            "cpu",
            "peak",
        )
        print("工作量依次为角色出现前的观测帧数、按住 D 的时长、起点 x 与释放帧 x。")
        print(
            "sent 为选关至按下。move、shift 为按下至动作、位移。clickToShift 为选关至位移。afterKey 为按下后 1.5 秒最大间隔。"
        )
    elif "clickToCast" in pairs[0][0][2]:
        extra = ("shift", "enemy") if "enemy" in pairs[0][0][2] else ("warm", "afterWarm")
        fields = (
            "entry",
            "notice",
            "enabled",
            "clickToCast",
            "cast",
            "afterKey",
            *extra,
            "return",
            "cpu",
            "peak",
        )
        print(
            "clickToCast 为选关至首次耗蓝并进入动作 72。cast 为首次按 U 至上述动作，afterKey 为其后 1.5 秒最大间隔。"
        )
        if "enemy" in extra:
            print("shift 和 enemy 均从按 U 起算。工作量依次为向前位移最大值、峰值活敌和掉血次数。")
        else:
            print(
                "warm 和 afterWarm 为第二次 U 至动作与按下后 1.5 秒最大间隔。工作量为按 A 时长、松开至按 U、起点与转身后 x。"
            )
    else:
        fields = ("entry", "enabled", "notice", "enemy", "controls", "return", "cpu", "peak")
        print(
            "按输入顺序相邻配对。版内工作量依次为峰值活敌、确认死亡、掉血次数、两次 U 至动作 72 耗蓝的毫秒数。缺失不计释放成功。"
        )
        if "level" in pairs[0][0][2]:
            fields += ("level", "three", "overlap")
            print(
                "level 是升级间隔，three 包括后两帧，overlap 为升级间隔内的写入时间。工作量另附帧号、同帧死亡及重载经验。"
            )
    for a, b in pairs:
        print(a[1], b[1], "工作量", a[2]["work"], b[2]["work"])
    print(
        "各对 A/B/差，A 中位和范围，B 中位和范围，配对差中位。用时单位为毫秒，CPU 为秒，峰值为 MiB，over50 和 over100 为次数。"
    )
    for field in fields:
        values = [(a[2][field], b[2][field]) for a, b in pairs]
        one, two = zip(*values)
        print(
            field,
            *[f"{a:.2f}/{b:.2f}/{b - a:+.2f}" for a, b in values],
            *[f"{median(g):.2f} [{min(g):.2f},{max(g):.2f}]" for g in (one, two)],
            f"{median(b - a for a, b in values):+.2f}",
        )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="复核配对进关时间、动作和工作量")
    parser.add_argument("--baseline", required=True, help="A 的 SWF 哈希前缀")
    parser.add_argument("prefixes", nargs="+", help="按运行顺序输入报告前缀，自动展开 --repeat")
    args = parser.parse_args()
    describe(pair(load(args.prefixes), args.baseline))
