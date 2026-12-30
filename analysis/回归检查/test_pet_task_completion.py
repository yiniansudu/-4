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
    baseline = run.load(run.FIXTURE)
    round_five.seed(baseline)
    baseline_data = baseline[0]["data"]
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
    reload_session = run.native(game, profile, run.BASE + [
        [12000, "pet-task-reload"], [15000, "exit"]
    ])
    if (run.load(reload_session / "process.json").get("exit") != 0
            or not run.result_ok(reload_session)):
        raise AssertionError({"reload_session": str(reload_session)})
    payload = run.load(session / "obs-pet-tasks.json")
    reloaded = run.load(reload_session / "obs-pet-task-reload.json")
    expected = {100006: (7005, 3), 100007: (7002, 3), 100008: (7004, 3),
                100009: (7003, 3), 20027: (7005, 1), 20028: (7003, 1)}
    saved = {int(row["id"]): row for row in payload["saved"]}
    live = {int(row["id"]): row for row in payload["live"]}
    if set(saved) != set(expected) or set(live) != set(expected):
        raise AssertionError({"saved": saved, "live": live, "trace": payload.get("trace")})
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
    early = {int(row["id"]): row for row in payload["earlyClaims"]}
    expected_early = {task_id for task_id, (_, wins) in expected.items() if wins > 1}
    if set(early) != expected_early:
        raise AssertionError({"earlyClaims": early, "expected": expected_early})
    for task_id, row in early.items():
        if (row["state"] != 0 or row["dungeonCnt"] != 1
                or int(row["response"].get("code", 0)) != 400):
            raise AssertionError({"one-clear-must-not-be-claimable": row})
    duplicates = {int(row["id"]): row["response"] for row in payload["duplicateClaims"]}
    if set(duplicates) != set(expected) or any(int(x.get("code", 0)) != 400 for x in duplicates.values()):
        raise AssertionError({"duplicateClaims": duplicates})
    reloaded_old = {int(x["taskId"]): int(x.get("num", 0)) for x in reloaded["oldTasks"]}
    reloaded_active = {int(x["taskId"]) for x in reloaded["curTasks"]}
    if not set(expected).issubset(reloaded_old) or set(expected) & reloaded_active:
        raise AssertionError({"reloadedOld": reloaded_old, "reloadedActive": reloaded_active})
    before_items = {int(x["id"]): int(x["count"]) for x in baseline_data["itemsBag"]["items"]}
    reward_item_ids = {int(item["id"]) for response in claims.values() for item in response.get("items", [])}
    received = {item_id: reloaded["items"].get(str(item_id), 0) - before_items.get(item_id, 0)
                for item_id in reward_item_ids}
    if not reward_item_ids or any(amount <= 0 for amount in received.values()):
        raise AssertionError({"rewardItems": reward_item_ids, "persistedDelta": received})
    if int(reloaded["spirit"]) <= int(baseline_data["spirit"]):
        raise AssertionError({"rewardSpirit": reloaded["spirit"], "before": baseline_data["spirit"]})
    result.update(build=game, sha256=digest, session=session.name,
                  progress={str(k): saved[k] for k in sorted(saved)}, claims=claims,
                  early_claims=early, duplicate_claims=duplicates,
                  reload_session=reload_session.name, reloaded_old=reloaded_old,
                  persisted_reward_deltas=received, persisted_spirit=reloaded["spirit"])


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
