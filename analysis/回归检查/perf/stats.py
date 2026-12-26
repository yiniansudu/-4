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


def arrival(samples, control, frames, click, level):
    """Require continuous observation from before the player appears."""
    if not samples or samples[0]["state"] != -1 or samples[0]["t"] < click:
        raise ValueError("角色开始观察过晚或早于选关")
    first = next((x for x in samples if x["state"] >= 0 and x["hp"] > 0), None)
    ready = next((x for x in control if x[2] == 1), None)
    if not first or not ready or first["level"] != level or ready[1] < first["frame"]:
        raise ValueError("没有目标关卡的角色与可控标志")
    index = ready[1] - samples[0]["frame"]
    if index >= len(samples) or samples[index]["t"] != ready[0] or samples[index]["level"] != level:
        raise ValueError("可控标志和玩家观察不匹配")
    before = 0
    for offset, row in enumerate(samples[: index + 1]):
        i = row["frame"]
        if (
            i != samples[0]["frame"] + offset
            or not 1 <= i <= len(frames)
            or frames[i - 1][0] != row["t"]
        ):
            raise ValueError("入场时观测和帧没有对齐")
        before += int(i < first["frame"])
    return dict(before=before, appearance=first["t"] - click, enabled=ready[0] - click, frame=ready[1])


def first_move(samples, frames, events, arrival, click):
    if len(events) != 2 or events[0][2:] != [68, 1] or events[1][2:] != [68, 0]:
        raise ValueError("应有且仅有一次 D 按下和释放")
    (sent, index, *_), (released, last, *_) = events
    origin = next((x for x in samples if x["frame"] == index), None)
    if (
        not origin
        or origin["state"] != 1
        or arrival["frame"] != index
        or not origin["t"] <= sent < released
    ):
        raise ValueError("没有在首次可控的待机帧按下")
    during = [x for x in samples if index < x["frame"] <= last and sent <= x["t"] <= released]
    moving = next((x for x in during if x["state"] == 2), None)
    changed = next((x for x in during if x["x"] > origin["x"]), None)
    if not moving or not changed or not during or during[-1]["frame"] != last:
        raise ValueError("按下后未确认移动状态、右移或完整间隔")
    return dict(
        sent=sent - click,
        held=released - sent,
        move=moving["t"] - sent,
        shift=changed["t"] - sent,
        x0=origin["x"],
        x1=during[-1]["x"],
        clickToMove=moving["t"] - click,
        clickToShift=changed["t"] - click,
        window=metrics(frames, sent, sent + 1500),
    )
