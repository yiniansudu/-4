"""须弥山专项。匿名档、私有桌面、串行，一次自然采集在其他会话期间计时。"""
import copy
import datetime
import re
import sys
import time
import traceback
import uuid
import xml.etree.ElementTree as ET
from pathlib import Path

import background_desktop as desk
import round_five
import run


def seed(f):
    round_five.seed(f)
    d = f[0]["data"]
    d["p1"]["level"] = 100
    d["pointTicket"] = 10000
    d["p1"]["fightSkills"] = [
        x for x in d["p1"]["fightSkills"] if x["type"] != "passive"
    ] + [dict(type="passive", level=0, skillId=10001)]
    passed = {x["id"] for x in d["copyHistory"]}
    for i in (3, 17, 46, 1028, 1038, *range(2001, 2036), *range(7001, 7006)):
        if i not in passed and i not in (2009, 2011, 2016, 2017, 2018, 2019, 2028, 2029):
            d["copyHistory"].append(dict(id=i, num=1, level=1))


def save(name):
    return run.load(run.APP / "test-data" / (name + ".json"))[0]["data"]


def count(d, item):
    return sum(i["count"] for i in d["itemsBag"]["items"] if i["id"] == item)


def levels(skills):
    return sorted((s["skillId"], s["level"]) for s in skills if 10001 <= s["skillId"] <= 10005)


def shot(t):
    return [t, "shot"]


def inside(t, key, parent):
    return [t, "inside", key, parent]


def sure(t):
    return inside(t, "sure", "org.moon::WarnBar")


def check(report):
    game, digest = run.copy_build(run.prepare(), "explore")
    report.update(game=game, sha256=digest, sessions={})
    c = run.click

    def play(label, steps, name=None):
        name = name or run.profile(seed)
        d = run.native(game, name, run.BASE + steps + [[steps[-1][0] + 800, "exit"]])
        report["sessions"][label] = d.name
        assert run.load(d / "process.json")["exit"] == 0 and run.result_ok(d), d
        events = (d / "events.log").read_text("utf8")
        assert not re.search(r"not found |test target unavailable|REAL_BUNDLE_FAIL|ERROR ", events), d
        return d

    town = [c(12600, "btn_sj"), c(15800, "st2"), shot(22000)]

    def menu(button):
        return town + [[22700, "town-menu"], c(23600, button), shot(25700)]

    gather = menu("btn_cj")
    start = gather + [inside(26200, "btn_cj", "modules.collect::CollectModule"), sure(27100), shot(28300)]
    ids = [int(x.findtext("id")) for x in ET.parse(run.APP / "config" / "Prop.xml").getroot()
           if int(x.findtext("id")) != 102000014]
    def crowded(f, n=30):
        seed(f)
        f[0]["data"]["itemsBag"].update(itemCount=25, items=[dict(id=i, count=1) for i in ids[:n]])

    natural = run.profile(crowded)
    play("start", start, natural)
    initial = save(natural)
    slot = initial["collectInfo"]["slots"][0]
    assert initial["collectPower"] == 590 and slot["num"] == 1 and count(initial, 102000014) == 0
    report["job"] = slot

    d = play("tabs", [c(12500, "btn_rw"), shot(14500), c(14900, "btn_1"), shot(15500),
        c(16000, "btn_2"), shot(16600), c(17100, "btn_0"), shot(18100),
        c(18500, "btn_zhixian"), shot(19100), c(19600, "btn_1"), shot(20200),
        c(20600, "btn_2"), shot(21500), c(21900, "btn_rc"), shot(22600),
        c(23100, "btn_1"), shot(23700), c(24000, "btn_0"), shot(25000)])
    for t, value in [(15500, "当前暂无宠物任务"), (19100, "究天古剑"), (20200, "战胜静幻"),
                     (21500, "击败熊山君"), (22600, "战四头虫"), (23700, "战森林水底"),
                     (25000, "当前暂无角色任务")]:
        assert value in (d / f"{t}.txt").read_text("utf8"), (t, value)

    skill = [[12700, "notify", "CMD_CREATE_SKILL"], c(14900, "btn_bdjn"), shot(15600)]
    p = run.profile(seed)
    spirit = save(p)["spirit"]
    d = play("learn", skill + [inside(16500 + 1300*i, "btn_xx", "pskill"+str(i+1))
                               for i in range(5)] + [shot(23200), [23600, "town-skills", "learn"]], p)
    assert (d / "15600.txt").read_text("utf8").count("text=未学习") == 5
    for label, step in [("learn", 0), ("restore", 0), ("upgrade", 1), ("reload", 1)]:
        if label == "restore":
            d = play("upgrade", skill + [[15900, "town-skills", "restore"],
                inside(16400, "btn_sj", "pskill1"), shot(18100), [18400, "town-skills", "upgrade"]], p)
        if label == "reload":
            d = play("reload", skill + [[15900, "town-skills", "reload"]], p)
        obs = run.get_obs(d, label)
        expected = [(k, 1 + int(k == 10001) * step) for k in range(10001, 10006)]
        assert levels(obs["model"]) == levels(obs["saved"]) == expected, obs
        assert obs["spirit"] == spirit - 1000 - step*400, obs
        assert obs["hp"] > 0
        report[label] = [expected, obs["spirit"], obs["hp"]]
        if step:
            assert obs["hp"] == report["restore"][2] + 150, obs
        if label in ("restore", "reload"):
            text = (d / "15600.txt").read_text("utf8")
            assert "未学习" not in text and "生命上限增加" in text and str(obs["spirit"]) in text

    mediator = run.PROJECT / "analysis/AS3Project/src/modules/activity/view/ActivityPetEquipMediator.as"
    src = mediator.read_text("utf8")
    assert "new Array(2036,2037,2038,2043)" in src
    assert "_loc2_[Math.floor(_loc2_.length * Math.random())]" in src
    d = play("random", [[12000, "town-rolls"], [12800, "notify", "CMD_CREATE_PET_EQUIP"],
                        shot(14700), c(15600, "btn_random"), round_five.probe(22800, "battle"), shot(23200)])
    draws = run.get_obs(d, "rolls")
    battle = run.get_obs(d, "battle")
    assert set(draws) == {"2036", "2037", "2038", "2043"} and sum(draws.values()) == 100000
    assert all(abs(n-25000) < 1100 for n in draws.values()), draws
    assert not battle["town"] and str(battle["level"]) in draws
    report.update(simulated=draws, randomEntry=battle["level"])

    for label, button, power, tickets, material in [
            ("quick", "btn_ljwc", 590, 9995, 6), ("cancel", "btn_tzcj", 600, 10000, 0)]:
        p = run.profile(seed)
        play(label, start + [c(28700, button), shot(29500), sure(30100), shot(32300)], p)
        state = save(p)
        actual = [state["collectPower"], state["pointTicket"], count(state, 102000014)]
        assert actual == [power, tickets, material] and not any(state["collectInfo"]["slots"]), actual
        report[label] = actual

    day = datetime.date.today().weekday()
    quiz = menu("btn_scdmx") + [run.nth(26200, "modules.question.view::QuesStartView", "btn", day),
                               shot(28100), run.nth(28900, "modules.question.view::QuesTitleView", "check_box"),
                               shot(32100)]
    p = run.profile(seed)
    play("question", quiz + [c(32600, "btn_go"), shot(35400)], p)
    state = save(p)
    info = state["offlineSurvival"]["info"]
    assert info["curQ"] == 1 and info["curPoint"] > 0 and info["currDay"] == day + 1
    assert len(set(info["question"])) == 10 and state["pointTicket"] == 10000
    # Question 2003, choice 2, requires power >= 4 AND smart >= 3.
    # Keep the other nine questions and the fixture for the last-answer test separate.
    for label, power, smart, passed in (("both", 4, 3, True), ("lowPower", 3, 3, False),
                                        ("lowSmart", 4, 2, False)):
        def paired(f):
            seed(f)
            pending_quiz = copy.deepcopy(state["offlineSurvival"])
            pending_quiz["role"].update(health=4, power=power, smart=smart)
            draw = pending_quiz["info"]["question"]
            if 2003 in draw:
                pos = draw.index(2003)
                draw[1], draw[pos] = draw[pos], draw[1]
            else:
                draw[1] = 2003
            f[0]["data"]["offlineSurvival"] = pending_quiz

        p = run.profile(paired)
        d = play(label, quiz[:-2] + [run.nth(28900, "modules.question.view::QuesTitleView", "check_box", 1),
                                    shot(32100), c(32600, "btn_go"), shot(35400)], p)
        actual = save(p)["offlineSurvival"]
        assert actual["info"]["curQ"] == 2 and actual["info"]["question"][1] == 2003
        assert actual["info"]["curPoint"] == info["curPoint"] + (6 if passed else 3)
        assert actual["role"]["power"] == power + (2 if passed else 0)
        assert actual["role"]["health"] == (3 if passed else 4)
        assert ("皇上将宫中秘宝赏赐给你" if passed else "大盗神出鬼没") in (d / "32100.txt").read_text("utf8")
        report[label] = [power, smart, actual["info"]["curPoint"] - info["curPoint"]]

    # Exercise the final answer and threshold through the UI with a separate fixture.
    def pending(f):
        seed(f)
        state["offlineSurvival"]["role"]["health"] = 4
        info.update(curQ=9, curPoint=49, aresult=1)
        f[0]["data"]["offlineSurvival"] = state["offlineSurvival"]

    p = run.profile(pending)
    d = play("claim", quiz + [c(32600, "btn_over"), shot(35400), c(36400, "btn_reward"), shot(38200),
        run.nth(39000, "modules.question.view::QuesRewardView", "btn_0"), shot(40600),
        [41200, "town-action", "duplicate", "claim", {"curIndex": "0", "id": 1}], shot(42000)], p)
    end = save(p)
    info = end["offlineSurvival"]["info"]
    assert info["curQ"] == 10 and info["aresult"] == 2 and info["pointList"][day + 1] >= 50
    assert info["rewardList"] == {"1": 0} and count(end, 198000001) == 5, info
    assert run.get_obs(d, "duplicate")["code"] == 500
    report["survival"] = info

    p = run.profile(seed)
    play("accept", town + [[23000, "town-npc", 2021, 0], shot(25800),
         run.nth(26300, "modules.task.view::TaskWantedView", "btn_bg"), shot(27700)], p)
    state = save(p)
    board = state["offlineWanted"]
    assert board["wantedDayNum"] == 1 and not board["completeList"]
    pending_tasks = [x for x in state["curTasks"] if x["taskId"] in board["taskIdList"]]
    assert len(pending_tasks) == 1 and pending_tasks[0]["taskState"] == 0
    task_id = pending_tasks[0]["taskId"]
    row = ET.parse(run.PROJECT / "造梦西游4/config/TaskType.xml").find(f"RECORD[id='{task_id}']")
    level = int(row.findtext("targetId"))
    def hand(t, label):
        return [t, "town-action", label, "handover", {"taskId": task_id}]
    d = play("hand", [hand(12000, "early"), [13000, "town-clear", level],
                      hand(14000, "hand"), shot(15600)], p)
    assert run.get_obs(d, "early")["code"] == 500 and run.get_obs(d, "hand")["code"] == 200
    d = play("repeat", [hand(12500, "repeat"), shot(14100)], p)
    assert run.get_obs(d, "repeat")["code"] == 500
    assert save(p)["offlineWanted"]["completeList"] == [task_id]
    report["bounty"] = [task_id, level, run.get_obs(d, "repeat")["code"]]

    def full(f):
        crowded(f, 500)
        f[0]["data"].update(collectPower=590, collectInfo={"slots": [dict(slot, endTime=1), None, None]})

    p = run.profile(full)
    d = play("full", gather + [[26500, "town-action", "full", "finish",
             {"type": 2, "index": "0", "isSubGem": 0}], shot(28300)], p)
    assert run.get_obs(d, "full")["code"] == 500 and "背包" in run.get_obs(d, "full")["error"]
    assert save(p)["collectInfo"]["slots"][0] and count(save(p), 102000014) == 0
    remaining = slot["endTime"]/1000 - time.time()
    assert remaining < 182, remaining
    time.sleep(max(0, remaining))
    # Leaving Xumi saved area 0. On reload we are already on the world map.
    d = play("harvest", gather[1:] + [inside(26400, "btn_lq", "modules.collect::CollectModule"),
             shot(28400), [29000, "town-action", "second", "finish",
             {"type": 2, "index": "0", "isSubGem": 0}], shot(30300)], natural)
    state = save(natural)
    assert not any(state["collectInfo"]["slots"]) and run.get_obs(d, "second")["code"] == 500
    assert count(state, 102000014) == 6 and state["collectPower"] == 590 and state["pointTicket"] == 10000
    report["harvest"] = 6

    outer = [[22800, "r3-town", "open", "townTab2"], [23700, "r3-town", "click", "treeDay"], shot(26900)]
    p = run.profile(seed)
    for i in range(3):
        steps = (town if i == 0 else town[1:]) + outer
        if i < 2:
            steps += [c(27700, "btn_play"), shot(30100),
                      [31000, "town-action", "seed", "seedEnd", {"index": 6}],
                      [32100, "town-action", "double", "seedEnd", {"index": 6}], shot(33100)]
        else:
            steps += [c(27700, "btn_replay"), shot(29700)]
        d = play("seed" + str(i), steps, p)
        assert f"今日可挑战次数：{2-i}" in (d / "26900.txt").read_text("utf8")
        if i < 2:
            assert "灵种等级" in (d / "30100.txt").read_text("utf8")
            assert run.get_obs(d, "seed")["score"] == 60 and run.get_obs(d, "double")["code"] == 500
        else:
            assert "100点券" in (d / "29700.txt").read_text("utf8")
        data = save(p)
        assert data["pointTicket"] == 10000 and data["composeSeed"]["points"] == 80 + 60 * min(i+1, 2)
        assert data["composeSeed"]["plays"] == min(i+1, 2)
        report["seed" + str(i)] = data["composeSeed"]


def main():
    if not __debug__:
        raise RuntimeError("不能禁用断言")
    if len(sys.argv) == 2:
        name = sys.argv[1]
        if not name.startswith(desk.PREFIX) or desk.thread_desktop() != name:
            raise RuntimeError("必须运行在本次私有桌面")
        result = dict(desktop=name)
        try:
            check(result)
        except Exception:
            result["error"] = traceback.format_exc()
            return 1
        finally:
            run.dump(run.SANDBOX / "reports" / (name+"-r10.json"), result)
        return 0
    name = desk.PREFIX + uuid.uuid4().hex
    path = run.SANDBOX / "reports" / (name+"-r10.json")
    with run.run_lock():
        run.scratch_inventory()
        path.parent.mkdir(parents=True, exist_ok=True)
        before = run.protected_paths()
        try:
            code = desk.run_on_private_desktop(name, [sys.executable, "-B", "-X", "utf8",
                str(Path(__file__).resolve()), name], run.HERE, deadline=900)
            result = run.load(path) if path.exists() else {"error": "无子进程报告"}
            changed = run.check_protection(result, before)
            result["exit"] = code or int(bool(changed) or "error" in result)
            run.dump(path, result)
            print(path, result)
            return result["exit"]
        finally:
            run.cleanup_sandbox()


if __name__ == "__main__":
    sys.exit(main())
