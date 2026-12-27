"""Frame intervals belong to their end point. Keep full boundary intervals."""

import math
from statistics import median


def checked_usage(usage):
    """Check the full ADL sampling interval, including time before the first app mark."""
    rows = usage["rows"]
    ages = [row[0] for row in rows]
    if (
        len(rows) < 2
        or not all(map(math.isfinite, ages))
        or any(b <= a for a, b in zip(ages, ages[1:]))
    ):
        raise ValueError("进程采样时刻不足或无序")
    if "elapsedMs" in usage:
        elapsed = usage["elapsedMs"]
        if (
            not isinstance(elapsed, list)
            or len(elapsed) != len(ages)
            or not all(map(math.isfinite, elapsed))
            or any(b <= a for a, b in zip(elapsed, elapsed[1:]))
        ):
            raise ValueError("进程采样单调时钟缺失或无序")
        offsets = [a - b for a, b in zip(ages, elapsed)]
        if max(offsets) - min(offsets) > 50:
            raise ValueError("进程采样与单调时钟偏差超过 50 ms")
    return rows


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


def input_frames(samples, frames, down, index, up, last):
    """Both key edges must belong to their reported frame, with no missing actor rows."""
    if not (
        1 <= index < last < len(frames)
        and frames[index - 1][0] <= down <= frames[index][0]
        and frames[last - 1][0] <= up <= frames[last][0]
        and down < up
    ):
        raise ValueError("按键与帧时点不符")
    rows = [r for r in samples if index <= r["frame"] <= last]
    if len(rows) != last - index + 1 or any(
        row["frame"] != i
        or row["t"] != frames[i - 1][0]
        or row["hp"] <= 0
        or row["level"] != rows[0]["level"]
        for i, row in enumerate(rows, index)
    ):
        raise ValueError("按下至释放期间角色采样不连续")
    return rows


def first_move(samples, frames, events, arrival, click):
    if len(events) != 2 or events[0][2:] != [68, 1] or events[1][2:] != [68, 0]:
        raise ValueError("应有且仅有一次 D 按下和释放")
    (sent, index, *_), (released, last, *_) = events
    origin, *during = input_frames(samples, frames, sent, index, released, last)
    if origin["state"] != 1 or arrival["frame"] != index or not origin["t"] <= sent < released:
        raise ValueError("没有在首次可控的待机帧按下")
    moving = next((x for x in during if x["state"] == 2), None)
    changed = next((x for x in during if x["x"] > origin["x"]), None)
    if not moving or not changed or during[-1]["x"] <= origin["x"]:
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


def stagger(samples, frames, events, control, fight, start, end):
    """Measure a single internal U key while hurt. Report any actual cast separately."""
    if fight["levels"] != [3] or len(events) != 2 or [s[2:] for s in events] != [[85, 1], [85, 0]]:
        raise ValueError("需在未央宫有且仅有一次实际 U 按下及释放")
    (down, frame, *_), (up, last, *_) = events
    if not (start <= down < up < down + 600 and down + 1500 <= end and frame < last):
        raise ValueError("受击按键未覆盖完整区间")
    input_frames(samples, frames, down, frame, up, last)
    rows = {s["frame"]: s for s in samples}
    seen = [c for c in control if c[1] <= frame]
    ready = next((c for c in control if c[1] > frame and c[2] == 1), None)
    if not seen or seen[-1][2] != 0 or seen[-1][0] > down or not ready or not down <= ready[0] < end:
        raise ValueError("没有观察到不可控和恢复")
    for i in range(frame, max(last, ready[1]) + 1):
        if (
            i not in rows
            or not 1 <= i <= len(frames)
            or rows[i]["t"] != frames[i - 1][0]
            or rows[i]["level"] != 3
            or rows[i]["hp"] <= 0
        ):
            raise ValueError("受击期角色采样缺失")
    hit = rows[frame]
    if (
        hit["state"] != 5
        or rows[ready[1]]["t"] != ready[0]
        or not any(x[1] == frame and x[2] > 0 for x in fight["hurt"])
    ):
        raise ValueError("未在受伤掉血帧派发或按键帧号错位")
    return dict(
        frame=frame,
        held=up - down,
        recovery=ready[0] - down,
        casts=[x for x in fight["spent"] if down <= x[0] < down + 1500 and x[3] == 72],
        near=metrics(frames, down - 1500, down + 1500),
    )


def left_turn(samples, frames, events, arrival, control):
    """Check a real turn at first control, then U on the first ready idle observation after A-up."""
    if [x[2:] for x in events] != [[65, 1], [65, 0], [85, 1], [85, 0]]:
        raise ValueError("需要一对 A 和一对 U")
    (start, origin, *_), (release, last, *_), (press, actual, *_), _ = events
    turn = input_frames(samples, frames, start, origin, release, last)
    first = turn[0]
    if (
        origin != arrival["frame"]
        or first["state"] != 1
        or turn[-1]["x"] >= first["x"]
        or not any(r["state"] == 2 for r in turn)
    ):
        raise ValueError("没有从首次可控时点向左实际移动")
    waiting = input_frames(samples, frames, release, last, press, actual)
    for row in waiting[1:]:
        prior = [edge for edge in control if edge[1] <= row["frame"]]
        if prior and prior[-1][2] == 1 and row["state"] == 1:
            if row["frame"] != actual or row["x"] >= first["x"]:
                raise ValueError("没有在转身后第一处可控待机按下 U")
            return dict(
                frame=actual, held=release - start, wait=press - release, x0=first["x"], x1=row["x"]
            )
    raise ValueError("转身后没有恢复可控待机")


def skill_press(samples, frames, events, expected):
    if len(events) != 2 or [x[2:] for x in events] != [[85, 1], [85, 0]]:
        raise ValueError("首次 U 的内部输入缺失或重复")
    (sent, index, *_), (released, last, *_) = events
    origin = input_frames(samples, frames, sent, index, released, last)[0]
    if index != expected or origin["state"] != 1:
        raise ValueError("未在指定的可控待机帧按下 U")
    return origin, sent, released


def cast_result(rows, frames, level, press, spent, click):
    when, frame, mp, state = spent
    if (
        not press <= when < press + 1500
        or state != 72
        or mp != 19
        or frame not in rows
        or rows[frame]["t"] != when
        or rows[frame]["state"] != state
    ):
        raise ValueError("未在窗口内核对到 U 的动作和消耗")
    for i, (stamp, _) in enumerate(frames, 1):
        if press < stamp <= press + 1500 and (
            i not in rows or rows[i]["t"] != stamp or rows[i]["level"] != level or rows[i]["hp"] <= 0
        ):
            raise ValueError("技能窗口帧不完整")
    return dict(
        frame=frame,
        delay=when - press,
        clickToCast=when - click,
        mp=mp,
        window=metrics(frames, press, press + 1500),
    )


def rush_cast(samples, frames, events, arrival, fight, click):
    """One forward U at first control. Require a real dash followed by an enemy spawn."""
    origin, sent, _ = skill_press(samples, frames, events, arrival["frame"])
    if len(fight["spent"]) != 1:
        raise ValueError("突进需要一次实际耗蓝")
    rows = {r["frame"]: r for r in samples}
    result = cast_result(rows, frames, origin["level"], sent, fight["spent"][0], click)
    movement = next((r for r in samples if sent < r["t"] <= sent + 1500 and r["x"] > origin["x"]), None)
    enemy = fight["firstEnemy"]
    if not movement or not enemy or not sent + result["delay"] <= movement["t"] < enemy:
        raise ValueError("没有观察到施法、向前突进和首次活敌的顺序")
    result.update(
        shift=movement["t"] - sent,
        enemy=enemy - sent,
        distance=max(r["x"] - origin["x"] for r in samples if sent < r["t"] <= sent + 1500),
    )
    return result


def first_cast(samples, frames, events, ready_frame, fight, click, warm):
    """Measure an empty U after turning left, then repeat it after the normal cooldown."""
    origin, sent, released = skill_press(samples, frames, events, ready_frame)
    if released + 1500 >= warm:
        raise ValueError("两次 U 相距过近")
    if (
        fight["hurt"]
        or fight["hits"]
        or fight["terminal"]
        or any(hp > 0 for row in samples for _, hp, *_ in row["enemies"].values())
    ):
        raise ValueError("出生点出现交战")
    if len(fight["spent"]) != 2:
        raise ValueError("必须有两次实际耗蓝")
    rows = {r["frame"]: r for r in samples}
    return [
        cast_result(rows, frames, origin["level"], t, spent, click)
        for t, spent in zip((sent, warm), fight["spent"])
    ]


def check_switches(rows, ids, spirit, buffs):
    """The eight in-level changes must finish before the fire skill. No rewards yet."""
    if [row["label"] for row in rows] != ["start", *map(str, range(8)), "again"]:
        raise ValueError("关内穿脱步骤缺失")
    items = [[n, f"gear-{n}"] for n in ids]
    a, b, c, d = items
    # Measured on the unmodified exploration build and its clean rebuild before any rewards.
    empty = ([None, None], [4809, 753, 541, 110, 0, 36836])
    weapon = ([a, None], [4809, 753, 549, 110, 0, 37099])
    both = ([a, b], [4858, 753, 549, 112, 0, 37327])
    route = [
        empty,
        weapon,
        both,
        ([c, b], [4858, 753, 556, 112, 0, 38020]),
        ([c, d], [4907, 753, 556, 114, 0, 38251]),
        ([None, d], [4907, 753, 541, 114, 0, 37292]),
        empty,
        weapon,
        both,
        both,
    ]
    for row, (pair, stats) in zip(rows, route):
        unused = sorted(x for x in items if x not in pair)
        if (
            not row["bag"]
            or row["live"] != pair
            or row["stored"] != pair
            or sorted(row["items"]) != unused
            or sorted(row["savedItems"]) != unused
            or row["spirit"] != spirit
            or sorted(row["buffs"]) != buffs
        ):
            raise ValueError("开战前的换装、库存、BUFF 或灵魂异常")
        if row["stats"] != stats or row["equipmentBuffs"]:
            raise ValueError("开战前的穿脱属性异常")


KIT_DELAY = 25000


def fire_times(times, switched):
    """Map scheduled steps back to the base route, retaining actual delivery times."""
    if not switched:
        return times
    return {t - KIT_DELAY: actual for t, actual in times.items() if t >= 18000 + KIT_DELAY}


def fire_duration(switched):
    # D35A observes one more tick of the second effect in the in-level switch route.
    return 61 if switched else 60


def fire_casts(samples, fight, frames, times, *, switched=False):
    """Fixed L presses. Only count spend, damage and recovery supported by the same frames."""
    if fight["levels"] != [3] or len(fight["spent"]) != 2 or 41 not in fight["states"]:
        raise ValueError("需要未央宫普攻、两次实际扣蓝")
    observations = []
    for i, (stamp, n, cost, state) in enumerate(fight["spent"]):
        plan = (19300, 26650)[i]
        down, up = times[plan], times[plan + 250]
        if state != 75 or cost != 66 or not down <= stamp < down + 1500 or up <= down:
            raise ValueError("L 键与火魔斩 75、66 点耗蓝未对齐")
        index = n - samples[0]["frame"]
        if (
            not 0 < index < len(samples)
            or samples[index - 1]["state"] == 75
            or samples[index]["t"] != stamp
            or samples[index - 1]["mp"] - samples[index]["mp"] != cost
        ):
            raise ValueError("起手帧错位")
        done = next((j for j in range(index, len(samples)) if samples[j]["state"] != 75), None)
        if done is None or done <= index or samples[done]["t"] >= times[(24000, 38300)[i]]:
            raise ValueError("没有完整的火魔斩收招")
        duration = fire_duration(switched)
        if done - index != duration or samples[done]["state"] != 1:
            raise ValueError(f"火魔斩未完整播放 {duration} 帧后回到待机")
        rows = samples[index - 1 : done + 1]
        if any(
            row["level"] != 3 or row["hp"] <= 0 or row["frame"] != j or frames[j - 1][0] != row["t"]
            for j, row in enumerate(rows, n - 1)
        ):
            raise ValueError("施放中角色帧缺失、角色死亡或场景变化")
        end = rows[-1]["t"]
        if not stamp <= up < end:
            raise ValueError("松开 L 与动作未对齐")
        living = {uid for row in rows for uid, unit in row["enemies"].items() if unit[1] > 0}
        damaged = [
            row
            for tag in ("hits", "terminal")
            for row in fight[tag]
            if stamp <= row[0] < end and row[2] in living
        ]
        targets = sorted(set(row[2] for row in damaged))
        combo = max(row["combo"] for row in rows)
        if i == 0 and (living or combo):
            raise ValueError("首次施放没有空放")
        if i == 1 and (not targets or not combo):
            raise ValueError("第二次施放没有实际命中和连击")
        observations.append(
            dict(
                sent=down,
                released=up,
                latency=stamp - down,
                first=n,
                elapsed=end - stamp,
                count=done - index,
                recovery=rows[-1]["state"],
                targets=targets,
                combo=combo,
                firstHit=min((x[0] - stamp for x in damaged), default=None),
                onset=metrics(frames, down, down + 1500),
                full=metrics(frames, down, end),
            )
        )
    for cast in observations:
        for field in ("onset", "full"):
            cast[field]["top"] = [list(row) for row in cast[field]["top"]]
    return observations
