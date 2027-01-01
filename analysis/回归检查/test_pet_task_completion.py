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


def check_kill_progress(result):
    """Exercise separate kill reports without simulating a victory or claim."""
    game, digest = run.copy_build(run.prepare(), "explore")
    result.update(build=game, sha256=digest, sessions=[])

    def seed(fixture):
        data = fixture[0]["data"]
        data["p1"]["level"] = 75
        data["oldTasks"] = [dict(taskId=i, num=1) for i in range(1,31)]
        data["curTasks"] = [dict(taskId=31, taskState=0, taskData=dict(
            dungeonCnt=0, mobKilled=0, collectedNum=0, killedList=initial,
            killListString="战胜暑寒大王"))]

    for label, initial, batches in (
        ("partial", ["1",0,0,0,0], [([], [1,0]), ([3371,3371], [1,0]), ([3372], [1,1])]),
        ("fresh", [0]*5, [([3372], [0,1]), ([3372], [0,1]), ([3371], [1,1])]),
    ):
        steps = [[11500+i*500,"main-flow",label+str(i),"hanshan","kills",ids]
                 for i,(ids,_) in enumerate(batches)]
        path = run.native(game, run.profile(seed), run.BASE + steps + [[13700,"exit"]])
        result["sessions"].append(path.name)
        run.result_ok(path)
        assert run.load(path / "process.json")["exit"] == 0
        result[label] = []
        for i,(_,expected) in enumerate(batches):
            obs = run.get_obs(path, label+str(i))
            task, = [t for t in obs["active"] if t["taskId"] == 31]
            live, = [t for t in obs["live"] if t[0] == 31]
            got = task["taskData"]["killedList"][:2]
            assert got == expected == live[2][:2]
            assert live[1] == task["taskState"] == int(expected == [1,1])
            if task["taskState"] == 0:
                assert obs["early"] == 400
            result[label].append([got,task["taskState"]])


def check_hanshan(result):
    game, digest = run.copy_build(run.prepare(), "explore")
    result.update(build=game, sha256=digest, sessions=[])

    def seed(fixture):
        data = fixture[0]["data"]
        data["p1"]["level"] = 75
        data["areaId"] = 1
        data["copyHistory"].extend(dict(id=i, num=1, level=1) for i in range(3,32))
        data["oldTasks"] = [dict(taskId=i, num=1) for i in range(1,31)]
        data["curTasks"] = [dict(taskId=i, taskState=0, taskData=dict(
            dungeonCnt=0, mobKilled=0, collectedNum=0, killedList=([0]*5 if i != 31 else ["1",0,0,0,0]),
            killListString="战胜暑寒大王" if i == 31 else "战胜四象祖巫")) for i in (100003,31)]

    profile = run.profile(seed)

    def visit(steps):
        path = run.native(game, profile, run.BASE + steps)
        result["sessions"].append(path.name)
        run.result_ok(path)
        assert run.load(path / "process.json")["exit"] == 0
        return path

    path = visit([[11500,"click","btn_rw"],[12900,"main-flow","before","hanshan"],
                  [13400,"click","btn_gobattle"],[15000,"hanshan-run"],
                  [23000,"shot"],[116000,"shot"],[129000,"click","btn_fhdt"],
                  [133500,"click","btn_rw"],[135000,"main-flow","ready","hanshan"],
                  [135500,"shot"],[136000,"click","btn_getreward"],
                  [138000,"main-flow","reward","hanshan","retry"],[138500,"shot"],[139500,"exit"]])
    log = run.log(path)
    before, ready, reward = [run.get_obs(path, key) for key in ("before","ready","reward")]
    assert before["go"] and not before["claim"] and before["main"] == [31]
    assert "click btn_gobattle " in log and "assets/map/hanshanpoV2.dat" in log
    assert "HILLS mob=3371 screen=5" in log and "HILLS mob=3372 screen=5" in log
    assert "HILLS exit " in log and 'scene.copyHandler.finishDungeon {"dungeonId":31}' in log
    assert re.search(r"_finishCopy\.killMonsters=[^\n]*,3371,3372",log)
    assert ready["clears"] == before["clears"] + 1 and "click btn_fhdt " in log
    assert ready["main"] == [31] and ready["claim"] and not ready["go"]
    task, = [row for row in ready["active"] if row["taskId"] == 31]
    assert task["taskState"] == 1 and task["taskData"]["killedList"][:2] == [1,1]
    assert [x[1] for x in ready["live"] if x[0] == 31] == [1]
    assert "click btn_getreward " in log and reward["duplicate"] == reward["repeat"] == 400
    assert log.count('联网接口获取: scene.taskHandler.startTask {"taskId":32}') == 1
    items = ("106100002","145300001")
    def delta(obs):
        return [obs[k] - ready[k] for k in ("spirit","exp")] + [
            obs["items"].get(i,0) - ready["items"].get(i,0) for i in items]

    def verify(obs):
        assert obs["main"] == [32] and len(obs["rows"]) == 1 and "万化天气" in obs["rows"][0]
        assert [row["num"] for row in obs["history"] if row["taskId"] == 31] == [1]
        assert sorted(row["taskId"] for row in obs["active"]) == [32,100003]
        assert delta(obs) == [111000,510000,1,1], delta(obs)

    verify(reward)
    reload_path = visit([[11500,"click","btn_rw"],[13200,"main-flow","reload","hanshan"],[14100,"exit"]])
    reloaded = run.get_obs(reload_path, "reload")
    verify(reloaded)
    result.update(progress=task, cleared=ready["clears"], next=reloaded["main"],
                  rewardDelta=delta(reward), persisted=delta(reloaded),
                  duplicate=reward["duplicate"], repeat=reward["repeat"])


def check_flow(result):
    game, digest = run.copy_build(run.prepare(), "explore")
    result.update(build=game, sha256=digest, sessions=[])

    def seed(fixture):
        data = fixture[0]["data"]
        data["p1"]["level"] = 75
        data["oldTasks"] = [dict(taskId=i, num=1) for i in range(1, 30)]
        data["curTasks"] = [task(100003), task(30)]

    def task(task_id, kills=(0, 0)):
        return dict(taskId=task_id, taskState=0, taskData=dict(
            dungeonCnt=0, mobKilled=0, collectedNum=0, killedList=[*kills, 0, 0, 0]))

    def play(profile, steps):
        path = run.native(game, profile, run.BASE + steps)
        result["sessions"].append(path.name)
        if not run.result_ok(path) or run.load(path / "process.json").get("exit") != 0:
            raise AssertionError(str(path))
        return path

    def verify(path, label, progress):
        state = run.get_obs(path, label)
        stored = [t for t in state["active"] if t["taskId"] == 31]
        live = [t for t in state["live"] if t[0] == 31]
        result[label] = dict(ids=state["main"], rows=state["rows"], stored=len(stored),
                             live=len(live), spirit=state["spirit"])
        assert state["main"] == [31] and len(live) == len(stored) == 1, result[label]
        assert len(state["rows"]) == 1 and "寒山犀牛" in state["rows"][0], state["rows"]
        assert stored[0]["taskData"]["killedList"][:2] == live[0][2][:2] == progress
        assert sum(t["taskId"] == 100003 for t in state["active"]) == 1
        assert [t["num"] for t in state["history"] if t["taskId"] == 30] == [1]
        return state

    profile = run.profile(seed)
    path = play(profile, [[11600,"main-flow","finish30"], [12000,"click","btn_rw"],
                          [13700,"main-flow","ready30"], [14100,"click","btn_getreward"],
                          [16000,"main-flow","next31"], [16500,"shot"], [17500,"exit"]])
    before = run.get_obs(path, "ready30")
    assert before["claim"] and before["main"] == [30], before["rows"]
    events = run.log(path)
    result["requests"] = [line[:100] for line in events.splitlines()
                          if "联网接口获取: scene.taskHandler." in line]
    assert "click btn_getreward" in events
    after = verify(path, "next31", [0,0])
    assert after["spirit"] > before["spirit"]
    assert len([x for x in result["requests"] if "startTask" in x and '"taskId":31' in x]) == 1

    def reopen(profile, name, progress):
        return verify(play(profile, [[12000,"click","btn_rw"], [13800,"main-flow",name],
                                     [14600,"exit"]]), name, progress)

    assert reopen(profile, "reload31", [0,0])["spirit"] == after["spirit"]
    for name, kills in (("equal31", (0,0)), ("partial31", (0,1))):
        def old(fixture):
            seed(fixture)
            data = fixture[0]["data"]
            data["oldTasks"].append(dict(taskId=30, num=1))
            data["curTasks"] = [task(100003), task(31), task(31, kills)]
        reopen(run.profile(old), name, list(kills))


def check_main(result):
    game, digest = run.copy_build(run.prepare(), "explore")
    def seed(fixture):
        d = fixture[0]["data"]
        d["p1"]["level"] = 75
        d["oldTasks"] = [dict(taskId=i, num=1) for i in range(1, 30)]
        d["curTasks"] = [dict(taskId=30, taskState=n, taskData=dict(
            dungeonCnt=n, mobKilled=0, collectedNum=0, killedList=[0]*5)) for n in (0, 1)]
    profile = run.profile(seed)
    sessions = []
    for action in ("duplicate-main", "pet-task-reload"):
        path = run.native(game, profile, run.BASE + [[12000, action], [15000, "exit"]])
        sessions.append(path.name)
        if run.load(path / "process.json").get("exit") != 0 or not run.result_ok(path):
            raise AssertionError(str(path))
        if action == "duplicate-main":
            row = run.load(path / "obs-duplicate-main.json")
            assert row == dict(ids=[30], active=[30], state=1, claim=200, duplicate=400, restart=400), row
    reload = run.load(path / "obs-pet-task-reload.json")
    assert [t["num"] for t in reload["oldTasks"] if t["taskId"] == 30] == [1]
    assert all(t["taskId"] != 30 for t in reload["curTasks"])
    result.update(build=game, sha256=digest, sessions=sessions, main=row)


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
                name, [sys.executable, "-B", "-X", "utf8", str(Path(__file__).resolve()), name, *sys.argv[1:]],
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


if len(sys.argv) >= 2 and sys.argv[1].startswith(desk.PREFIX):
    name = sys.argv[1]
    result = {"desktop": name}
    try:
        if "--kill-progress" in sys.argv:
            check_kill_progress(result)
        elif "--hanshan" in sys.argv:
            check_hanshan(result)
        elif "--main-flow" in sys.argv:
            check_flow(result)
        else:
            (check_main if "--main-task" in sys.argv else check)(result)
    except Exception:
        result["error"] = traceback.format_exc()
        return_code = 1
    else:
        return_code = 0
    run.dump(run.SANDBOX / "reports" / (name + "-pet-tasks.json"), result)
    raise SystemExit(return_code)


if __name__ == "__main__":
    raise SystemExit(main())
