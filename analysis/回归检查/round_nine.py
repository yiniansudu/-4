"""Targeted underwater rematch resource-queue checks. Uses anonymous private AIR sessions."""
from __future__ import annotations

import json
import re
from pathlib import Path
import sys

import run


def water_buff_cycle(game):
    # 现场顺序。上一战两个特效仍在队列时，预读地图并加载 20 项资源。
    session = run.native(game, run.profile(), run.BASE + [
        [11200, "r9-water-buff"], [33000, "exit"]
    ])
    events = (session / "events.log").read_text("utf-8", errors="replace")
    air = (session / "air-output.log").read_text("utf-8", errors="replace")
    rounds = re.findall(r"R9_ROUND_DONE round=(\d+) firstBoss=(\d+) secondBoss=(\d+)", events)
    stages = re.findall(r"R9_STAGE_DONE round=(\d+) stage=([\w-]+)", events)
    expected = [(n, label) for n, first, second in rounds for label in
                ("water-entry", "first-boss-" + first, "restart-water", "second-boss-" + second)]
    effects = re.findall(r"WATER_FX count=(\d+) frames=(\d+) ms=(\d+)", events)
    times = [int(t) for t in re.findall(r"WATER_TIME (?:water-entry|restart-water) ms=(\d+)", events)]
    bundles = events.count('REAL_BUNDLE_START total=20 urls=["assets/map/senlinshuidiV4.dat"')
    bad = [s for s in ("REAL_BUNDLE_FAIL", "资源加载阶段超时", "资源加载失败收敛",
                       "素材解码失败", "SecurityError", "Error #3207") if s in events or s in air]
    if (run.load(session / "process.json").get("exit") != 0 or not run.result_ok(session)
            or bad or bundles != 40 or len(times) != 40
            or [int(n) for n, _, _ in rounds] != list(range(1, 21))
            or any({row[i] for row in rounds} != {"3301", "3303", "3304", "3313"} for i in (1, 2))
            or stages != expected or "R9_RESOURCE_CYCLES_COMPLETE rounds=20" not in events
            or [int(n) for n, _, _ in effects] != list(range(1, 41))
            or any(int(frames) < 1 for _, frames, _ in effects)):
        raise AssertionError({"session": str(session), "rounds": rounds, "stages": stages,
                              "effects": effects, "errors": bad, "bundles": bundles, "tail": events[-1800:]})
    return {"session": str(session), "effects": len(effects), "rounds": rounds, "stages": len(stages),
            "water_completions_ms": times, "bundles": bundles}


def exercise(launcher=None):
    launcher = launcher or run.prepare()
    game, digest = run.copy_build(launcher, "explore")
    profile = run.profile()
    session = run.native(game, profile, run.BASE + [
        [11200, "r9-rechallenge-resources"], [30000, "exit"]
    ])
    events = (session / "events.log").read_text("utf-8", errors="replace")
    rounds = [line for line in events.splitlines() if "R9_ROUND_DONE " in line]
    stages = [line for line in events.splitlines() if "R9_STAGE_DONE " in line]
    failures = [line for line in events.splitlines() if "REAL_BUNDLE_FAIL " in line]
    timeouts = [line for line in events.splitlines() if "资源加载阶段超时" in line]
    expected_bosses = {3301, 3303, 3304, 3313}
    boss_counts = {boss: sum(int(line.split(" firstBoss=", 1)[1].split()[0]) == boss
                             for line in rounds) +
                   sum(int(line.split(" secondBoss=", 1)[1].split()[0]) == boss
                       for line in rounds)
                   for boss in expected_bosses}
    exit_code = run.load(session / "process.json").get("exit")
    if (exit_code != 0 or len(rounds) != 20 or len(stages) != 80 or failures or timeouts
            or "R9_RESOURCE_CYCLES_COMPLETE rounds=20" not in events
            or any(count == 0 for count in boss_counts.values()) or not run.result_ok(session)):
        raise AssertionError({"session": str(session), "exit": exit_code,
                              "rounds": len(rounds), "stages": len(stages),
                              "failures": failures, "timeouts": timeouts,
                              "boss_counts": boss_counts, "tail": events[-8000:]})

    invalid_path = run.APP / "assets" / "man" / "r9-invalid" / "1.swf"
    invalid_path.parent.mkdir(parents=True, exist_ok=True)
    invalid_path.write_bytes(b"not a valid SWF")
    try:
        invalid_profile = run.profile()
        invalid_session = run.native(game, invalid_profile, run.BASE + [
            [11200, "r9-invalid-swf"], [30000, "exit"]
        ])
        invalid_events = (invalid_session / "events.log").read_text("utf-8", errors="replace")
        invalid_exit = run.load(invalid_session / "process.json").get("exit")
        fail_count = sum("REAL_BUNDLE_FAIL assets/man/r9-invalid/1.swf" in line
                         for line in invalid_events.splitlines())
        if (invalid_exit != 0 or fail_count != 1 or
                "R9_INVALID_SWF_BUNDLE_COMPLETE" not in invalid_events or
                not run.result_ok(invalid_session)):
            raise AssertionError({"session": str(invalid_session), "exit": invalid_exit,
                                  "fail_count": fail_count, "tail": invalid_events[-5000:]})
    finally:
        invalid_path.unlink(missing_ok=True)
        try:
            invalid_path.parent.rmdir()
        except OSError:
            pass

    evidence = {"water_buff": water_buff_cycle(game), "build": game, "sha256": digest, "exit": exit_code,
                "resource_cycles": {"rounds": len(rounds), "stages": len(stages),
                                    "first_and_second_boss_counts": boss_counts,
                                    "rounds_log": rounds,
                                    "session": str(session)},
                "malformed_swf": {"retries_then_bundle_drained": fail_count,
                                  "session": str(invalid_session)}}
    report_dir = run.SANDBOX / "reports"
    report_dir.mkdir(exist_ok=True)
    report_path = report_dir / "round-nine-targeted.json"
    report_path.write_text(json.dumps(evidence, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    return evidence


if __name__ == "__main__":
    print(json.dumps(exercise(), ensure_ascii=False))
