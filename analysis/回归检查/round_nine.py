"""Targeted underwater rematch resource-queue checks. Uses anonymous private AIR sessions."""
from __future__ import annotations

import json
from pathlib import Path
import sys

import run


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

    evidence = {"build": game, "sha256": digest, "exit": exit_code,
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
