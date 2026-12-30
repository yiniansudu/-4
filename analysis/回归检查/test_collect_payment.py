"""须弥山采集。私有桌面使用真实按钮和离线请求，重启后复核匿名档。"""
import os
import re
import shutil
import sys
import time
import traceback
import uuid
import xml.etree.ElementTree as ET
from pathlib import Path

import background_desktop as desk
import round_ten as town
import run


def check(report):
    launcher = run.prepare()
    if os.environ.get("COLLECT_CANDIDATE"):
        candidate = Path(os.environ["COLLECT_CANDIDATE"]).resolve()
        game, digest = candidate.name, run.sha(candidate)
        assert candidate.is_relative_to(run.PROJECT/"analysis/AS3Project/builds")
        assert game == "game-" + digest[:16] + ".swf"
        shutil.copy2(candidate, run.APP / game)
    else:
        game, digest = run.copy_build(launcher, "explore")
    report.update(game=game, sha256=digest, sessions={})
    price = int(ET.parse(run.APP / "config/Common.xml").findtext(".//collectPointTicket"))
    rows = {int(x.findtext("id")): x for x in ET.parse(run.APP / "config/Collect.xml").getroot()}
    props = [int(rows[i].findtext("propId")) for i in (1, 2, 3)]
    assert price == 5 and props == [102000001, 103000001, 104000001]
    assert all([int(rows[i].findtext(key)) for key in ("collectTime", "collectPower", "collectNum")]
               == [180, 10, 3] for i in (1, 2, 3))

    def profile(power, gem, slots=None, legacy=None):
        def seed(f):
            town.seed(f)
            data = f[0]["data"]
            data["copyHistory"] = [r for r in data["copyHistory"]
                                   if r["id"] == 17 or r["id"] not in {int(x.findtext("prevId")) for x in rows.values()}]
            data.update(collectPower=power, collectInfo={"slots": slots or [None]*3})
            data.pop("pointTicket", None)
            if legacy is not None:
                data["pointTicket"] = legacy
            f[9]["gem"] = gem
        return run.profile(seed)

    def snapshot(name):
        f = run.load(run.APP / "test-data" / (name + ".json"))
        d = f[0]["data"]
        return dict(gem=f[9]["gem"], power=d["collectPower"], slots=d["collectInfo"]["slots"],
                    items=[town.count(d, k) for k in props])

    def play(label, name, steps):
        d = run.native(game, name, run.BASE + steps + [[steps[-1][0]+1000, "exit"]])
        report["sessions"][label] = d.name
        events = (d / "events.log").read_text("utf8")
        assert run.load(d / "process.json")["exit"] == 0 and run.result_ok(d), d
        assert not re.search(r"not found |test target unavailable|REAL_BUNDLE_FAIL|ERROR ", events), d
        report[label] = snapshot(name)
        return d

    menu = [run.click(12600, "btn_sj"), run.click(15800, "st2"), [22700, "town-menu"],
            run.click(23600, "btn_cj"), town.shot(25700)]

    def request(t, label, route, **args):
        return [t, "town-action", label, route, args]

    def job(i, n=60):
        return dict(id=i, num=n, endTime=int(time.time()*1000)+180000*n)

    if game == "game-087bf495f644ff62.swf":
        p = profile(0, 900, [job(i) for i in (1, 2, 3)])
        d = play("baseline", p, menu + [[26000, "wallet", "before"], [26500, "collect-click", 1, 60],
            town.shot(26800), request(28500, "accelerate", "finish", index=0, isSubGem=1), town.shot(29500)])
        report["oldResponse"] = run.get_obs(d, "accelerate")
        assert report["oldResponse"]["error"] == "点券不足" and report["baseline"]["gem"] == 900
        assert "当前体力不足" in (d / "26800.txt").read_text("utf8")
        return

    def begin(count):
        steps = menu.copy()
        for i in (1, 2, 3):
            t = 26500 + (i-1)*3000
            steps += [[t, "collect-click", i, count], town.shot(t+450), town.sure(t+1100),
                      [t+2000, "wallet", str(i)]]
        return steps + [town.shot(35500)]

    def validate(label, d, n, paid):
        state = report[label]
        events = (d / "events.log").read_text("utf8")
        for i, slot in enumerate(state["slots"], 1):
            text = (d / f"{26950+(i-1)*3000}.txt").read_text("utf8")
            assert (f"使用{price*n}点券" if paid else f"消耗{n*10}体力") in text, (d, i)
            assert rows[i].findtext("name") in text
            assert slot["id"] == i and slot["num"] == n
            assert slot.get("ticketPrice", 0) == (price if paid else 0)
            expected_gem = 900 - price*n*i if paid else 900
            assert f"wallet {i} {expected_gem}" in events, d
        assert state["power"] == (0 if paid else 600-3*n*10)
        assert state["gem"] == (0 if paid else 900) and state["items"] == [0]*3

    p = profile(0, 900)
    d = play("timed", p, begin(60))
    validate("timed", d, 60, True)
    slots = report["timed"]["slots"]
    for row in slots:
        assert 10700 < row["endTime"]/1000 - time.time() <= 10800, row
    d = play("reload", p, menu[1:] + [[26000, "wallet", "reload"],
        request(27000, "tooSoon", "finish", type=2, index=0),
        request(28000, "noSlot", "start", id=1, num=1, payWithTickets=True),
        request(29000, "alreadyPaid", "finish", index=0, isSubGem=1), town.shot(30000)])
    assert "wallet reload 0" in (d / "events.log").read_text("utf8")
    assert "尚未完成" in run.get_obs(d, "tooSoon")["error"]
    assert "占用" in run.get_obs(d, "noSlot")["error"]
    assert run.get_obs(d, "alreadyPaid")["code"] == 200
    assert report["reload"] == dict(gem=0, power=0,
        slots=[None]+report["timed"]["slots"][1:], items=[360, 0, 0])

    q = p
    d = play("refund", q, menu[1:] + [run.click(26500, "btn_tzcj"), town.shot(27200),
        town.sure(28000), [29000, "wallet", "refund"], town.shot(29500)])
    assert "点券退回" in (d / "27200.txt").read_text("utf8")
    assert "wallet refund 300" in (d / "events.log").read_text("utf8")
    assert report["refund"] == dict(gem=300, power=0, items=[360, 0, 0],
        slots=[None, None, report["timed"]["slots"][2]])

    q = profile(0, price)
    paid_steps = menu + [[26500, "collect-click", 1, 1], town.sure(27600),
        run.click(28500, "btn_ljwc"), town.shot(29200), town.sure(30000),
        [31000, "wallet", "paidQuick"], town.shot(32000)]
    d = play("paidQuick", q, paid_steps)
    assert "已用点券支付" in (d / "29200.txt").read_text("utf8")
    assert "wallet paidQuick 0" in (d / "events.log").read_text("utf8")
    assert report["paidQuick"] == dict(gem=0, power=0, items=[6, 0, 0], slots=[None]*3)
    d = play("paidReload", q, [[12500, "wallet", "paidReload"]])
    assert report["paidReload"] == report["paidQuick"]

    q = profile(600, 900)
    d = play("stamina", q, begin(1))
    validate("stamina", d, 1, False)
    d = play("quick", q, menu[1:] + [run.click(26500, "btn_ljwc"), town.shot(27200),
        town.sure(28000), [29000, "wallet", "quick"], town.shot(30000)])
    assert "wallet quick 895" in (d / "events.log").read_text("utf8")
    assert report["quick"] == dict(gem=895, power=570, items=[6, 0, 0],
                                   slots=[None]+report["stamina"]["slots"][1:])
    d = play("quickReload", q, [[12500, "wallet", "after"], request(13000, "cancel", "finish",
        index=1, isSubGem=0), request(14000, "repeat", "finish", index=0, isSubGem=1), town.shot(15000)])
    assert "wallet after 895" in (d / "events.log").read_text("utf8")
    assert run.get_obs(d, "repeat")["code"] == 500
    assert report["quickReload"] == dict(gem=895, power=580, items=[6, 0, 0],
                                         slots=[None, None, report["stamina"]["slots"][2]])

    # No additional funds despite a large stale role field.
    q = profile(0, 0, legacy=10000)
    d = play("empty", q, menu + [[26500, "collect-click", 1, 1], town.sure(27600), town.shot(28000),
        request(29500, "empty", "start", id=1, num=1, payWithTickets=True), town.shot(30200)])
    assert run.get_obs(d, "empty")["error"] == "点券不足"
    assert "点券不足" in (d / "28000.txt").read_text("utf8")
    assert report["empty"] == dict(gem=0, power=0, items=[0]*3, slots=[None]*3)

    natural = profile(0, price*3)
    d = play("natural", natural, begin(1))
    assert report["natural"]["gem"] == 0
    natural_slots = report["natural"]["slots"]
    for row in natural_slots:
        assert 145 < row["endTime"]/1000-time.time() <= 180, row
    time.sleep(max(0, natural_slots[-1]["endTime"]/1000-time.time()))
    d = play("harvest", natural, menu[1:] + [
        request(26500, "one", "finish", index=0, type=2),
        request(27500, "two", "finish", index=1, type=2),
        request(28500, "three", "finish", index=2, type=2),
        request(29500, "again", "finish", index=0, type=2), town.shot(30500)])
    assert run.get_obs(d, "again")["code"] == 500
    assert report["harvest"] == dict(gem=0, power=0, slots=[None]*3, items=[6]*3)
    d = play("persist", natural, [request(12500, "check", "start", q=1),
        request(13500, "zero", "start", id=3, num=1, payWithTickets=True), town.shot(14500)])
    assert run.get_obs(d, "zero")["error"] == "点券不足"
    assert report["persist"] == report["harvest"]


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
            run.dump(run.SANDBOX / "reports" / (name+"-collect.json"), result)
        return 0
    name = desk.PREFIX + uuid.uuid4().hex
    path = run.SANDBOX / "reports" / (name+"-collect.json")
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

