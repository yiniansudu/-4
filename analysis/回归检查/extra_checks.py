"""窄场景回归。只向临时 AIR 会话输入样例，检查正式游戏返回的状态。"""
from run import (BASE, BAG, click, count, get_obs, get_state, load, native,
                 nth, profile, result_ok, state)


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
    for case, test in (("ALPACA", alpaca), ("ITEM-BATCH-SPECIAL", special_box), ("BAG-VIP", low_vip)):
        if r.should(case):
            test(r)
