"""Private anonymous-session test for Wanlingguan task completion and claim."""
from __future__ import annotations

import json
import re
import sys
import traceback
import uuid
from pathlib import Path

import background_desktop as desk
import round_five
import run


def check(result):
    launcher = run.prepare()
    game, digest = run.copy_build(launcher, "explore")
    def seed(fixture):
        round_five.seed(fixture)
        fixture[0]["data"]["p1"]["level"] = 100
    profile = run.profile(seed)
    session = run.native(game, profile, run.BASE + [
        [12000, "pet-task-completion"], [15000, "exit"]
    ])
    events = (session / "events.log").read_text("utf-8", errors="replace")
    if (run.load(session / "process.json").get("exit") != 0
            or not run.result_ok(session)):
        raise AssertionError({"session": str(session), "tail": events[-5000:]})
    payload = run.load(session / "obs-pet-tasks.json")
    expected = {100006: (7005, 3), 100007: (7002, 3), 100008: (7004, 3),
                100009: (7003, 3), 20027: (7005, 1), 20028: (7003, 1)}
    saved = {int(row["id"]): row for row in payload["saved"]}
    live = {int(row["id"]): row for row in payload["live"]}
    if set(saved) != set(expected) or set(live) != set(expected):
        raise AssertionError({"saved": saved, "live": live})
    for task_id, (dungeon_id, wins) in expected.items():
        row = saved[task_id]
        if row["state"] != 1:
            raise AssertionError({"task": task_id, "row": row})
        if task_id < 20000 and row["dungeonCnt"] != wins:
            raise AssertionError({"task": task_id, "row": row, "expected": wins})
        if live[task_id]["state"] != 1:
            raise AssertionError({"task": task_id, "live": live[task_id]})
    claims = {int(row["id"]): row["response"] for row in payload["claims"]}
    if set(claims) != set(expected) or any(not response for response in claims.values()):
        raise AssertionError({"claims": claims})
    result.update(build=game, sha256=digest, session=session.name,
                  progress={str(k): saved[k] for k in sorted(saved)}, claims=claims)


def main():
    if not __debug__:
        raise RuntimeError("assertions disabled")
    name = desk.PREFIX + uuid.uuid4().hex
    report = run.SANDBOX / "reports" / (name + "-pet-tasks.json")
    with run.run_lock():
        before = run.protected_paths()
        result = {"desktop": name}
        try:
            code = desk.run_on_private_desktop(
                name, [sys.executable, "-B", "-X", "utf8", str(Path(__file__).resolve()), name],
                run.HERE, deadline=240)
            child = run.load(report) if report.exists() else {"error": "child report missing"}
            result.update(child)
            result["exit"] = code
            changed = run.check_protection(result, before)
            result["protected_changes"] = changed
            result["exit"] = int(bool(code or changed or child.get("error")))
        except Exception:
            result["error"] = traceback.format_exc()
            result["exit"] = 1
        finally:
            run.dump(report, result)
            run.cleanup_sandbox()
    print(json.dumps(result, ensure_ascii=False))
    return result["exit"]


if len(sys.argv) == 2:
    name = sys.argv[1]
    result = {"desktop": name}
    try:
        check(result)
    except Exception:
        result["error"] = traceback.format_exc()
        return_code = 1
    else:
        return_code = 0
    run.dump(run.SANDBOX / "reports" / (name + "-pet-tasks.json"), result)
    raise SystemExit(return_code)


if __name__ == "__main__":
    raise SystemExit(main())
