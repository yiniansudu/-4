"""窄场景静默回归。只向私有桌面中的临时 AIR 会话输入样例，不控制用户桌面或系统输入。"""
import json
import re
import uuid
import xml.etree.ElementTree as ET

from run import (LEGACY_GAME, APP, BASE, BAG, GIFT_VIEW, WARN, click, count, get_obs, get_state, goods,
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
            assert d["enter"], (label, d)
            if r.game == LEGACY_GAME:
                assert "今日可挑战次数" in d["text"], (label, d)
            else:
                assert d["text"].strip() == "挑战次数不限", (label, d)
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
                       ("GIFT-NINE", gift_nine), ("R3-WEAR", wear), ("R3-SOUND", sound), ("R3-PET", pet), ("R3-EGGS", reward_eggs), ("R3-SHOP", pet_shop), ("R3-TOWN", town), ("REFINE-ICONS", refine_icons)):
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
                    [18300, "probe", "third"], [18600, "shot"], state(19000, "before", ids), nth(19600, GIFT_VIEW, "btn_gm", 2),
                    nth(20400, WARN, "sure"), state(21500, "bought", ids), nth(22000, GIFT_VIEW, "btn_close"),
                    click(22900, "btn_bb"), [24300, "bag-tab", "btn_dj"], [25300, "consume", ids[0]],
                    state(26700, "used", ids), [28000, "exit"]]
    dest = native(result.game, name, steps)
    again = native(result.game, name, BASE + [state(11900, "reload", ids), [12400, "exit"]])

    def check():
        healthy(dest)
        healthy(again)
        kept = [item["id"] for item in load(dest / "gifts.json")["kept"]]
        assert len(kept) == 53 and kept.count(12323) == 1 and 12419 not in kept and 12946 not in kept, kept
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

def wear(r):
    sessions = []
    for index, char_id in [(1, 2001), (7, 20002)]:
        ids = [301000001 + index*10000, 302000001 + index*10000]

        def seed(f):
            record = f[0]["data"]
            items = [dict(id=i, entityId="fashion-"+str(i), time=-1, part=part, itemType="fashion", count=1)
                     for i, part in zip(ids, ("suit", "fashionWeapon"))]
            # Simulate a previous login where the weapon was sent to the ordinary bag.
            record["fashionsBag"]["items"] = items[:1]
            record["equipsBag"]["items"].append(items[1])
            record["p1"].update(level=80, charID=char_id, showFashion=2)

        name = profile(seed)
        dest = native(r.game,name,BASE+[click(11400,"btn_bb"),[13200,"bag-tab","btn_sz"],
            [14200,"shot"],[14700,"r3-wear","suit",ids[0]],[16200,"r3-wear","weapon",ids[1]],
            [17800,"r3-state","after"],[18300,"shot"],[18900,"exit"]])
        again = native(r.game,name,BASE+[click(11400,"btn_bb"),[13200,"bag-tab","btn_sz"],
            [14100,"r3-state","reload"],[14500,"shot"],[15200,"exit"]])
        sessions.extend([(dest,"after",ids,char_id), (again,"reload",ids,char_id)])

    def check():
        for d,k,ids,char_id in sessions:
            healthy(d)
            v=get_obs(d,k)
            assert v["charID"] == char_id and v["bagOpen"] is True and v["worn"]==v["saved"]==ids and v["show"]==[2,2], v
            assert not v["items"] and not set(v["worn"]).intersection(v["equips"])
        return "两职业错放幻兵归包、时装幻兵穿戴及外显重启一致，无重复物品"
    r.add("R3-WEAR",check,*(entry[0] for entry in sessions))


def sound(r):
    name=profile(lambda f:f[0]["data"]["p1"].update(level=80))
    dest=native(r.game,name,BASE+[[11200,"notify","CMD_CREATE_SYSTEMSET"],[12800,"notify","OPEN_SOUND_SET"],
        [13600,"r3-sound","background",0.23],[14000,"r3-sound","effect",0.37],
        [14400,"r3-sound","openClose",0],[14900,"r3-state","muted"],[15400,"r3-sound","openClose",1],
        [15900,"r3-sound","setNewOldSound",0],nth(16600,"modules.systemset.view::SoundSetView","btn_close"),
        nth(17300,"modules.systemset::SystemSetModule","btn_close"),click(18200,"btn_bb"),
        [20000,"r3-state","bag"],[20600,"shot"],nth(21100,BAG,"btn_close"),[21800,"r3-state","closed"],
        click(22500,"btn_sj"),click(24500,"st2"),[31200,"r3-state","scene"],[31800,"shot"],[32500,"exit"]])
    again=native(r.game,name,BASE+[[11500,"r3-state","reload"],[12000,"notify","CMD_CREATE_SYSTEMSET"],
        [13500,"notify","OPEN_SOUND_SET"],[14600,"shot"],[15200,"exit"]])
    def check():
        healthy(dest)
        healthy(again)
        assert get_obs(dest,"muted")["sound"]==[0.23,0.37,0,1,True]
        assert get_obs(dest,"muted")["volume"]==[0,0]
        assert get_obs(dest,"bag")["bagOpen"] is True
        assert get_obs(dest,"closed")["bagOpen"] is False and get_obs(dest,"bag")["settings"] is False
        assert '"mid":1004' in log(dest) and "::TownBattleMap " in (dest/"31800.txt").read_text("utf8")
        for d,k in [(dest,"bag"),(dest,"closed"),(dest,"scene"),(again,"reload")]:
            v=get_obs(d,k)
            assert v["sound"]==[0.23,0.37,1,0,False] and v["volume"]==[0.23,0.37],v
        return "声音设置、静音恢复、背包与重启"
    r.add("R3-SOUND",check,dest,again)


def pet(r):
    from run import TOTAL, RECHARGE
    box, ticket, bag, egg = ids = [196400065,105300032,196400062,162300021]
    panel = "modules.backPack.view::SelectPropBoxView"
    def seed(f):
        f[0]["data"]["itemsBag"]["items"]=[]
    name=profile(seed)
    dest=native(r.game,name,BASE+[click(11400,"btn_czhk"),nth(13800,TOTAL,"btn_lq",4),
        nth(15100,RECHARGE,"btn_lq_one",0),state(15900,"claimed",ids),
        nth(16500,RECHARGE,"btn_close"),nth(17100,TOTAL,"btn_close"),click(18000,"btn_bb"),
        [19600,"bag-tab","btn_dj"],[20500,"special-open","box",box],
        [21600,"special-panel","choose",ticket],[22100,"shot"],nth(22500,panel,"btn_sure"),
        state(23700,"ticket",ids),[24400,"special-open","redeem",ticket],
        [27000,"r3-shop","list",bag,False],[27400,"shot"],[27900,"r3-shop","buy",bag,True],
        state(29000,"bought",ids),nth(29800,"modules.shop.view::ShopPetView","btn_close"),
        click(30800,"btn_bb"),[32500,"bag-tab","btn_dj"],[33200,"special-open","open",bag],
        [34200,"special-panel","choice",egg],[34800,"shot"],nth(35200,panel,"btn_sure"),
        state(36500,"egg",ids),[37100,"special-open","hatch",egg],
        state(38500,"after",ids),[38900,"r3-state","pet"],[39300,"shot"],[40000,"exit"]])
    again=native(r.game,name,BASE+[[11600,"r3-state","reload"],state(12000,"reload",ids),[12700,"exit"]])
    def check():
        healthy(dest)
        healthy(again)
        for n,k in enumerate(("claimed","ticket","bought","egg","after")):
            v=[count(get_state(dest,k),i) for i in ids]
            assert v==[(int(j==n),)*2 for j in range(4)], (k,v)
        assert get_obs(dest,"list")["button"]=="btn_dh" and get_obs(dest,"list")["item"]==6094
        assert all(count(get_state(again,"reload"),i)==(0,0) for i in ids)
        for d,k in [(dest,"pet"),(again,"reload")]:
            pets=get_obs(d,k)["pets"]
            assert len(pets)==1 and pets[0]["id"]==2002041 and all(pets[0][a]==5 for a in ("capacity","bone","wakan")),pets
        return "20000 档领盒、选珍券、从背包兑换、选啾啾蛋、孵化与重启三项天赋均 5"
    r.add("R3-PET",check,dest,again)


def reward_eggs(r):
    eggs = {162300021:2002041, 162300020:2002011, 162300017:2012111, 162300009:2001101,
            162300011:2001201, 162300014:2011911, 162300012:2011311, 162300015:2012011}

    def seed(f):
        f[0]["data"]["itemsBag"]["items"] = [dict(id=i, count=1) for i in eggs]

    steps = BASE + [click(11400,"btn_bb"), [13200,"bag-tab","btn_dj"]]
    for j, egg in enumerate(eggs):
        steps.append([14600+j*1600,"special-open","egg"+str(j),egg])
    dest = native(r.game, profile(seed), steps + [[28400,"r3-state","all"],state(28800,"all",list(eggs)),
                                                [29400,"shot"],[30000,"exit"]])

    def check():
        healthy(dest)
        pets = get_obs(dest,"all")["pets"]
        assert sorted(p["id"] for p in pets) == sorted(eggs.values()), pets
        assert all(p[k] == 5 for p in pets for k in ("capacity","bone","wakan"))
        assert all(count(get_state(dest,"all"),i)==(0,0) for i in eggs)
        return "八枚满天赋蛋各消耗一次，宠物编号全部匹配，三项天赋均为 5"

    r.add("R3-EGGS",check,dest)


def pet_shop(r):
    from run import HERE
    expected=load(HERE/"fixtures"/("探索斗宠商店.json" if r.game!=LEGACY_GAME else "斗宠商店.json"))
    item=143300013
    def seed(f):
        f[0]["data"].update(petArenaCoin=1500,shopBuyNum={"6024":9})
        f[0]["data"]["itemsBag"]["items"]=[]
    name=profile(seed)
    dest=native(r.game,name,BASE+[[11400,"notify","CMD_CREATE_SHOP",6],
        [13600,"r3-shop","noTicket",196400062,True],[14300,"shot"],
        [15200,"r3-shop","first",item,True],[16400,"r3-shop","again",item,True],
        [17200,"r3-state","shop"],state(17600,"shop",[item,196400062]),[18000,"shot"],[18600,"exit"]])
    again=native(r.game,name,BASE+[[11500,"r3-state","reload"],state(11900,"reload",[item,196400062]),[12500,"exit"]])
    def check():
        assert get_obs(dest,"noTicket")["goods"]==expected
        assert get_obs(dest,"first")["button"]=="btn_gm"
        for d,k in [(dest,"shop"),(again,"reload")]:
            healthy(d)
            v=get_obs(d,k)
            assert v["coins"]==[500,500] and v["stock"]["6024"]==9,v
            assert count(get_state(d,k),item)==(2,2) and count(get_state(d,k),196400062)==(0,0)
        return f"{len(expected)} 条顺序商品核对；旧购买计数为 9 时仍可重复购买两次，扣 1000 积分、到账 2 件且重启一致"
    r.add("R3-SHOP",check,dest,again)


def town(r):
    groups = [
        set(),
        set("btn_mg btn_xmts btn_jsj btn_nspk fightGm fightZn fightMonkey cloudLadder diZangZhiYuan".split()),
        set("btn_qxqq midAutumnMc btn_ghg btn_fkwsj panTao treeDay summerSurfing btn_rnsdj".split()),
        set("btn_smsd btn_zqsd btn_wsjsd btn_nssd".split()),
        set("levelBag btn_xsrq double11 thank_day_2 zmYear10".split()),
    ]
    pinned = set("btn_sj btn_tq btn_xswj btn_czlb btn_sc together".split()) | {f"townTab{i}" for i in range(5)}
    steps = BASE + [click(14500, "btn_sj"), click(17100, "st2"), [23900, "shot"]]
    stages = [0, 1, 2, 3, 4, 0, 3, 0, 3]
    for i, group in enumerate(stages):
        when = 24500 + i * 800
        target = "btn_smsd" if i == len(stages)-1 else "townTab"+str(3 if i == 6 else stages[i+1])
        steps += [[when, "r3-town", "group"+str(i), target], [when+410, "shot"]]
    dest = native(r.game, profile(lambda f:f[0]["data"]["p1"].update(level=80)),
                  steps + [[32800, "shot"], [33600, "exit"]])

    def check():
        healthy(dest)
        assert '"mid":1004' in log(dest)
        for i, group in enumerate(stages):
            v = get_obs(dest, "group"+str(i))
            names = [row[0] for row in v["entries"]]
            assert "target" in v and len(names) == len(set(names)), v
            assert set(names) == pinned | groups[group], (group, set(names) ^ (pinned | groups[group]))
            for index, (name,x,y,w,h) in enumerate(v["entries"]):
                assert 0 <= x < x+w <= 940 and 0 <= y < y+h <= 250, (name,x,y,w,h)
                for other,a,b,c,d in v["entries"][:index]:
                    assert x+w <= a or a+c <= x or y+h <= b or b+d <= y, (name, other)
        assert "scene.itemHandler.enterSecretShop" in log(dest)
        assert "::ShopChildView " in (dest/"32800.txt").read_text("utf8")
        return "须弥山常驻 6 项、4 组逐项比对、收起与再次展开、神秘商店打开"

    r.add("R3-TOWN", check, dest)
