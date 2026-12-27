"""Recompute diagnostic work for loading, the first experience change and the two-stage fire skill."""

import argparse
import hashlib
import json
import re
from collections import defaultdict

if __package__:
    from .check_timelines import inspect
    from .compare import checked_combat, require
    from .stats import actors, fire_casts, fire_duration, fire_times, validate
    from .summary import ROOT, read, trace_events
else:
    from check_timelines import inspect
    from compare import checked_combat, require
    from stats import actors, fire_casts, fire_duration, fire_times, validate
    from summary import ROOT, read, trace_events

ROLE = "2001/1V500_1"
ROLE_HASH = "7b2978d9d84bcbfd56d7459a3d74edccc96d929e04bb769898a867d7589d74a3"


def intersection(rows, lo, hi):
    """Union length only. Nested calls must never add to more than the interval."""
    total = 0
    stop = lo
    for x, y in sorted((r[1], r[2]) for r in rows):
        require(x <= y, "诊断时钟倒退")
        total += max(0, min(y, hi) - max(x, stop))
        stop = max(stop, y)
    return total


def ticks(events, frames, rewards):
    (t, i, lv, xp, _) = rewards[1]
    require(2 < i < len(frames) and t == frames[i - 1][0], "经验变化错帧")
    stages = defaultdict(list)
    for row in events:
        stages[row[0]].append(row)
    require(
        all(
            stages[k] for k in ("frameHandler", "logicalStep", "physics", "collision", "dead", "addExp")
        ),
        "未命中帧或死亡探针",
    )
    samples = []
    for index in range(i - 1, i + 2):
        hi, dt = frames[index - 1]
        lo = hi - dt
        info = dict(frame=index, ms=dt)
        for name in (
            "frameHandler",
            "logicalStep",
            "juggler",
            "battleTick",
            "physics",
            "collision",
            "dead",
            "addExp",
            "updateExp",
            "levelNotice",
        ):
            info[name] = intersection(stages[name], lo, hi) if stages[name] else None
        info["outside"] = dt - info["frameHandler"]
        samples.append(info)
    return dict(level=lv, xp=xp, calls={k: len(v) for k, v in stages.items() if v}, intervals=samples)


def inside_entry(events):
    ((idx, (_, start, end, *_)),) = [(i, row) for i, row in enumerate(events) if row[0] == "entry"]
    return [r for r in events[:idx] if start <= r[1] <= r[2] <= end]


def conversion(events):
    draws = [r for r in events if r[0] == "work"]
    clips = [(i, r) for i, r in enumerate(events) if r[0] == "raster"]
    require(draws and len(draws) == len(clips), "位图批次记录不完整")
    for work, (i, raster) in zip(draws, clips):
        require(
            i > 0
            and events[i - 1] == work
            and raster[1] == work[1]
            and 0 <= work[3] <= raster[4]
            and work[4] >= 0,
            "绘图量不符",
        )
    return dict(
        clips=len(clips),
        positions=sum(r[4] for _, r in clips),
        draws=sum(r[3] for r in draws),
        area=sum(r[4] for r in draws),
        # Each batch includes its bounds and deduplication pass.
        inclusive={
            k: sum(r[2] - r[1] for r in events if r[0] == k)
            for k in ("raster", "bounds", "dedup", "assetKey")
        },
    )


def held_check(rows, mask, parts):
    draws = [r for r in rows if r[0] == "gokuDraw"]
    same = [r for r in rows if r[0] == "gokuSame"]
    kids = [r for r in rows if r[0] == "layout"]
    n = len(mask)
    require(
        [r[4] for r in draws] == list(range(1, n + 1))
        and [r[3][0] for r in kids] == list(range(1, n + 1))
        and [r[3] for r in same] == list(range(2, n + 1)),
        "缺少原始特效帧",
    )
    require(mask and mask[0] == "0" and set(mask) <= {"0", "1"}, "静帧标记不符")
    costs = [b - a for _, a, b, *_ in draws]
    require(all(x >= 0 for x in costs), "特效计时倒退")
    for i, (_, _, _, (_, layout), identity) in enumerate(kids):
        require(
            len(layout) == 3 * parts
            and all(
                layout[j] == 1 and layout[j + 1] in (1, 47) and layout[j + 2] == 0
                for j in range(0, len(layout), 3)
            ),
            "子帧处于非默认状态",
        )
        if mask[i] == "1":
            require(
                identity == 1
                and layout == kids[i - 1][3][1]
                and draws[i - 1][3] == draws[i][3]
                and same[i - 1][4] == 1,
                "子实例、输出矩形或像素不一致",
            )
    return dict(
        positions=n,
        marked=mask.count("1"),
        equal=sum(r[4] for r in same),
        drawMs=sum(costs),
        markedMs=sum(x for x, flag in zip(costs, mask) if flag == "1"),
    )


def effects(events, project):
    raw = (project / "造梦西游4/assets/man" / (ROLE + ".swf")).read_bytes()
    require(hashlib.sha256(raw).hexdigest() == ROLE_HASH, "素材已经变化")
    _, _, masks = inspect(raw)
    output = {}
    start = 0
    counts = {"effect5_1": 105, "effect5": 15}
    for j, (tag, _, _, label, n) in enumerate(events):
        if tag != "gokuEnd":
            continue
        name = label.removesuffix("_manid=2001")
        require(
            name in counts
            and name not in output
            and label == name + "_manid=2001"
            and len(masks[name]) == n,
            "意外特效或重复记录",
        )
        output[name] = held_check(events[start:j], masks[name], counts[name])
        start = j + 1
    require(output.keys() == counts.keys(), "未覆盖两个目标特效")
    return output


def expected_fire_frames(switched=False):
    """D35A. Enter frame observes the state before WKEntity.advanceTime."""
    for index in range(fire_duration(switched) - 1):
        role = max(0, index - 1)
        first = -1 if role < 5 else max(0, role - 7) if role < 37 else -2
        second = -1 if role < 37 else max(0, role - 39)
        yield [role, first, second]


def fire_chain(events, frames, casts, *, switched=False):
    """Require every frame of both effects, including removal and the switch back to idle."""
    require(len(casts) == 2, "需要两次火魔斩")
    chain = [event for event in events if event[0].startswith("fire")]
    inputs = [e for e in events if e[0] in ("handKey", "roleDown", "locked") and e[3] == 76]
    require(len(inputs) == 6, "L 到达次数错误或被锁定")
    duration = fire_duration(switched)
    expected = list(expected_fire_frames(switched))
    results = []
    for cast in casts:
        n = cast["first"]
        down = cast["sent"]
        up = cast["released"]
        require(1 < n <= len(frames) - duration and cast["count"] == duration, "不完整的动作窗口")
        end = frames[n + duration - 1][0]
        current = [e for e in chain if down <= e[1] < end]
        (role, press, release) = inputs[:3]
        inputs = inputs[3:]
        require(
            [e[:1] + e[3:] for e in (role, press, release)]
            == [("roleDown", 76, 75), ("handKey", 76, 1), ("handKey", 76, 0)]
            and down <= press[1] <= role[1] <= role[2] <= press[2] <= frames[n - 1][0]
            and up <= release[1] <= release[2] <= end,
            "L 的处理器、动作或松开不符",
        )
        stages = [e for e in current if e[0] != "fireTick"]
        require(
            [e[:1] + e[3:] for e in stages]
            == [
                ("fireStart", 1101050, 75),
                ("firePart1", 1101051, 5),
                ("firePart2", 1101052, 37),
                ("fireEnd", duration - 2, 0),
            ],
            "创建或收招时机不符",
        )
        ticks = [e for e in current if e[0] == "fireTick"]
        require([e[3] for e in ticks] == expected, "角色或特效的局部帧序列变化")
        for i, e in enumerate(ticks):
            require(frames[n + i - 1][0] <= e[1] <= e[2] <= frames[n + i][0], "动作与应用帧错位")
        for row, container in zip(stages[:3], (role, ticks[6], ticks[38])):
            require(container[1] <= row[1] <= row[2] <= container[2], "创建特效未命中对应回调")
        require(frames[n + duration - 2][0] <= stages[3][1] <= stages[3][2] <= end, "收招位置不符")
        results.append(
            dict(handlerMs=press[1] - down, stagesMs=[e[1] - down for e in stages], ticks=len(ticks))
        )
    require(len(chain) == 2 * (duration + 3), "动作窗口外存在未解释的事件")
    return dict(casts=results)


def check(prefix, kind, root=ROOT):
    require(re.fullmatch("[0-9a-f]{4,32}", prefix), "报告编号不符")
    (path,) = (root / "reports").glob("ZaomengRegression-" + prefix + "*.json")
    report = read(path)
    require(
        report["ok"]
        and report.get("exit") == 0
        and report.get("workerExit") == 0
        and report["保护检查"]["对比路径数"] > 0
        and not report["保护检查"]["变化路径"],
        "报告失败或保护变化",
    )
    require(
        report["mode"]
        in (("fire", "kitFire") if kind == "fire" else ("battle", "dense", "upgrade", "field"))
        and report["runs"],
        "需要进关场景",
    )
    kit = report["mode"] == "kitFire"
    if kit:
        require(
            [r["kind"] for r in report["runs"]] == ["kitFire", "fireShots"], "需要关内换装及重启场景"
        )
    for run in report["runs"]:
        if kind != "fire" and run["kind"] in ("check", "gearReload"):
            continue
        require(
            (kit or run["kind"] == report["mode"]) and re.fullmatch("run-[a-f0-9]{12}", run["session"]),
            "任务或会话不符",
        )
        folder = root / "造梦西游4/sessions" / run["session"]
        require(read(folder / "process.json")["exit"] == run["exit"] == 0, "进程退出异常")
        frames = read(folder / "frames.json")
        times = validate(frames, read(folder / "marks.json"), run["steps"])
        events = trace_events(folder)
        if kind == "fire":
            samples = list(actors(folder / "actors.csv"))
            fight = checked_combat(samples, read(folder / "combat.json"), frames, run["combat"])
            switched = run["kind"] == "kitFire"
            if kit:
                rewards = read(folder / "combat.json")["rewards"]
                require(len(rewards) > 1 and rewards == run["combat"]["rewards"], "经验变化与报告不符")
                rows = read(folder / "gear.json")
                final = rows[-1]
                require(
                    len(rows) == (11 if switched else 1)
                    and final["label"] == "worn"
                    and final["bag"]
                    and final["live"] == final["stored"] == run["worn"]["pair"]
                    and final["stats"] == run["worn"]["stats"]
                    and final["spirit"] == run["worn"]["spirit"]
                    and rewards[-1][2:4] == run["worn"]["progress"],
                    "穿戴或奖励摘要不符",
                )
                if not switched:
                    prior = report["runs"][0]["worn"]
                    require(
                        prior["pair"] == final["live"]
                        and prior["stats"] == final["stats"]
                        and prior["progress"] == rewards[0][2:4],
                        "重启时状态未衔接",
                    )
            casts = fire_casts(samples, fight, frames, fire_times(times, switched), switched=switched)
            require(casts == run["fire"], "技能摘要与原始帧不符")
            ans = fire_chain(events, frames, casts, switched=switched)
        elif kind == "loop":
            rewards = read(folder / "combat.json")["rewards"]
            require(len(rewards) > 1 and rewards == run["combat"]["rewards"], "经验变化与报告不符")
            ans = ticks(events, frames, rewards)
        elif kind == "effects":
            ans = effects(inside_entry(events), root.resolve().parents[2])
        else:
            ans = conversion(inside_entry(events))
        yield dict(session=run["session"], game=report["game"], **ans)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("kind", choices=("raster", "effects", "loop", "fire"))
    cli.add_argument("reports", nargs="+")
    args = cli.parse_args()
    for prefix in args.reports:
        for result in check(prefix, args.kind):
            print(prefix, json.dumps(result, ensure_ascii=False))
