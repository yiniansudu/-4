"""Summarize immutable performance reports and optional diagnostic traces."""

import argparse
import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "sandbox"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def trace_events(folder):
    path = folder / "trace.json"
    if not path.is_file():
        return []
    trace = read(path)
    if trace["overflow"] or len(trace["rows"]) % 5:
        raise ValueError("诊断缓冲区不完整")
    it = iter(trace["rows"])
    return list(zip(it, it, it, it, it))


def key_events(marks, events):
    """Bound each match by the next input. Never count a later repeat as a missed stroke."""
    inputs = [(t, step[3], step[2]) for t, _, step, _ in marks if step[1] == "key"]
    for i, (t, code, action) in enumerate(inputs):
        if action != "keyDown":
            continue
        until = min(t + 1500, inputs[i + 1][0]) if i + 1 < len(inputs) else t + 1500
        seen = next(
            (
                (a - t, b - a)
                for name, a, b, key, down in events
                if name == "handKey" and key == code and down and t <= a < until
            ),
            None,
        )
        yield (t, code, seen)


def attribution(trace, start, end):
    groups = defaultdict(list)
    for tag, t0, t1, value, extra in trace:
        if start <= t0 < end:
            groups[tag].append((t1 - t0, t0, value, extra))
    for tag, events in sorted(groups.items(), key=lambda item: -sum(x[0] for x in item[1])):
        total = sum(x[0] for x in events)
        worst = max(events, key=lambda x: x[0])
        print(tag, len(events), total, worst)
        if tag == "checks":
            print("精检调用、碰撞回调配对", sum(x[2] for x in events), sum(x[3] for x in events))
        if tag == "collision":
            print("候选配对", sum(x[2] for x in events))
        if tag == "route":
            routes = defaultdict(list)
            for _, _, data, _ in events:
                routes[data[1]].append(data)
            print("方向、非空调用、双方最大数、配对/精检/人物/相交/逐像素/通过/回调/检测毫秒/回调毫秒")
            for name, rows in sorted(routes.items()):
                print(
                    name,
                    len(rows),
                    max(r[2] for r in rows),
                    max(r[3] for r in rows),
                    [sum(row[i] for row in rows) for i in range(4, 13)],
                )
        if tag in ("buildRes", "buildResourceByMan", "updateHP", "onKeyDown"):
            print("明细", events[:25])


def session(folder, log, detail):
    frames = read(folder / "frames.json")
    marks = read(folder / "marks.json")["steps"]
    usage = read(folder / "usage.json")["rows"]
    origin = marks[2][0]
    if detail:
        print("时间戳、帧号、计划操作、累计写档", marks)
        events = trace_events(folder)
        attribution(events, origin, frames[-1][0])
        if any(e[0] == "handKey" for e in events):
            print("派发毫秒、键值、至 handKey 的毫秒及处理耗时", list(key_events(marks, events))[:30])
    if len(usage) > 1:
        # Reports predating the common clock used the last process sample.
        offset = log.get("alignOffsetMs", frames[-1][0] - usage[-1][0])
        window = [u for u in usage if origin <= u[0] + offset <= frames[-1][0]]
        if window:
            print(
                "工作集低点/峰值、私有提交峰值、句柄峰值",
                round(min(x[2] for x in window) / 1048576, 1),
                round(max(x[2] for x in window) / 1048576, 1),
                round(max(x[3] for x in window) / 1048576, 1),
                max(x[5] for x in window),
            )
    if detail:
        for t, dt in sorted((x for x in frames if x[0] > origin), key=lambda x: -x[1])[:5]:
            nearby = [
                (key, a, b, value)
                for key, a, b, value, _ in events
                if a < t and b >= t - dt and b - a >= 2
            ]
            nearby.sort(key=lambda e: e[1] - e[2])
            print(
                "慢帧",
                t - dt,
                t,
                dt,
                "前一操作",
                max((m for m in marks if m[0] <= t), key=lambda m: m[0]),
                "阶段",
                nearby[:6],
            )


def describe(path, detail=False):
    report = read(path)
    protected = report.get("保护检查", {})
    ok = (
        report.get("ok")
        and not report.get("exit")
        and not report.get("workerExit")
        and protected.get("变化路径") == []
    )
    print(path.stem, report.get("mode"), report.get("game"), "有效" if ok else "无效", protected)
    for run in report.get("runs", []):
        print(
            run.get("session"), run["kind"], run.get("exit"), run.get("result"), run.get("observations")
        )
        if "all" not in run:
            continue
        print("CPU 秒、峰值 MiB", round(run["cpu"], 3), round(run["peakMiB"], 2))
        for field in ("all", "entry", "controls", "return", "townIdle", "levelIdle", "turn"):
            if field in run:
                data = run[field]
                print(
                    field,
                    *(
                        data[k]
                        for k in (
                            "ms",
                            "n",
                            "fps",
                            "p50",
                            "p95",
                            "p99",
                            "worst",
                            "over50",
                            "rate50",
                            "over100",
                            "rate100",
                        )
                    ),
                )
        if "arrival" in run:
            print("选关后观察", run["arrival"])
        if "firstMove" in run:
            first = run["firstMove"]
            print(
                "首次右移 ms",
                {k: v for k, v in first.items() if k not in ("window", "x0", "x1")},
                "坐标",
                first["x0"],
                first["x1"],
                "派发后最长间隔",
                first["window"]["worst"],
            )
        if "gpu" in run:
            print("GPU 引擎计数", run["gpu"])
        if "combat" in run:
            print("战斗", run["combat"])
        for item in run.get("cycles", []):
            print(
                "重进",
                item["entry"]["worst"],
                item["heapKiB"],
                item["wsMiB"],
                item["privateMiB"],
                item["handles"],
            )
        if not re.fullmatch("run-[a-f0-9]{12}", run["session"]):
            raise ValueError("会话名不符")
        session(ROOT / "造梦西游4/sessions" / run["session"], run, detail)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("ids", nargs="*")
    parser.add_argument("--detail", action="store_true")
    args = parser.parse_args()
    paths = sorted(
        (
            p
            for p in (ROOT / "reports").glob("ZaomengRegression-*.json")
            if re.fullmatch("ZaomengRegression-[0-9a-f]{32}", p.stem)
        ),
        key=lambda p: p.stat().st_mtime_ns,
    )
    for prefix in args.ids:
        (path,) = [p for p in paths if p.stem.split("-")[-1].startswith(prefix)]
        describe(path, args.detail)
    if not args.ids:
        describe(paths[-1], args.detail)
