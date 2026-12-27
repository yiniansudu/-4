"""Summarize immutable performance reports and optional diagnostic traces."""

import argparse
import json
import re
from bisect import bisect_left, bisect_right
from collections import defaultdict
from pathlib import Path

if __package__:
    from .stats import align
else:
    from stats import align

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


def key_copies(events):
    """Report cumulative changes only, never treat them as simultaneous resident bytes."""
    samples = []
    delta = []
    for elapsed, _, detail, matched in events:
        url, length, copied, final, kept, before, after, *sizes = detail
        if (
            not matched
            or not url
            or elapsed < 0
            or copied != length
            or final not in (0, length)
            or not 0 < kept <= copied
            or before != after
            or len(sizes) != 12
        ):
            raise ValueError("版本检查副本、输入位置、结构长度或内存采样不符")
        total, free = sizes[::2], sizes[1::2]
        delta.append([b - a for series in (total, free) for a, b in zip(series, series[1:])])
        samples.append((copied, final, kept))
    return [sum(col) for col in zip(*samples)], [sum(col) for col in zip(*delta)]


def attribution(trace, start, end):
    groups = defaultdict(list)
    for tag, t0, t1, value, extra in trace:
        if start <= t0 < end:
            groups[tag].append((t1 - t0, t0, value, extra))
    for tag, events in sorted(groups.items(), key=lambda item: -sum(x[0] for x in item[1])):
        total = sum(x[0] for x in events)
        worst = max(events, key=lambda x: x[0])
        print(tag, len(events), total, worst)
        if tag == "keyMemory":
            lengths, delta = key_copies(events)
            print(
                "复制、剩余、提取的累计字节",
                lengths,
                "各步 total 和 free 累计变化字节",
                delta[:5],
                delta[5:],
            )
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


def checked_saves(payload, log):
    rows = payload["rows"]
    if payload["overflow"] or len(rows) != log["result"]["writes"]:
        raise ValueError("写入观测不完整")
    end = 0
    for row in rows:
        if (
            len(row) != 7
            or not all(type(x) is int and x >= 0 for x in row)
            or row[0] < end
            or row[:6] != sorted(row[:6])
        ):
            raise ValueError("保存记录格式或时间顺序不符")
        end = row[5]
    if sum(x[6] for x in rows) != log["saveBytes"] or sum(x[5] - x[0] for x in rows) != log["saveMs"]:
        raise ValueError("保存总量与报告不一致")
    return rows


def service_writes(events, rows, origin):
    """Assign a whole write only if exactly one observed service body encloses it."""
    calls = [
        (tag, route, t0, t1)
        for tag, t0, t1, route, _ in events
        if tag in ("service.local", "service.callback", "service.save") and t0 >= origin
    ]
    summary = defaultdict(lambda: [0] * 5)
    for tag, route, left, right in calls:
        if right < left:
            raise ValueError("服务调用时间逆序")
        cell = summary[(route, tag)]
        cell[0] += 1
        cell[1] += right - left
    unresolved = []
    for t0, *_, t1, size in rows:
        if t0 < origin:
            continue
        owners = [(route, tag) for tag, route, l, r in calls if l <= t0 and t1 <= r]
        if len(owners) != 1:
            unresolved.append((t0, t1, len(owners)))
            continue
        cell = summary[owners[0]]
        cell[2] += 1
        cell[3] += t1 - t0
        cell[4] += size
    return dict(summary), unresolved


def save_stages(rows, start, end):
    """Clip each non-overlapping fileHandler segment to the frame (start, end]."""
    if start > end:
        raise ValueError("窗口逆序")
    return [sum(max(0, min(end, r[i + 1]) - max(start, r[i])) for r in rows) for i in range(5)]


def save_context(frames, marks, rows, origin):
    print(
        "保存次数与五段毫秒（验证、临时写、读回、校验及备份、替换）",
        len(rows),
        save_stages(rows, 0, rows[-1][5] if rows else 0),
    )
    for when, _, action, _ in marks:
        if action[1] not in ("r3-wear", "gear-off") and action[1:] != ["key", "keyUp", 13]:
            continue
        if when + 1500 > frames[-1][0]:
            continue
        window = [(t, dt) for t, dt in frames if when < t <= when + 1500]
        if not window:
            raise ValueError("操作区间没有帧")
        peak, dt = max(window, key=lambda v: v[1])
        print(
            "计划步骤、派发、窗口最大、该帧保存、窗口内保存分段",
            action[0],
            when,
            dt,
            sum(save_stages(rows, peak - dt, peak)),
            save_stages(rows, when, when + 1500),
        )
    for index, (t, dt) in enumerate(frames, 1):
        if t > origin and dt >= 100:
            parts = save_stages(rows, t - dt, t)
            print("长帧编号、结束、间隔、写入重叠、各段", index, t, dt, sum(parts), parts)


def frame_load(report, usage, marks, frames, origin):
    """Only use samples bracketing the entire interval, never prorate process CPU."""
    if "alignOffsetMs" not in report:
        return
    if report["pid"] != usage["pid"]:
        raise ValueError("进程采样的 PID 不符")
    offset, _ = align(marks["clocks"], usage["created"])
    if abs(report["alignOffsetMs"] - offset) > 0.01:
        raise ValueError("报告和进程采样的时钟偏差不符")
    rows = usage["rows"]
    times = [row[0] + offset for row in rows]
    if len(rows) < 2 or any(b <= a for a, b in zip(times, times[1:])):
        raise ValueError("进程采样时刻不足或无序")
    for number, (end, dt) in enumerate(frames, 1):
        if end <= origin or dt < 100:
            continue
        first = bisect_right(times, end - dt) - 1
        last = bisect_left(times, end)
        if first < 0 or last == len(rows):
            yield number, end, dt, None
            continue
        a, b = rows[first], rows[last]
        idle, kernel, user = (y - x for x, y in zip(a[6:], b[6:]))
        if b[1] < a[1] or min(idle, kernel, user) < 0 or kernel + user <= 0 or idle > kernel + user:
            raise ValueError("进程或系统累计计数异常")
        yield (
            number,
            end,
            dt,
            dict(
                fromMs=round(times[first], 2),
                untilMs=round(times[last], 2),
                wallMs=round(times[last] - times[first], 2),
                cpuMs=round(1000 * (b[1] - a[1]), 2),
                busyPercent=round(100 * (1 - idle / (kernel + user)), 2),
                gapMs=round(max(times[n + 1] - times[n] for n in range(first, last)), 2),
            ),
        )


def session(folder, log, detail):
    frames = read(folder / "frames.json")
    raw_marks = read(folder / "marks.json")
    samples = read(folder / "usage.json")
    marks = raw_marks["steps"]
    usage = samples["rows"]
    origin = marks[2][0]
    if detail:
        print("时间戳、帧号、计划操作、累计写档", marks)
        events = trace_events(folder)
        if "saveMs" in log:
            saves = checked_saves(read(folder / "saves.json"), log)
            save_context(frames, marks, saves, origin)
            if any(e[0].startswith("service.") for e in events):
                calls, unresolved = service_writes(events, saves, origin)
                for (route, tag), counts in sorted(calls.items()):
                    print("调用次数、包含毫秒、独占归入的写入次数、写入毫秒和字节", route, tag, counts)
                if unresolved:
                    print("写入区间与可能包含它的调用数", unresolved)
        for number, end, dt, usage_window in frame_load(log, samples, raw_marks, frames, origin):
            print("长帧号、帧结束、间隔与外围进程采样", number, end, dt, usage_window or "未完整覆盖")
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
        if "turnInput" in run:
            print("首次 A 起止位置与松开至首次空放 ms", run["turnInput"])
        if "casts" in run:
            print(
                "出生点施法的选关到生效/派发到生效/窗口最大 ms",
                [(x["clickToCast"], x["delay"], x["window"]["worst"]) for x in run["casts"]],
            )
        if "mall" in run:
            print("商城图标与翻页", run["mall"])
        if "stagger" in run:
            print("受击期间输入与恢复", run["stagger"])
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
