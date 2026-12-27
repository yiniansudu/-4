"""Offline inspection of combat callbacks. Reads only the named, completed, uninstrumented runs."""

import argparse
import json
import math
import re
from collections import Counter, defaultdict

if __package__:
    from .compare import require
    from .stats import actors, combat, metrics, validate
    from .summary import ROOT, read
else:
    from compare import require
    from stats import actors, combat, metrics, validate
    from summary import ROOT, read


WINDOWS = {
    "battle": (18000, 38300),
    "dense": (18000, 38300),
    "upgrade": (18000, 38300),
    "whiff": (18000, 38300),
    "contact": (21700, 42000),
    "burst": (17500, 204100),
    "burstLong": (17500, 226600),
}


def equipment_delta(lines, before, after):
    """Match the two sync points from the isolated no-gear-change battle scripts only."""
    records = re.findall(r"_finishCopy\.pickItems=,([^\r\n]*)", lines)
    require(len(records) == 2 and not records[-1], "未取得两次同步或回图仍有新增拾取")
    require(re.fullmatch(r"(?:[0-9]+(?:,[0-9]+)*)?", records[0]), "无法识别拾取列表")
    ids = [int(x) for x in records[0].split(",") if x]
    require(set(ids) <= {200001001, 201001001}, "本次出现其他类型的掉落，需另查物品类型及档案")
    require(Counter(before) + Counter(ids) == Counter(after), "拾取与上次保存的装备数不一致")
    return ids


def check_equipment(folder):
    seed = folder.parents[3] / "fixtures/角色样例.json"

    def ids(path):
        return [v["id"] for v in read(path)[0]["data"]["equipsBag"]["items"]]

    return equipment_delta(
        (folder / "events.log").read_text(encoding="utf8"), ids(seed), ids(folder / "previous.json")
    )


def damage(rows, terminal, hits):
    # One enemy may both lose HP in the current list and be marked dead by the one-frame lookback.
    affected = defaultdict(set)
    for now, frame, uid, role, hp, _ in terminal:
        prev = rows[frame - 1]["enemies"].get(uid)
        require(
            hp > 0 and prev and prev[:2] == (role, hp) and rows[frame]["t"] == now,
            "死亡和前一帧目标不匹配",
        )
        affected[frame].add(uid)
    for now, frame, uid, *_ in hits:
        require(rows[frame]["t"] == now, "伤害帧不匹配")
        affected[frame].add(uid)
    return affected


def nearby(frames, times, radius):
    # Merge event windows before selecting raw intervals. Identical end times are separate frames.
    if not times:
        return None
    points = sorted(times)
    require(
        frames[0][0] - frames[0][1] <= points[0] - radius and frames[-1][0] >= points[-1] + radius,
        "事件前后未完整采样",
    )
    index = 0
    values = []
    for when, dt in frames:
        while index < len(points) and when > points[index] + radius:
            index += 1
        if index < len(points) and when > points[index] - radius:
            values.append(dt)
    values.sort()
    n = len(values)
    duration = sum(values)
    require(duration > 0, "没有有效事件帧")
    return dict(
        events=len(points),
        ms=duration,
        n=n,
        fps=round(1000 * n / duration, 3),
        quantiles=[values[math.ceil(n * p / 100) - 1] for p in (50, 95, 99, 100)],
        counts=[sum(v >= limit for v in values) for limit in (50, 100)],
        perMinute=[round(sum(v >= limit for v in values) * 60000 / duration, 2) for limit in (50, 100)],
    )


def burst_windows(rows, frames, status, keys, releases, start, end, back, targets, hurt):
    """Validate each natural activation and compare equal-length, in-battle windows."""
    edges = [event for event in keys if event[2] == 32]
    require(edges and len(edges) % 2 == 0, "空格键未完整按放")
    presses = []
    last = 0
    for down, up in zip(edges[::2], edges[1::2]):
        t, i, _, pressed = down
        u, j, _, released = up
        require(
            pressed == 1
            and released == 0
            and last <= t < u
            and start <= t <= end
            and u <= back
            and 1 <= i < j < len(frames)
            and frames[i - 1][0] <= t <= frames[i][0]
            and frames[j - 1][0] <= u <= frames[j][0],
            "空格派发与实际帧不符",
        )
        presses.append((t, i))
        last = u
    require(status and not status[0][3] and not status[-1][3], "缺少无双起止")
    for n, (t, i, xp, active, remaining) in enumerate(status):
        require(
            i in rows
            and rows[i]["t"] == t
            and active in (0, 1)
            and (not n or (status[n - 1][0] <= t and status[n - 1][1] < i)),
            "无双状态与角色帧不符",
        )

    def sample(a, b):
        data = metrics(frames, a, b)
        data["top"] = [list(x) for x in data["top"]]
        return data

    def window(a, b):
        if a < start or b > end:
            return None
        live = [r for r in rows.values() if a < r["t"] <= b]
        if not live or any(r["hp"] <= 0 or r["level"] != 3 or r["state"] < 0 for r in live):
            return None
        return dict(
            time=sample(a, b),
            targets=sum(len(targets.get(r["frame"], ())) for r in live),
            hurt=sum(a < event[0] <= b for event in hurt),
            peak=max(sum(e[1] > 0 for e in r["enemies"].values()) for r in live),
        )

    result = []
    for n, (t, i, xp, active, remaining) in enumerate(status):
        if not active or status[n - 1][3]:
            continue
        ready, first, charged, *_ = status[n - 1]
        inputs = [p for p, k in presses if ready <= p <= t and first <= k < i]
        require(charged >= 10000 and xp == 0 and remaining > 0 and inputs, "未确认蓄满、按键与清零")
        stop, final, _, _, left = next(r for r in status[n + 1 :] if not r[3])
        duration = stop - t
        require(duration >= 14000 and left <= 0 and stop < back, "未在回图前自然结束无双")
        require(
            all(
                k in rows and rows[k]["level"] == 3 and rows[k]["hp"] > 0 and rows[k]["state"] >= 0
                for k in range(first, final + 1)
            ),
            "无双期间缺帧、离场或阵亡",
        )
        observed = dict(
            press=inputs[-1],
            begin=t,
            frame=i,
            end=stop,
            peak=charged,
            near=sample(t - 1500, t + 1500),
            active=sample(t, stop),
        )
        require(
            len(result) < len(releases) and observed == releases[len(result)], "无双窗口与报告不一致"
        )
        result.append(
            dict(
                peak=charged,
                frame=i,
                readyToKey=inputs[-1] - ready,
                keyToActive=t - inputs[-1],
                duration=duration,
                before=window(t - duration, t),
                active=window(t, stop),
                after=window(stop, stop + duration),
            )
        )
    require(result and len(result) == len(releases), "无双次数不符")
    return result


def inspect(run, folder):
    require(
        run["exit"] == read(folder / "process.json")["exit"] == 0
        and run["result"] == read(folder / "result.json"),
        "进程或摘要不匹配",
    )
    result = run["result"]
    require(
        result["entry"] == "Preload"
        and result["configs"] == 225
        and not any(result[k] for k in ("denied", "blocked", "errors", "requests")),
        "加载证据不符",
    )
    require(
        not any((folder / name).exists() for name in ("gpu.json", "trace.json", "poses.json")),
        "排除探针和截图轮",
    )
    require(not any(row[1] == "shot" for row in run["steps"]), "排除截图")
    frames = read(folder / "frames.json")
    marks = read(folder / "marks.json")
    times = validate(frames, marks, run["steps"])
    start, end = (times[x] for x in WINDOWS[run["kind"]])
    summary = metrics(frames, start, end)
    require(
        {str(k): v for k, v in times.items()} == run["times"]
        and all(
            summary[k] == run["controls"][k]
            for k in ("ms", "n", "p50", "p95", "p99", "worst", "over50", "over100")
        ),
        "操作窗口和原始帧不匹配",
    )
    samples = list(actors(folder / "actors.csv"))
    rows = {r["frame"]: r for r in samples}
    require(len(rows) == len(samples) and list(rows) == sorted(rows), "角色帧重复或倒退")
    require(
        all(1 <= i <= len(frames) and row["t"] == frames[i - 1][0] for i, row in rows.items()),
        "角色和帧时钟不一致",
    )
    require(
        all(i in rows for i, (t, dt) in enumerate(frames, 1) if start < t <= end), "操作段角色采样缺失"
    )
    events = combat(samples)
    raw = read(folder / "combat.json")
    terminal = raw["terminal"]
    require(
        all(events[k] == run["combat"][k] for k in ("hurt", "hits", "spent"))
        and terminal == run["combat"]["terminal"],
        "伤害记录不匹配",
    )
    targets = damage(rows, terminal, events["hits"])
    outgoing = {i: ids for i, ids in targets.items() if start < rows[i]["t"] <= end}
    if run["kind"] in ("battle", "dense", "upgrade", "burst", "burstLong"):
        require(outgoing, "操作段内没有命中证据")
    grouped = {
        "single": [rows[i]["t"] for i, ids in outgoing.items() if len(ids) == 1],
        "multiple": [rows[i]["t"] for i, ids in outgoing.items() if len(ids) > 1],
        "hurt": [t for t, *_ in events["hurt"] if start < t <= end],
    }
    if run["kind"] == "contact":
        require(grouped["hurt"] and not outgoing, "没有纯受击证据")
    if run["kind"] == "whiff":
        require(
            not targets and not events["hurt"] and run["combat"]["peakLiving"] == 0, "出现活敌或伤害"
        )
    casts = []
    for sent, index, step, _ in marks["steps"]:
        if step[1:] != ["key", "keyDown", 85]:
            continue
        matches = [x for x in events["spent"] if sent <= x[0] < sent + 1500 and x[3] == 72 and x[2] > 0]
        require(len(matches) <= 1, "同一施法出现多个耗蓝时点")
        if not matches:
            casts.append(None)
            continue
        now, frame, loss, _ = matches[0]
        require(frame > index, "耗蓝发生在派发前或标记不符")
        attacked = {
            uid
            for i, ids in outgoing.items()
            if frame <= i and rows[i]["t"] <= now + 1500
            for uid in ids
        }
        casts.append(
            dict(
                delay=now - sent,
                frame=frame,
                mp=loss,
                targets=len(attacked),
                around=nearby(frames, [now], 1500),
            )
        )
    if run["kind"] in ("battle", "dense", "upgrade", "whiff"):
        require(len(casts) == 2 and any(casts), "缺少计划施法或实际消耗")
    saves = read(folder / "saves.json")
    require(not saves["overflow"] and len(saves["rows"]) == run["result"]["writes"], "写入观测不完整")
    slow = []
    for i, (t, dt) in sorted(enumerate(frames, 1), key=lambda row: -row[1][1]):
        if not start < t <= end:
            continue
        row = rows[i]
        preceding = max((step for step in marks["steps"] if step[0] <= t - dt), key=lambda s: s[0])
        overlap = sum(max(0, min(t, r[5]) - max(t - dt, r[0])) for r in saves["rows"])
        slow.append(
            dict(
                frame=i,
                begin=t - dt,
                ms=dt,
                step=preceding[2],
                state=row["state"],
                enemies=sum(e[1] > 0 for e in row["enemies"].values()),
                targets=len(outgoing.get(i, ())),
                combo=row["combo"],
                saveMs=overlap,
            )
        )
        if len(slow) == 3:
            break
    bursts = []
    if run["kind"] in ("burst", "burstLong"):
        (back,) = [times[t] for t, cmd, *args in run["steps"] if cmd == "key" and args == ["keyUp", 13]]
        bursts = burst_windows(
            rows,
            frames,
            raw["status"],
            read(folder / "inputs.json"),
            run["releases"],
            start,
            end,
            back,
            outgoing,
            events["hurt"],
        )
    return dict(
        session=run["session"],
        bursts=bursts,
        targets=sum(map(len, outgoing.values())),
        windows={key: nearby(frames, v, 500) for key, v in grouped.items()},
        U=casts,
        slow=slow,
    )


def reports(prefixes, root=ROOT):
    seen = set()
    for key in prefixes:
        require(re.fullmatch("[0-9a-f]{4,32}", key), "报告前缀不合法")
        (file,) = (root / "reports").glob("ZaomengRegression-" + key + "*.json")
        data = read(file)
        require(
            data["ok"]
            and not data.get("exit")
            and not data.get("workerExit")
            and not data.get("gpuProbe")
            and not data.get("treeProbe")
            and data["保护检查"]["对比路径数"] > 0
            and data["保护检查"]["变化路径"] == []
            and data["mode"] in WINDOWS,
            "模式或保护检查不符",
        )
        require(
            data["runs"]
            and re.fullmatch("[0-9a-f]{64}", data["sha256"])
            and data["game"] == "game-" + data["sha256"][:16] + ".swf",
            "构建标识不符",
        )
        for index, run in enumerate(data["runs"], 1):
            if data["mode"] == "upgrade" and run["kind"] == "check" and index % 2 == 0:
                continue
            sid = run["session"]
            require(
                re.fullmatch(r"run-[0-9a-f]{12}", sid)
                and sid not in seen
                and run["kind"] == data["mode"],
                "会话名重复或不符",
            )
            seen.add(sid)
            result = inspect(run, root / "造梦西游4/sessions" / sid)
            yield dict(
                report=key + "." + str(index), mode=data["mode"], sha256=data["sha256"], **result
            )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="按伤害帧合并前后 500 ms，复核固定 U 操作及最慢三帧")
    parser.add_argument("prefixes", nargs="+")
    parser.add_argument(
        "--drops",
        action="store_true",
        help="仅对无换装的战斗、密集、升级脚本核对两次掉落同步与上一份备份",
    )
    args = parser.parse_args()
    for row in reports(args.prefixes):
        if args.drops:
            require(row["mode"] in ("battle", "dense", "upgrade"), "该操作可能包含其他物品或改动")
            row["savedEquipmentDrops"] = check_equipment(ROOT / "造梦西游4/sessions" / row["session"])
        print(json.dumps(row, ensure_ascii=False))
