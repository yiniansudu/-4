"""Compare consecutive A/B or B/A process pairs from the isolated battle runner."""

import argparse
import re
from statistics import median

if __package__:
    from .stats import actors, arrival, first_move, metrics, validate
    from .summary import ROOT, read
else:
    from stats import actors, arrival, first_move, metrics, validate
    from summary import ROOT, read


def require(ok, message):
    if not ok:
        raise ValueError(message)


def first_measurements(run, folder, frames, times, notice):
    level = 2 if run["kind"] == "first" else 3
    require(run["observations"] == dict(left=False, town=True), "未离开和返回城镇")
    start = times[11300]
    samples = list(actors(folder / "actors.csv"))
    evidence = read(folder / "combat.json")
    arrival_data = arrival(samples, evidence["control"], frames, start, level)
    require(arrival_data == run["arrival"], "实际可控时点与报告不一致")
    move = first_move(samples, frames, read(folder / "inputs.json"), arrival_data, start)
    move["window"]["top"] = [list(x) for x in move["window"]["top"]]
    require(move == run["firstMove"], "实际位移与报告不一致")
    require(run["combat"]["levels"] == [level], "未进入目标关卡")
    data = dict(
        enabled=arrival_data["enabled"],
        notice=notice,
        sent=move["sent"],
        move=move["move"],
        shift=move["shift"],
        clickToShift=move["clickToShift"],
        afterKey=move["window"]["worst"],
        cpu=run["cpu"],
        peak=run["peakMiB"],
        work=(arrival_data["before"], move["held"], move["x0"], move["x1"]),
    )
    for label, begin, end in (("entry", 11300, 17100), ("return", 18400, 23200)):
        current = metrics(frames, times[begin], times[end])
        current["top"] = [list(x) for x in current["top"]]
        require(current == run[label], "原始帧和摘要不一致")
        data[label] = current["worst"]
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
    if run["kind"] in ("first", "firstDense"):
        return first_measurements(run, folder, frames, times, int(notice))
    evidence = run["combat"]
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
    for label, begin, end in (
        ("entry", 11300, 17100),
        ("controls", 18000, 38300),
        ("return", 42900, 48700),
    ):
        current = metrics(frames, times[begin], times[end])
        current["top"] = [list(x) for x in current["top"]]
        require(current == run[label], "原始帧和摘要不一致")
        data[label] = current["worst"]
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
            p["mode"] in ("battle", "dense", "first", "firstDense") and p["runs"],
            "仅比较 battle、dense、first 或 firstDense 的有效计时轮",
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
