"""Frame intervals belong to their end point. Keep full boundary intervals."""

import math
from statistics import median


def align(clocks, created):
    """Return app ms minus ADL age ms using the same UTC wall clock."""
    birth = (created - 116444736000000000) / 10000
    if len(clocks) < 2 or any(hi < lo or hi - lo > 40 for lo, utc, hi in clocks):
        raise ValueError("共同时间戳缺少或跨度过大")
    offsets = [(lo + hi) / 2 - (utc - birth) for lo, utc, hi in clocks]
    spread = max(offsets) - min(offsets)
    if spread > 50:
        raise ValueError("墙钟变化超过 50 ms，进程趋势无法可靠归窗")
    return median(offsets), spread


def metrics(frames, start, end):
    if not frames or start >= end or frames[0][0] - frames[0][1] > start or frames[-1][0] < end:
        raise ValueError("采样未覆盖完整窗口")
    rows = [(t, dt) for t, dt in frames if start < t <= end]
    if not rows or any(dt < 0 for t, dt in rows) or not any(dt for t, dt in rows):
        raise ValueError("无有效间隔")
    values = sorted(dt for t, dt in rows)
    n = len(values)
    total = sum(values)
    info = dict(
        n=n,
        zero=values.count(0),
        ms=total,
        fps=round(1000 * n / total, 3),
        worst=max(values),
        top=sorted(rows, key=lambda pair: -pair[1])[:5],
        crossing=[[t, dt] for t, dt in frames if dt >= 50 and (t - dt < start < t or t - dt < end < t)],
    )
    for p in (50, 95, 99):
        info[f"p{p}"] = values[math.ceil(n * p / 100) - 1]
    for threshold in (50, 100):
        count = sum(dt >= threshold for dt in values)
        info[f"over{threshold}"] = count
        info[f"rate{threshold}"] = round(60000 * count / total, 2)
    return info


def validate(frames, marks, steps):
    if marks["overflow"] or not frames or len(frames) >= 54000:
        raise ValueError("采样缺失或截断")
    if any(dt < 0 for t, dt in frames) or any(
        t - prev != dt for (prev, _), (t, dt) in zip(frames, frames[1:])
    ):
        raise ValueError("帧序列不连续")
    events = marks["steps"]
    if not steps or [x[2] for x in events] != steps or steps[-1][1] != "exit":
        raise ValueError("步骤未执行完整")
    if len({a[0] for a in steps}) != len(steps) or any(
        y[0] < x[0] or y[1] < x[1] for x, y in zip(events, events[1:])
    ):
        raise ValueError("步骤时点重复或观测倒退")
    if frames[-1][0] < events[-1][0] - 200 or events[-1][1] != len(frames):
        raise ValueError("退出与帧计数不符")
    return {a[0]: t for t, index, a, writes in events}


def actors(path):
    numbers = list(map(int, path.read_text().split(",")))
    i = 0
    while i < len(numbers):
        t, frame, level, state, x, y, hp, mp, combo, writes, heap, n = numbers[i : i + 12]
        i += 12
        enemies = {}
        for _ in range(n):
            uid, kind, life, ex, ey = numbers[i : i + 5]
            enemies[uid] = (kind, life, ex, ey)
            i += 5
        yield dict(
            t=t,
            frame=frame,
            level=level,
            state=state,
            x=x,
            y=y,
            hp=hp,
            mp=mp,
            combo=combo,
            writes=writes,
            heap=heap,
            enemies=enemies,
        )


def combat(rows):
    live = [a for a in rows if a["state"] >= 0 and a["hp"] > 0]
    if not live:
        raise ValueError("没有观察到玩家")
    hits, hurt, spent = [], [], []
    for a, b in zip(live, live[1:]):
        if b["frame"] != a["frame"] + 1:
            continue
        for uid, (kind, life, x, y) in b["enemies"].items():
            old = a["enemies"].get(uid)
            if old and old[1] > life >= 0:
                hits.append([b["t"], b["frame"], uid, kind, old[1] - life, b["state"], b["combo"]])
        for field, events in (("hp", hurt), ("mp", spent)):
            if b[field] < a[field]:
                events.append([b["t"], b["frame"], a[field] - b[field], b["state"]])
    return dict(
        levels=sorted(set(a["level"] for a in live)),
        first=live[0]["t"],
        states=sorted(set(a["state"] for a in live)),
        hits=hits,
        hurt=hurt,
        spent=spent,
        combo=max(a["combo"] for a in live),
        peak=max(len(a["enemies"]) for a in live),
        position=[min(a["x"] for a in live), max(a["x"] for a in live)],
    )
