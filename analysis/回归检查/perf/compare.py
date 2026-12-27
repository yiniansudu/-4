"""Compare consecutive A/B or B/A process pairs from the isolated battle runner."""

import argparse
import re
from statistics import median

if __package__:
    from .stats import (
        actors,
        arrival,
        combat,
        first_cast,
        first_move,
        left_turn,
        metrics,
        rush_cast,
        validate,
    )
    from .summary import ROOT, read
else:
    from stats import (
        actors,
        arrival,
        combat,
        first_cast,
        first_move,
        left_turn,
        metrics,
        rush_cast,
        validate,
    )
    from summary import ROOT, read


def require(ok, message):
    if not ok:
        raise ValueError(message)


FIRST = ("first", "firstDense")
RUSH = ("rush", "rushDense")
CAST = ("cast", "castDense")
MODES = FIRST + ("battle", "dense") + RUSH + CAST


def checked_combat(samples, evidence, frames, summary):
    """Replay the rows used for workload comparisons, including frames without a player."""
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


def measurements(run, folder):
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
        and evidence["levels"] == ([2] if run["kind"] == "battle" else [3])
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
    data.update(
        notice=int(notice),
        enabled=evidence["enabled"] - start,
        enemy=evidence["firstEnemy"] - start,
        cpu=run["cpu"],
        peak=run["peakMiB"],
    )
    data["work"] = (
        evidence["peakLiving"],
        len(evidence["terminal"]),
        len(evidence["hurt"]),
        "/".join(releases),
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
        require(not p.get("gpuProbe"), "GPU 观察轮不纳入计时对比")
        digest = p["sha256"]
        require(
            re.fullmatch("[0-9a-f]{64}", digest) and p["game"] == "game-" + digest[:16] + ".swf",
            "版本不符",
        )
        require(
            p["mode"] in MODES and p["runs"],
            "仅比较常规战斗、首键、突进或空放的有效计时轮",
        )
        for i, run in enumerate(p["runs"], 1):
            env = (
                p["mode"],
                p["fixture"],
                p["system"],
                p["python"],
                p["dpi"],
                run["steps"],
                p.get("probeSource"),
            )
            require(
                run["kind"] == p["mode"] and (previous is None or previous == env),
                "夹具、系统、模式或操作序列不同",
            )
            previous = env
            name = run["session"]
            require(re.fullmatch("run-[0-9a-f]{12}", name) and name not in sessions, "会话名异常或重复")
            sessions.add(name)
            data = measurements(run, root / "造梦西游4/sessions" / name)
            runs.append((digest, key + "." + str(i), data))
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
    if "clickToShift" in pairs[0][0][2]:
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
    for a, b in pairs:
        print(a[1], b[1], "工作量", a[2]["work"], b[2]["work"])
    print("各对 A/B/差，A 中位和范围，B 中位和范围，配对差中位。单位为毫秒，CPU 为秒，峰值为 MiB。")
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
