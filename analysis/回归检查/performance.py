"""探索版独立基准。仅在专用桌面执行，默认只做启动冒烟。"""

import argparse
import ctypes
import json
import os
import platform
import re
import shutil
import subprocess
import sys
import threading
import traceback
import uuid
from pathlib import Path

import background_desktop as desktop
import run as r
from perf import cycles, monitor, scenes, stats, summary

SHOT_MODES = ("poses", "whiffShots", "fireShots", "kitFire")
FIELD_PAGES = ("fieldLight", "fieldPacked")
CYCLES = cycles.COUNTS


def smoke(game, report):
    # Only the package copy gets a disposable app ID and a tool path override.
    app_id = "local.codex.ZaomengSmoke." + uuid.uuid4().hex
    marker = Path(os.environ["APPDATA"]) / app_id
    assert not os.path.lexists(marker)
    desc = (r.LIVE / "ZaomengDev.xml").read_bytes()
    assert desc.count(b"<id>local.codex.ZaomengDev01</id>") == 1
    script = r.SANDBOX / "Start-Game.ps1"
    for target in (script, r.APP / "ZaomengDev.xml"):
        info = r.sandbox_entry(target)
        if info and (info.st_nlink != 1 or not target.is_file()):
            raise RuntimeError("冒烟副本路径异常")
    (r.APP / "ZaomengDev.xml").write_bytes(desc.replace(b"local.codex.ZaomengDev01", app_id.encode()))
    src = (r.PROJECT / "Start-Game.ps1").read_text(encoding="utf-8-sig")
    anchor = r"'D:\Codex\Tools\AIR-Runtime-30.0.0.107'"
    assert src.count(anchor) == 1
    script.write_text(src.replace(anchor, "$env:ZM4_SMOKE_AIR"), encoding="utf-8-sig")
    for name in ("test", "play"):
        assert not os.path.lexists(r.APP / "test-data" / (name + ".json"))
    sessions = r.APP / "sessions"
    old = set(sessions.iterdir())
    try:
        proc = subprocess.run(
            ["pwsh", "-NoProfile", "-File", str(script), "-Smoke", "-GameFile", game],
            cwd=r.SANDBOX,
            env=dict(os.environ, ZM4_SMOKE_AIR=str(r.AIR)),
            capture_output=True,
            timeout=90,
            creationflags=subprocess.CREATE_NO_WINDOW,
        )
        report["exit"] = proc.returncode
        print(proc.stdout, proc.stderr)
        (dest,) = set(sessions.iterdir()) - old
        report["session"] = dest.name
        report["result"] = result = r.result_ok(dest)
        assert proc.returncode == result["writes"] == 0 and result["configs"] == 225
    finally:
        r.discard_air_marker(marker)


def session(game, profile, steps, kind, report):
    log = dict(kind=kind, steps=steps)
    report.setdefault("runs", []).append(log)
    threads = []
    errors = []

    def observe(proc, dest):
        assert dest.parent == r.APP / "sessions" and dest.resolve() == dest
        log.update(session=dest.name, pid=proc.pid)

        def sample(target):
            try:
                target(proc, dest)
            except Exception:
                errors.append(traceback.format_exc())

        samplers = [monitor.monitor]
        if report["treeProbe"]:
            samplers.append(monitor.observe_tree)
        if report["gpuProbe"]:
            from perf import gpu

            samplers.append(gpu.sample)
        for sampler in samplers:
            thread = threading.Thread(target=sample, args=(sampler,))
            threads.append(thread)
            thread.start()

    dest = r.native(game, profile, steps, observer=observe)
    for thread in threads:
        thread.join(5)
    assert not errors and not any(t.is_alive() for t in threads), errors
    log["exit"] = r.load(dest / "process.json")["exit"]
    log["result"] = r.result_ok(dest)
    assert log["exit"] == 0 and log["result"]["configs"] == 225
    sampled = r.load(dest / "usage.json")
    assert sampled["pid"] == log["pid"]
    if report["treeProbe"]:
        log["tree"] = monitor.check_tree(r.load(dest / "tree.json"), sampled)
    usage = stats.checked_usage(sampled)
    idle, kernel, user = [b - a for a, b in zip(usage[0][6:], usage[-1][6:])]
    log["systemBusyPercent"] = round(100 * (1 - idle / (kernel + user)), 2)
    log.update(
        cpu=usage[-1][1] - usage[0][1],
        wall=usage[-1][0] - usage[0][0],
        peakMiB=usage[-1][4] / 1048576,
        privateMiB=max(u[3] for u in usage) / 1048576,
    )
    saves = r.load(dest / "saves.json")
    assert not saves["overflow"] and len(saves["rows"]) == log["result"]["writes"]
    log["saveBytes"] = sum(x[6] for x in saves["rows"])
    log["saveMs"] = sum(x[5] - x[0] for x in saves["rows"])
    frames = r.load(dest / "frames.json")
    marks = r.load(dest / "marks.json")
    times = stats.validate(frames, marks, steps)
    log["times"] = times
    offset, spread = stats.align(marks["clocks"], sampled["created"])
    log["clockSpreadMs"] = spread
    if report["gpuProbe"]:
        from perf import gpu

        log["gpu"] = gpu.summarize(r.load(dest / "gpu.json"), sampled, offset, times)
        if len(log["gpu"]["windows"]) != 3 or log["gpu"]["errors"]:
            raise ValueError("本轮 GPU 计数器未完整覆盖操作，不能用于对照")
    active = [u for u in usage if times[steps[2][0]] <= u[0] + offset <= frames[-1][0]]
    log["lowMiB"] = min(x[2] for x in active) / 1048576
    log["peakHandles"] = max(x[5] for x in usage)
    log["alignOffsetMs"] = offset
    if kind in ("battle", "bare", "visual", "poses", "dense", "upgrade", "fire", "fireShots"):
        log["entry"] = stats.metrics(frames, times[11300], times[17100])
        log["controls"] = stats.metrics(frames, times[18000], times[38300])
        log["return"] = stats.metrics(frames, times[42900], times[48700])
    log["all"] = stats.metrics(frames, times[steps[2][0]], frames[-1][0])
    log["windows"] = {
        t: stats.metrics(frames, times[t], times[t] + 1500)
        for t, operation, *_ in steps
        if operation != "pursue" and t >= 11000 and times[t] + 1500 <= frames[-1][0]
    }
    log["observations"] = {a[2]: r.get_obs(dest, a[2]) for a in steps if a[1] == "exists"}
    if (dest / "trace.json").exists():
        trace = summary.trace_events(dest)
        log["traceEvents"] = len(trace)
        assert not any(event[0] == "mismatch" for event in trace), "静帧对照不一致"
        if any(event[0] == "held" for event in trace):
            log["verifiedClips"] = sum(event[0] == "clip" for event in trace)
            log["verifiedFrames"] = sum(event[4] for event in trace if event[0] == "clip")
            log["verifiedHolds"] = sum(event[0] == "held" for event in trace)
            assert log["verifiedFrames"] >= log["verifiedHolds"] > 0
        if any(event[0] == "decoded" for event in trace):
            assert sum(event[0] == "inventory" for event in trace) == sum(
                step[1] == "checkpoint" for step in steps
            )
    if kind == "battleRest":
        from perf.compare import check_actor_frames

        samples = list(stats.actors(dest / "actors.csv"))
        check_actor_frames(samples, frames)
        log["cycles"] = cycles.battle_rest(
            samples,
            frames,
            usage,
            offset,
            times,
            log["observations"],
            r.load(dest / "combat.json")["terminal"],
        )
    if kind in CYCLES:
        samples = list(stats.actors(dest / "actors.csv"))
        log["cycles"] = []
        for i in range(CYCLES[kind]):
            t = 11300 + i * 24500
            a = times[t]
            b = times[t + 11500]
            c = times[t + 20500]
            d = times[t + 24000]
            span = [x for x in samples if a < x["t"] < b]
            fight = stats.combat(span)
            rest = [x["heap"] for x in samples if c < x["t"] <= d]
            trend = [x for x in active if c < x[0] + offset <= d]
            assert len(trend) >= 10 and rest, "缺少静置样本"
            log["cycles"].append(
                dict(
                    entry=stats.metrics(frames, a, times[t + 5200]),
                    whole=stats.metrics(frames, a, d),
                    fight=fight,
                    heapKiB=min(rest),
                    wsMiB=min(x[2] for x in trend) / 1048576,
                    privateMiB=min(x[3] for x in trend) / 1048576,
                    handles=min(x[5] for x in trend),
                    restSamples=len(trend),
                )
            )
            expected = 3 if kind == "cross" and i % 2 else 2
            assert fight["levels"] == [expected] and 72 in fight["states"] and fight["spent"]
            cycles.verify_cycle(fight, expected, times[t + 8750], times[t + 9100])
            assert [log["observations"][k + str(i)] for k in ("left", "town", "bag", "closed")] == [
                False,
                True,
                True,
                False,
            ]
    if kind == "idle":
        samples = list(stats.actors(dest / "actors.csv"))
        idle = [x for x in samples if times[33000] < x["t"] <= times[49000]]
        assert len(idle) > 300 and all(
            x["state"] == 1 and x["level"] == 2 and not any(v[1] > 0 for v in x["enemies"].values())
            for x in idle
        )
        assert log["observations"] == dict(town=True, left=False, back=True)
        assert {2, 6}.issubset({x["state"] for x in samples})
        log["townIdle"] = stats.metrics(frames, times[11300], times[27300])
        log["levelIdle"] = stats.metrics(frames, times[33000], times[49000])
    if kind == "mall":
        assert not log["observations"]["closed"]
        pages = r.load(dest / "shelves.json")
        assert [s[0] for s in pages] == ["open", "items", *map(str, range(14))]
        assert all(len(goods) == 9 for _, _, goods, _ in pages)
        assert all(
            sku > 0 and item == visible > 0 and ready == 1
            for _, _, goods, _ in pages
            for sku, item, visible, ready in goods
        )
        catalog = [tuple(entry[0] for entry in p[2]) for p in pages]
        assert catalog[0] != catalog[1]
        assert len(set(catalog[1:9])) == 8 and catalog[9:] == catalog[1:8][::-1]
        assert all(
            measured >= times[step[0]] and measured - times[step[0]] < 100
            for (_, measured, _, _), step in zip(pages, [s for s in steps if s[1] == "shelf"])
        )
        for t, limit in ((11400, 250), (13600, 220)):
            assert log["windows"][t]["n"] >= 15 and log["windows"][t]["worst"] <= limit
        log["turn"] = stats.metrics(frames, times[16000], times[30100])
        log["mall"] = dict(
            itemIds=len({entry[1] for p in pages for entry in p[2]}),
            icons=sum(len(p[2]) for p in pages),
            reads=[p[3] for p in pages],
        )
    if kind in ("pages", "lightbag", "packed", *FIELD_PAGES):
        log["pages"] = dict(re.findall(r"\bbagpage (\w+) (\d+)", r.log(dest)))
        expected = dict(first="1", last="8", back="1")
        offset = 0
        if kind in FIELD_PAGES:
            offset = scenes.FIELD_DELAY
            sequence = [*range(2, 9), *range(7, 0, -1)]
            expected.update({"step" + str(i): str(page) for i, page in enumerate(sequence, 1)})
            log["entry"] = stats.metrics(frames, times[11300], times[17000])
            log["return"] = stats.metrics(frames, times[40600], times[45100])
        assert log["pages"] == expected and not log["observations"]["closed"]
        log["turn"] = stats.metrics(frames, times[14000 + offset], times[21100 + offset])
    if kind in (
        "battle",
        "first",
        "firstDense",
        "cast",
        "castDense",
        "rush",
        "rushDense",
        "finish",
        "defeat",
        "visual",
        "poses",
        "fire",
        "fireShots",
        "kitFire",
        "whiff",
        "whiffShots",
        "contact",
        "stagger",
        "dense",
        "upgrade",
        "burst",
        "burstLong",
    ):
        samples = list(stats.actors(dest / "actors.csv"))
        log["combat"] = stats.combat(samples)
        evidence = r.load(dest / "combat.json")
        log["combat"]["terminal"] = evidence["terminal"]
        log["combat"]["rewards"] = evidence["rewards"]
        log["combat"]["enabled"] = next((t for t, _, value in evidence["control"] if value == 1), None)
        log["combat"]["firstEnemy"] = next(
            (x["t"] for x in samples if any(unit[1] > 0 for unit in x["enemies"].values())), None
        )
        if kind in (
            "battle",
            "dense",
            "upgrade",
            "first",
            "firstDense",
            "cast",
            "castDense",
            "rush",
            "rushDense",
        ):
            level = 3 if kind in ("dense", "firstDense", "castDense", "rushDense") else 2
            log["arrival"] = stats.arrival(samples, evidence["control"], frames, times[11300], level)
        if kind in ("first", "firstDense"):
            assert log["combat"]["levels"] == [level]
            assert log["observations"] == dict(left=False, town=True)
            log["entry"] = stats.metrics(frames, times[11300], times[17100])
            log["return"] = stats.metrics(frames, times[18400], times[23200])
            log["firstMove"] = stats.first_move(
                samples, frames, r.load(dest / "inputs.json"), log["arrival"], times[11300]
            )
        if kind in ("cast", "castDense", "rush", "rushDense"):
            assert log["combat"]["levels"] == [level]
            assert log["observations"] == dict(left=False, town=True)
            log["entry"] = stats.metrics(frames, times[11300], times[17100])
            log["return"] = stats.metrics(frames, times[22500], times[27600])
            events = r.load(dest / "inputs.json")
            if kind in ("rush", "rushDense"):
                log["casts"] = [
                    stats.rush_cast(
                        samples, frames, events, log["arrival"], log["combat"], times[11300]
                    )
                ]
            else:
                turn = stats.left_turn(samples, frames, events, log["arrival"], evidence["control"])
                log["turnInput"] = turn
                log["casts"] = stats.first_cast(
                    samples,
                    frames,
                    events[2:],
                    turn["frame"],
                    log["combat"],
                    times[11300],
                    times[19200],
                )
        if kind == "stagger":
            assert log["observations"] == dict(left=False, back=True)
            log["stagger"] = stats.stagger(
                samples,
                frames,
                r.load(dest / "inputs.json"),
                evidence["control"],
                log["combat"],
                times[21700],
                times[42000],
            )
            log["controls"] = stats.metrics(frames, times[21700], times[42000])
        if kind == "contact":
            assert log["observations"] == dict(left=False, back=True)
            assert log["combat"]["hurt"] and 5 in log["combat"]["states"]
            assert log["combat"]["levels"] == [2] and not log["combat"]["spent"]
            log["controls"] = stats.metrics(frames, times[21700], times[42000])
        log["combat"]["wushuang"] = any(a[3] for a in evidence["status"])
        log["combat"]["peakXp"] = max((a[2] for a in evidence["status"]), default=0)
        log["combat"]["peakLiving"] = max(sum(v[1] > 0 for v in a["enemies"].values()) for a in samples)
        if kind in ("whiff", "whiffShots"):
            fight = log["combat"]
            log["entry"] = stats.metrics(frames, times[11300], times[17100])
            log["controls"] = stats.metrics(frames, times[18000], times[38300])
            log["return"] = stats.metrics(frames, times[38300], times[43300])
            assert log["observations"] == dict(left=False, back=True)
            assert fight["levels"] == [2] and not fight["peakLiving"] and not fight["hits"]
            assert not (fight["terminal"] or fight["hurt"] or fight["combo"])
            assert 41 in fight["states"] and len(fight["spent"]) == 2
            for event, step in zip(fight["spent"], (27500, 31500)):
                assert event[2:] == [19, 72] and times[step] <= event[0] < times[step] + 1500
        if kind in ("fire", "fireShots", "kitFire"):
            expected = dict(left=False, bag=True, town=True)
            fire_times = stats.fire_times(times, kind == "kitFire")
            if kind == "kitFire":
                expected.update(closed=False, closedAgain=False)
                log["entry"] = stats.metrics(frames, times[11300], times[17100])
                log["controls"] = stats.metrics(frames, fire_times[18000], fire_times[38300])
                log["return"] = stats.metrics(frames, fire_times[42900], fire_times[48700])
                assert not any(r["enemies"] for r in samples if r["t"] < fire_times[18000])
            assert log["observations"] == expected
            log["arrival"] = stats.arrival(samples, evidence["control"], frames, times[11300], 3)
            log["fire"] = stats.fire_casts(
                samples, log["combat"], frames, fire_times, switched=kind == "kitFire"
            )
        if kind in SHOT_MODES:
            log["poses"] = poses = r.load(dest / "poses.json")
            by_frame = {row["frame"]: row for row in samples}
            assert len({x[0] for x in poses}) == len(poses)
            for label, now, frame, action, local, x, y, mp, combo in poses:
                assert re.fullmatch(r"attack-\d+|skill-\d+|strike-\d+|combo|recovery", label)
                shot = dest / (label + ".png")
                assert shot.is_file() and shot.stat().st_size > 0
                row = by_frame[frame]
                assert [row[k] for k in ("t", "state", "x", "y", "mp", "combo")] == [
                    now,
                    action,
                    x,
                    y,
                    mp,
                    combo,
                ]
                if "-" in label:
                    assert local == int(label.split("-")[1])
                    skill = 75 if kind in ("fireShots", "kitFire") else 72
                    assert action == (41 if label.startswith("attack-") else skill)
            assert sum(p[0].startswith("skill-") for p in poses) >= 3, "缺少技能关键帧"
            assert any(p[0].startswith("attack-") for p in poses), "缺少普攻关键帧"
            assert any(p[0] == "recovery" for p in poses), "缺少收招"
            if kind in ("fireShots", "kitFire"):
                assert any(p[0] == "combo" and p[3] == 75 and p[8] > 0 for p in poses), "缺少命中截图"
                for cast, prefix in zip(log["fire"], ("skill-", "strike-")):
                    series = [p for p in poses if p[0].startswith(prefix)]
                    assert [p[4] for p in series] == [1, 3, 5, 7, 11, 18, 24, 31, 37, 39, 46, 54, 57], (
                        "火魔斩关键帧不完整"
                    )
                    assert all(cast["first"] <= p[2] < cast["first"] + cast["count"] for p in series)
        if kind in ("burst", "burstLong"):
            extra = scenes.BURST_EXTRA if kind == "burstLong" else 0
            assert log["observations"] == dict(left=False, back=True)
            assert log["combat"]["levels"] == [3] and log["combat"]["terminal"]
            assert log["combat"]["wushuang"] and log["combat"]["peakXp"] >= 10000
            transitions = evidence["status"]
            press = [x[0] for x in r.load(dest / "inputs.json") if x[2:] == [32, 1]]
            releases = []
            for i, (when, frame, xp, active, remaining) in enumerate(transitions):
                if not active or i == 0 or transitions[i - 1][3]:
                    continue
                assert transitions[i - 1][2] >= 10000 and xp == 0 and remaining > 0
                command = max(t for t in press if t <= when)
                ended = next((x[0] for x in transitions[i + 1 :] if not x[3]), None)
                assert ended is not None and ended - when >= 14000
                releases.append(
                    dict(
                        press=command,
                        begin=when,
                        frame=frame,
                        end=ended,
                        peak=transitions[i - 1][2],
                        near=stats.metrics(frames, when - 1500, when + 1500),
                        active=stats.metrics(frames, when, ended),
                    )
                )
            assert releases
            log["releases"] = releases
            log["entry"] = stats.metrics(frames, times[11300], times[16800])
            log["controls"] = stats.metrics(frames, times[17500], times[204100 + extra])
            log["return"] = stats.metrics(frames, times[205000 + extra], times[210000 + extra])
        if kind == "defeat":
            death = [x for x in samples if x["state"] >= 0 and x["hp"] == 0]
            log["death"] = [[x["t"], x["frame"], x["state"]] for x in death[:1]]
            assert log["observations"] == dict(left=False, defeat=True, back=True)
            assert "MissonComplete create game over: result=0" in r.log(dest)
            assert death and log["combat"]["levels"] == [15] and log["combat"]["hurt"]
            assert not log["combat"]["spent"] and log["combat"]["peakLiving"] > 0
        if kind == "finish":
            assert log["observations"] == dict(left=False, victory=True, back=True)
            assert "MissonComplete create game over: result=1" in r.log(dest)
            assert log["combat"]["terminal"] or log["combat"]["hits"]
            return log
    if kind in ("bag", "reload"):
        state = r.get_obs(dest, "reload" if kind == "reload" else "after")
        assert state["worn"] == state["saved"] == scenes.IDS and state["bag"]
        assert not state["items"] and not set(state["worn"]).intersection(state["equips"])
    return log


def gear_test(game, mode, report):
    capacity = mode in ("lightbag", "packed", *FIELD_PAGES)
    extra = 192 if mode in ("packed", "fieldPacked") else 0
    seed = scenes.gear_seed
    if capacity:

        def seed(fixture):
            scenes.capacity_seed(fixture, extra)

    name = r.profile(seed)
    root = r.APP / "test-data" / (name + ".json")

    def inventory():
        data = r.load(root)[0]["data"]
        gear = data["p1"]["equipments"]
        return dict(
            equipped=[
                gear[p]["entityId"] if gear.get(p) not in (None, -1) else None
                for p in ("weapon", "armor")
            ],
            items=sorted(x["entityId"] for x in data["equipsBag"]["items"] if x),
            spirit=data["spirit"],
            buffs=sorted(x["buffId"] for x in data["buffs"]),
        )

    start = inventory()
    field = mode in ("field", *FIELD_PAGES)
    if capacity:
        steps = scenes.field_capacity() if field else scenes.capacity()
    else:
        steps = scenes.gear(field)
    log = session(game, name, steps, mode, report)
    folder = r.APP / "sessions" / log["session"]
    if field:
        assert log["observations"]["town"] and not log["observations"]["left"]
        samples = list(stats.actors(folder / "actors.csv"))
        live = stats.combat(samples)
        assert live["levels"] == [2] and not live["hurt"]
        assert not any(hp > 0 for row in samples for _, hp, *_ in row["enemies"].values())
    assert not log["observations"]["closed"] and not log["observations"]["closedAgain"]
    end = inventory()
    check = session(
        game,
        name,
        r.BASE + [r.click(11500, "btn_bb"), [13500, "gear-state", "reload"], [14500, "exit"]],
        "gearReload",
        report,
    )
    rows = r.load(folder / "gear.json") + r.load(r.APP / "sessions" / check["session"] / "gear.json")
    assert [x["label"] for x in rows] == [
        "start",
        *map(str, range(2 if capacity else 8)),
        "again",
        "reload",
    ]
    report["gear"] = rows
    gear = [[k, "gear-" + str(k)] for k in scenes.GEAR]
    a, b, c, d = gear
    gear.extend([scenes.GEAR[2 + i % 2], "extra-" + str(i)] for i in range(extra))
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

    if capacity:
        expected = expected[:3] + expected[-2:]

    def powers(directory):
        return [
            json.loads(line[line.index("{") :])
            for line in r.log(directory).splitlines()
            if '"normalAtkpoint"' in line and "{" in line
        ]

    responses = powers(folder) + powers(r.APP / "sessions" / check["session"])
    assert len(responses) == len(rows) == len(expected), "战力响应数量不符"
    for seen, pair, response in zip(rows, expected, responses):
        assert seen["powerIndex"] in (1, 2) and response["code"] == 200
        key = "normalAtkpoint" if seen["powerIndex"] == 1 else "atkpoint"
        assert seen["stats"][-1] == response[key] and response[key] > 0
        assert seen["bag"] and seen["live"] == seen["stored"] == pair, seen
        assert (
            sorted(seen["items"])
            == sorted(seen["savedItems"])
            == sorted(x for x in gear if x not in pair)
        ), seen
        assert sorted(seen["buffs"]) == start["buffs"] and seen["spirit"] == start["spirit"]
    assert (
        end == inventory() == dict(start, equipped=[a[1], b[1]], items=sorted(x[1] for x in gear[2:]))
    )
    if not capacity:
        assert rows[0]["stats"] == rows[6]["stats"]
        assert rows[4]["stats"][:5] == [4907, 753, 556, 114, 0]
        assert rows[2]["stats"][-1] < rows[4]["stats"][-1]
    assert rows[0]["stats"][:5] == [4809, 753, 541, 110, 0]
    assert rows[2]["stats"][:5] == [4858, 753, 549, 112, 0]
    assert rows[0]["stats"][-1] < rows[2]["stats"][-1]
    assert all(x["stats"] == rows[2]["stats"] for x in rows[-3:])
    assert all(x["equipmentBuffs"] == rows[2]["equipmentBuffs"] for x in rows[-3:])
    if mode == "equipped":
        # Exercise a fresh full conversion with real gear left by the previous two processes.
        game_run = session(game, name, scenes.equipped(), "battle", report)
        assert game_run["observations"] == dict(left=False, bag=True, town=True)
        fight = game_run["combat"]
        assert fight["levels"] == [2] and fight["peakLiving"] > 0
        assert fight["combo"] and (fight["hits"] or fight["terminal"]) and fight["spent"]
        assert {41, 72}.issubset(fight["states"]) and fight["position"][1] > fight["position"][0]
        (worn,) = r.load(r.APP / "sessions" / game_run["session"] / "gear.json")
        assert worn["label"] == "inBattle" and worn["bag"]
        assert worn["live"] == worn["stored"] == rows[-1]["live"] == [a, b]
        assert inventory()["equipped"] == end["equipped"]
        report["inBattleGear"] = worn["live"]


def kit_fire_test(game, report):
    """Compare a partial redraw with a fresh load of the same two real equipment instances."""
    name = r.profile(scenes.kit_seed)
    path = r.APP / "test-data" / (name + ".json")
    original = r.load(path)[0]["data"]
    prior = [original["p1"][key] for key in ("level", "experience")]
    buffs = sorted(x["buffId"] for x in original["buffs"])
    equipped = [[n, "gear-" + str(n)] for n in scenes.GEAR[:2]]
    for switch in (True, False):
        kind = "kitFire" if switch else "fireShots"
        log = session(game, name, scenes.kit_fire(switch), kind, report)
        folder = r.APP / "sessions" / log["session"]
        rows = r.load(folder / "gear.json")
        if switch:
            stats.check_switches(rows[:-1], scenes.GEAR, original["spirit"], buffs)
            expected = rows[-2]
        else:
            assert len(rows) == 1
        worn = rows[-1]
        assert worn["label"] == "worn" and worn["bag"]
        assert worn["live"] == worn["stored"] == expected["live"] == equipped
        assert sorted(worn["items"]) == sorted(worn["savedItems"])
        assert (
            worn["stats"] == expected["stats"] and worn["equipmentBuffs"] == expected["equipmentBuffs"]
        )
        assert sorted(worn["buffs"]) == buffs
        data = r.load(path)[0]["data"]
        role = data["p1"]
        assert [
            [role["equipments"][slot][k] for k in ("id", "entityId")] for slot in ("weapon", "armor")
        ] == equipped
        assert sorted([x["id"], x["entityId"]] for x in data["equipsBag"]["items"] if x) == sorted(
            worn["items"]
        )
        assert data["spirit"] == worn["spirit"] and sorted(x["buffId"] for x in data["buffs"]) == buffs
        assert {
            s["skillId"] for s in role["fightSkills"] if s["type"] == "attack" and s["level"] == 1
        } >= {1101040, 1101050}
        rewards = log["combat"]["rewards"]
        assert rewards[0][2:4] == prior and len(rewards) > 1
        prior = [role["level"], role["experience"]]
        assert rewards[-1][2:4] == prior
        log["worn"] = dict(
            pair=worn["live"], stats=worn["stats"], spirit=worn["spirit"], progress=prior
        )


def run_scene(game, mode, report):
    def check(part):
        descriptor = r.APP / r.GROUP_DESCRIPTOR.get()
        assert descriptor.resolve().parent == r.APP / "test-data"
        assert "local.codex.ZaomengRegression.parallel." in descriptor.read_text()
        if mode == "upgrade":

            def near_level(data):
                assert data[0]["data"]["p1"]["level"] == 6
                data[0]["data"]["p1"]["experience"] = 699

            name = r.profile(near_level)
            log = session(game, name, scenes.battle(), mode, report)
            rewards = log["combat"]["rewards"]
            assert rewards[0][2:4] == [6, 699] and rewards[-1][2] > 6 and log["observations"]["town"]
            after = r.load(r.APP / "test-data" / (name + ".json"))[0]["data"]["p1"]
            assert after["level"] == rewards[-1][2] and after["experience"] == rewards[-1][3]
            session(
                game, name, r.BASE + [r.state(11400, "reload", []), [12800, "exit"]], "check", report
            )
            state = r.get_state(r.APP / "sessions" / report["runs"][-1]["session"], "reload")
            assert state["level"] == after["level"] and state["diskExp"] == after["experience"]
        elif mode == "items":

            def launch(game, name, steps):
                run = session(game, name, steps, "items" if len(steps) > 5 else "itemReload", report)
                return r.APP / "sessions" / run["session"]

            checks = r.Results("explore", game, set(r.ITEM_CASES))
            r.items(checks, launch)
            report["items"] = checks.rows
            assert set(checks.rows) == set(r.ITEM_CASES)
            assert all(x["状态"] == "通过" for x in checks.rows.values()), checks.rows
        elif mode in ("finish", "defeat"):
            victory = mode == "finish"
            name = r.profile(None if victory else scenes.defeat_seed)
            path = r.APP / "test-data" / (name + ".json")

            def persisted():
                data = r.load(path)[0]["data"]
                return dict(
                    level=data["p1"]["level"],
                    exp=data["p1"]["experience"],
                    spirit=data["spirit"],
                    clears=sum(
                        x["num"] for x in data["copyHistory"] if x["id"] == (2 if victory else 15)
                    ),
                    inventory=sorted(
                        [bag, x["id"], x.get("count", 1)]
                        for bag in ("equipsBag", "itemsBag")
                        for x in data[bag]["items"]
                        if x
                    ),
                )

            report["before"] = persisted()
            session(game, name, getattr(scenes, mode)(), mode, report)
            report["after"] = persisted()
            reload = session(
                game,
                name,
                r.BASE
                + [r.obs(11400, "back", scenes.TOWN), r.state(12100, "reload", []), [13500, "exit"]],
                "check",
                report,
            )
            report["reload"] = persisted()
            assert report["after"]["clears"] == report["before"]["clears"] + int(victory)
            if not victory:
                assert report["after"] == report["before"]
            state = r.get_state(r.APP / "sessions" / reload["session"], "reload")
            assert (state["level"], state["diskExp"], state["diskSpirit"]) == (
                report["after"]["level"],
                report["after"]["exp"],
                report["after"]["spirit"],
            )
            assert reload["observations"]["back"] and report["after"] == report["reload"]
        elif mode == "cycleReload":
            from perf import cycle_reload

            cycle_reload.reload_copy(game, report, session)
        elif mode == "battleRest":
            session(game, r.profile(), scenes.battle_rest(), mode, report)
        elif mode in CYCLES:
            session(game, r.profile(), scenes.cycles(CYCLES[mode], mode == "cross"), mode, report)
        elif mode in ("cast", "castDense", "rush", "rushDense"):
            level = 3 if mode in ("castDense", "rushDense") else 2
            session(game, r.profile(), scenes.cast(level, mode in ("rush", "rushDense")), mode, report)
        elif mode in ("first", "firstDense"):
            session(game, r.profile(), scenes.first_move(2 if mode == "first" else 3), mode, report)
        elif mode in ("whiff", "whiffShots"):
            session(game, r.profile(), scenes.whiff(), mode, report)
        elif mode in ("idle", "pages", "mall", "contact", "stagger", "burst", "burstLong"):
            session(game, r.profile(), getattr(scenes, mode)(), mode, report)
        elif mode in ("gear", "field", "equipped", "lightbag", "packed", *FIELD_PAGES):
            gear_test(game, mode, report)
        elif mode == "kitFire":
            kit_fire_test(game, report)
        elif mode in ("fire", "fireShots"):
            session(game, r.profile(scenes.fire_seed), scenes.fire(), mode, report)
        elif mode == "bag":
            profile = r.profile(scenes.equip_seed)
            log = session(game, profile, scenes.bag(), mode, report)
            reload = session(game, profile, scenes.bag(True), "reload", report)
            assert reload["observations"]["open"]
            assert log["observations"] == dict(open=True, closed=False, reopen=True)
        else:
            steps = (
                getattr(scenes, mode)()
                if mode in ("visual", "dense")
                else scenes.battle(mode in ("battle", "poses"))
            )
            log = session(game, r.profile(), steps, mode, report)
            assert log["observations"] == dict(left=False, bag=True, town=True)
            if mode in ("battle", "visual", "poses", "dense"):
                fight = log["combat"]
                assert fight["levels"] == ([3] if mode == "dense" else [2]) and fight["peakLiving"] > 0
                assert (fight["hits"] or fight["terminal"]) and fight["combo"] and fight["spent"], (
                    "缺少命中或耗蓝"
                )
                assert (
                    41 in fight["states"]
                    and 72 in fight["states"]
                    and fight["position"][0] < fight["position"][1]
                )
        part.add("PERF", lambda: "通过")

    result = r.run_parallel_group("explore", game, {"PERF"}, check)
    assert result["PERF"]["状态"] == "通过", result


def select(launcher, build):
    if not build:
        return r.copy_build(launcher, "explore")
    source = Path(build).resolve(strict=True)
    base = (r.PROJECT / "analysis/AS3Project/builds").resolve(strict=True)
    if not source.is_relative_to(base) or not re.fullmatch(r"game-[0-9a-f]{16}\.swf", source.name):
        raise ValueError("仅允许哈希命名的本地编译产物")
    digest = r.sha(source)
    if not digest.startswith(source.name[5:-4]):
        raise ValueError("文件名哈希不符")
    target = r.APP / source.name
    if r.sandbox_entry(target) is None:
        with source.open("rb") as src, target.open("xb") as dst:
            shutil.copyfileobj(src, dst)
    if r.sha(target) != digest:
        raise ValueError("沙盒中同名构建不一致")
    return source.name, digest


def worker(name, path, mode, build, repeat, gpu, tree, from_cycle):
    if not name.startswith(desktop.PREFIX) or desktop.thread_desktop() != name:
        raise RuntimeError("私有桌面校验失败")
    if path.parent != r.SANDBOX / "reports" or path.name != name + ".json":
        raise RuntimeError("报告路径错误")
    report = dict(mode=mode, desktop=name, ok=False, gpuProbe=gpu, treeProbe=tree)
    if from_cycle:
        report["fromCycle"] = from_cycle
    with path.with_suffix(".log").open("x", encoding="utf-8", buffering=1) as log:
        sys.stdout = sys.stderr = log
        try:
            launcher = r.prepare(performance=mode != "smoke", poses=mode in SHOT_MODES)
            game, digest = select(launcher, build)
            assert r.sha(r.APP / game) == digest
            report.update(
                game=game,
                sha256=digest,
                fixture=r.sha(r.FIXTURE),
                harness=r.sha(r.APP / "test-data/Regression.swf"),
                probeSource={
                    f.relative_to(r.HERE).as_posix(): r.sha(f)
                    for f in [
                        *sorted((r.HERE / "harness").rglob("*.as")),
                        r.HERE / "perf/stage.py",
                        r.HERE / "perf/probe.as",
                        *([r.HERE / "perf/poses.as"] if mode in SHOT_MODES else []),
                    ]
                }
                if mode != "smoke"
                else None,
                system=platform.platform(),
                python=sys.version,
                dpi=ctypes.windll.user32.GetDpiForSystem(),
                revision=subprocess.check_output(
                    ["git", "rev-parse", "HEAD"],
                    cwd=r.HERE,
                    text=True,
                    creationflags=subprocess.CREATE_NO_WINDOW,
                ).strip(),
            )
            if mode == "smoke":
                smoke(game, report)
            else:
                for _ in range(repeat):
                    run_scene(game, mode, report)
                    r.dump(path, report)
            report["ok"] = True
        except Exception:
            traceback.print_exc()
        finally:
            r.dump(path, report)
    return int(not report["ok"])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "mode",
        choices=[
            "smoke",
            "battle",
            "battleRest",
            "first",
            "firstDense",
            "cast",
            "castDense",
            "rush",
            "rushDense",
            "bare",
            "bag",
            "gear",
            "field",
            "equipped",
            "lightbag",
            "packed",
            *FIELD_PAGES,
            *CYCLES,
            "cycleReload",
            "idle",
            "pages",
            "mall",
            "contact",
            "stagger",
            "dense",
            "burst",
            "burstLong",
            "upgrade",
            "items",
            "finish",
            "defeat",
            "visual",
            "poses",
            "fire",
            "fireShots",
            "kitFire",
            "whiff",
            "whiffShots",
        ],
    )
    parser.add_argument("--build", type=lambda p: str(Path(p).resolve(strict=True)))
    parser.add_argument("--repeat", type=int, choices=range(1, 11), default=1)
    parser.add_argument(
        "--gpu", action="store_true", help="单独观察本次 ADL 的 GPU 引擎计数，不参加配对"
    )
    parser.add_argument("--tree", action="store_true", help="单独采样 ADL 线程和进程树，不参加配对")
    parser.add_argument("--from-cycle", help="同一版本已完成的 endurance 或 soak 报告前缀")
    parser.add_argument("--worker", nargs=2)
    args = parser.parse_args()
    if args.mode == "cycleReload":
        if not re.fullmatch("[a-f0-9]{8,32}", args.from_cycle or "") or args.repeat != 1:
            parser.error("cycleReload 需要 --from-cycle 加唯一的长测报告前缀，每次仅核对一份")
    elif args.from_cycle is not None:
        parser.error("--from-cycle 仅用于 cycleReload")
    if args.tree and (args.gpu or args.mode == "smoke"):
        parser.error("--tree 单独使用，且不适用于冒烟")
    if args.gpu and args.mode not in ("battle", "dense"):
        parser.error("--gpu 仅适用于 battle 和 dense")
    if (args.mode == "smoke" or CYCLES.get(args.mode, 0) >= 10) and args.repeat != 1:
        parser.error("冒烟与长测每次只执行一组")
    if not __debug__:
        raise RuntimeError("需要启用断言")
    if args.worker:
        return worker(
            args.worker[0],
            Path(args.worker[1]),
            args.mode,
            args.build,
            args.repeat,
            args.gpu,
            args.tree,
            args.from_cycle,
        )
    with r.run_lock():
        protected = r.protected_paths()
        name = desktop.PREFIX + uuid.uuid4().hex
        path = r.SANDBOX / "reports" / (name + ".json")
        path.parent.mkdir(exist_ok=True)
        r.sandbox_entry(path.parent)
        print(path, flush=True)
        cmd = [
            sys.executable,
            "-B",
            "-X",
            "utf8",
            str(Path(__file__).resolve()),
            args.mode,
            "--worker",
            name,
            str(path),
            "--repeat",
            str(args.repeat),
        ]
        if args.gpu:
            cmd.append("--gpu")
        if args.tree:
            cmd.append("--tree")
        if args.from_cycle:
            cmd.extend(["--from-cycle", args.from_cycle])
        if args.build:
            cmd.extend(["--build", args.build])
        code = 1
        try:
            code = desktop.run_on_private_desktop(name, cmd, r.HERE)
        finally:
            report = r.load(path) if path.exists() else {"ok": False}
            changed = r.check_protection(report, protected)
            report["workerExit"] = code
            report["exit"] = int(bool(code or changed or not report.get("ok")))
            r.dump(path, report)
            print(
                {
                    k: report[k]
                    for k in ("mode", "game", "sha256", "workerExit", "exit", "保护检查")
                    if k in report
                }
            )
        return report["exit"]


if __name__ == "__main__":
    raise SystemExit(main())
