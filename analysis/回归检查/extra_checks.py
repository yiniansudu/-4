"""窄场景静默回归。只向私有桌面中的临时 AIR 会话输入样例，不控制用户桌面或系统输入。"""
import json
import re
import uuid
import xml.etree.ElementTree as ET

from run import (APP, BASE, BAG, GIFT_VIEW, WARN, click, count, get_obs, get_state, goods,
                 load, log, native, nth, probes, profile, result_ok, state)


def healthy(dest):
    code = load(dest / "process.json")["exit"]
    assert code == 0, f"{dest.name} 进程未正常退出 {code}"
    result_ok(dest)


def alpaca(r):
    view = "modules.activity.view::ActivityCopyView"
    steps = BASE + [click(11400, "btn_hd"), [13400, "activities"],
                    [13600, "alpaca-probe", "start"]]
    for i in range(2):
        t = 14000 + i * 3400
        steps += [[t, "card", 465, 250], [t+1800, "alpaca-probe", f"open{i}"],
                  nth(t+2100, view, "btn_close"), [t+3000, "alpaca-probe", f"back{i}"]]
    dest = native(r.game, profile(), steps + [[21200, "exit"]])

    def check():
        healthy(dest)
        ids = [v["id"] for v in load(dest / "activities.json")]
        assert ids == [18, 478], ids
        for label in ("start", "back0", "back1"):
            d = get_obs(dest, label)
            assert d["cards"] == 2 and not d["open"], (label, d)
        for label in ("open0", "open1"):
            d = get_obs(dest, label)
            assert d["open"] and d["id"] == 478 and d["copy"] == 1008, (label, d)
            assert d["enter"] and "今日可挑战次数" in d["text"], (label, d)
        return "两次打开羊驼活动 478，副本 1008、挑战次数和入口可见，两次返回双卡列表"
    r.add("ALPACA", check, dest)


def low_vip(r):
    tabs = ("btn_zb", "btn_dj", "btn_sz", "btn_hq")
    pages = [*range(1, 21), 20, 19]
    steps = BASE + [[10900, "low-vip", "setup"], click(11400, "btn_bb")]
    t = 13100
    for tab in tabs:
        steps.append([t, "bag-tab", tab])
        t += 650
        for i, page in enumerate(pages):
            if i:
                steps.append(nth(t, BAG, "btn_prev" if i == len(pages)-1 else "btn_next"))
            steps.append([t+150, "vip-page", f"{tab}-{i}"])
            t += 260
    dest = native(r.game, profile(), steps + [[t+500, "exit"]])

    def check():
        healthy(dest)
        setup = get_obs(dest, "setup")
        assert not setup["bagOpen"] and setup["vip"] == [0, 0, 0], setup
        for index, tab in enumerate(tabs):
            for i, page in enumerate(pages):
                d = get_obs(dest, f"{tab}-{i}")
                where = (tab, i, page, d)
                assert d["vip"] == [0, 0, 0] and d["tab"] == index, where
                assert d["page"] == page and str(page) in d["labels"], where
                if page == 20:
                    assert list(map(int, d["labels"])) == [16, 17, 18, 19, 20], where
        return "VIP 0 四类背包各 22 次观测，依次 1→20，继续前进保持 20，返回 19"
    r.add("BAG-VIP", check, dest)


def special_box(r):
    box = 196000002
    ids = [box, 105000012, 105000016, 105000020]
    panel = "modules.backPack.view::SelectPropBoxView"

    def seed(f):
        f[0]["data"]["itemsBag"]["items"] = [{"id": box, "count": 2}]

    name = profile(seed)
    steps = BASE + [
        click(11400, "btn_bb"), [12700, "bag-tab", "btn_dj"], state(13500, "before", ids),
        [14000, "special-open", "menu1", box], [15300, "special-panel", "first"],
        nth(15600, panel, "btn_cancel"), [16300, "special-panel", "cancelled"],
        state(16600, "cancel", ids), [17200, "special-open", "menu2", box],
        [18400, "special-panel", "second", ids[2]], [18900, "special-panel", "selected"],
        state(19100, "pending", ids), nth(19400, panel, "btn_sure"),
        [20900, "special-panel", "closed"], state(21500, "after", ids), [22100, "exit"]]
    dest = native(r.game, name, steps)
    again = native(r.game, name, BASE + [state(11400, "reload", ids), [12200, "exit"]])

    def check():
        healthy(dest)
        healthy(again)
        for label in ("menu1", "menu2"):
            d = get_obs(dest, label)
            assert d["single"] and not d["batch"], (label, d)
        for label, index in (("first", -1), ("second", -1), ("selected", 1)):
            d = get_obs(dest, label)
            assert d["open"] and d["controls"] and not d["batch"], (label, d)
            assert d["index"] == index and d["item"] == box, (label, d)
        for label in ("cancelled", "closed"):
            d = get_obs(dest, label)
            assert not d["open"] and not d["batch"], (label, d)
        for label in ("before", "cancel", "pending", "after", "reload"):
            snapshot = get_state(again if label == "reload" else dest, label)
            expected = [1, 0, 5, 0] if label in ("after", "reload") else [2, 0, 0, 0]
            for item, n in zip(ids, expected):
                actual = count(snapshot, item)
                assert actual == (n, n), (label, item, actual, n)
        return "自选残卷礼包走单用面板，取消和待确认时不扣，确认扣 1、只发中间奖励 5 份，重启一致"
    r.add("ITEM-BATCH-SPECIAL", check, dest, again)


def extra_behaviors(r):
    for case, test in (("ALPACA", alpaca), ("ITEM-BATCH-SPECIAL", special_box),
                       ("BAG-VIP", low_vip), ("REFINE-PAGE", refine_page),
                       ("WORLD-XUMI", world_xumi), ("NEW-NEZHA", new_nezha),
                       ("GIFT-NINE", gift_nine), ("REFINE-ICONS", refine_icons)):
        if r.should(case):
            test(r)


def world_xumi(result):
    name = profile(lambda seed: seed[0]["data"]["p1"].update(level=80))
    steps = BASE + [[12500 + index * 100, "map-frames", "s3"] for index in range(34)]
    steps += [click(17000, "btn_sj"), [19000, "map-frames", "st2"], click(19900, "st2"),
              [27200, "shot"], [27900, "exit"]]
    dest = native(result.game, name, steps)

    def check():
        healthy(dest)
        events = log(dest)
        samples = [(int(time), json.loads(rows)) for time, rows in
                   re.findall(r"\[(\d+)\] MAP_FRAMES (.+)", events)]
        assert len(samples) == 35 and samples[-1][1] and samples[-1][1][0][0] == "st2" and samples[-1][1][0][5]
        pulse = [(time, rows[1][1]) for time, rows in samples[:-1]
                 if len(rows) > 1 and rows[0][:2] == ["s3", 2] and rows[1][2] == 20]
        assert len(pulse) == 34, pulse
        frames = sum((after[1] - before[1]) % 20 for before, after in zip(pulse, pulse[1:]))
        rate = 1000 * frames / (pulse[-1][0] - pulse[0][0])
        assert 9 <= rate <= 11, rate
        assert '"mid":1004' in events and "::TownBattleMap " in (dest/"27200.txt").read_text("utf8")
        return {"高亮帧每秒": round(rate, 2), "须弥山": 1004}

    result.add("WORLD-XUMI", check, dest)


def new_nezha(result):
    steps = BASE + [click(9500, "btn_singleton"), click(11700, "btn7"), click(12500, "startBtn")]
    steps += [click(14100 + index * 180, "cartoon_4") for index in range(10)]
    dest = native(result.game, "new-" + uuid.uuid4().hex[:12], steps + [[27200, "shot"], [27900, "exit"]])

    def check():
        healthy(dest)
        events = log(dest)
        assert '"roleId1":20002' in events and '"mid":1039' in events
        assert "::New3BattleMap " in (dest/"27200.txt").read_text("utf8")
        return "哪吒新档已进入 1039，战斗地图存在"

    result.add("NEW-NEZHA", check, dest)


def gift_nine(result):
    ids = [199700017, 144700003, 196400001, 196300001]
    name = profile()
    steps = BASE + [click(11400, "btn_hd"), [14000, "card", 258, 250], [16100, "giftlist"],
                    nth(16500, GIFT_VIEW, "btn_next"), nth(17400, GIFT_VIEW, "btn_next"),
                    [18300, "probe", "third"], state(19000, "before", ids), nth(19600, GIFT_VIEW, "btn_gm", 2),
                    nth(20400, WARN, "sure"), state(21500, "bought", ids), nth(22000, GIFT_VIEW, "btn_close"),
                    click(22900, "btn_bb"), [24300, "bag-tab", "btn_dj"], [25300, "consume", ids[0]],
                    state(26700, "used", ids), [28000, "exit"]]
    dest = native(result.game, name, steps)
    again = native(result.game, name, BASE + [state(11900, "reload", ids), [12400, "exit"]])

    def check():
        healthy(dest)
        healthy(again)
        assert [item["id"] for item in goods(probes(dest)["third"])] == [10763, 11924, 12323]
        before = get_state(dest, "before")
        for label in ("bought", "used", "reload"):
            current = get_state(again if label == "reload" else dest, label)
            assert before["gem"] - current["gem"] == 17111, label
            amounts = [1, 0, 0, 0] if label == "bought" else [0, 1, 1, 1]
            for item, amount in zip(ids, amounts):
                assert count(current, item) == tuple(value + amount for value in count(before, item)), (item, label)
        return "扣 17111 点券；开箱得到逍遥狗和两个宝石袋，重启一致"

    result.add("GIFT-NINE", check, dest, again)


def refine_icons(result):
    recipes = ET.parse(APP / "config/Compose.xml").getroot()
    ids = {int(row.findtext("id")) for row in recipes}
    ids.update(int(item) for row in recipes for item in re.split("[;,]", row.findtext("itemId")))
    steps = BASE + [[11400, "notify", "CMD_CREATE_REFINE", 1], [18400, "notify", "OPEN_HANDBOOK"],
                    [19200, "inside", "btn_2", "modules.refine.view::HandbookView"],
                    [20100, "recipe-icons", "page"], [22500, "shot"], [22800, "recipe-icons", "start"]]
    steps += [[23200 + index * 1300, "recipe-icons", "load"] for index in range((len(ids) + 49) // 50)]
    end = steps[-1][0] + 15000
    dest = native(result.game, profile(), steps + [[end, "recipe-icons", "check"], [end + 700, "exit"]])

    def check():
        book, icons = get_obs(dest, "book"), get_obs(dest, "icons")
        assert book["recipes"] == len(recipes) and set(book["ids"]) == ids
        assert icons["checked"] == len(ids), icons
        assert not icons["failed"], sorted(icons["failed"])
        assert {144100025, 144200024} <= set(book["shown"]) and not book["blank"], (book["shown"], book["blank"])
        healthy(dest)
        return {"配方": len(recipes), "材料与产物去重": len(ids), "礼炮页": book["page"], "空图": icons["failed"]}

    result.add("REFINE-ICONS", check, dest)


def refine_page(r):
    steps = BASE + [[11000, "refine-pages-fixture", "setup"],
                    [11400, "notify", "CMD_CREATE_REFINE", 1],
                    [19500, "refine-page-probe", "compound"],
                    [20000, "inside", "btn_make", "modules.refine::RefineModule"],
                    [22500, "refine-page-probe", "make"], [23300, "exit"]]
    dest = native(r.game, profile(), steps)

    def check():
        healthy(dest)
        for label in ("compound", "make"):
            d = get_obs(dest, label)
            labels = [item["text"] for item in d["labels"]]
            assert d["moduleTab"] in (1, 2), (label, d)
            assert d["before"] == 1 and d["last"] == 20 and d["previous"] == 19, (label, d)
            assert labels == [str(n) for n in range(1, 6)], (label, labels)
            assert d["lastLabels"] == [str(n) for n in range(16, 21)], (label, d["lastLabels"])
            x, y, width, height = d["controlBounds"]
            assert x >= 0 and y >= 0 and x + width <= 940 and y + height <= 590, (label, d["controlBounds"])
            assert all(item["x"] >= 0 and item["x"] + item["width"] <= 940
                       for item in d["labels"]), (label, d["labels"])
        return "合成与打造的右侧背包分页仅显示 5 个页码，箭头可到第 20 页并退回第 19 页，控件位于 940×590 舞台内"

    r.add("REFINE-PAGE", check, dest)
