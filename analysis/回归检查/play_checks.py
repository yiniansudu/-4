from run import BASE, BAG, click, get_obs, HERE, load, native, obs, profile, require, result_ok


def play_behaviors(r):
    keycases = {"KEY-C": (67, BAG), "KEY-V": (86, "modules.skill::SkillModule"),
                "KEY-B": (66, "modules.pet::PetModule"), "KEY-N": (78, "modules.horse::HorseModule")}
    if r.should(*keycases):
        steps = BASE + [click(11300, "s2"), obs(18200, "battle", "viewers.container::TownMap")]
        key_selected = [case for case in keycases if r.should(case)]
        for i, case in enumerate(key_selected):
            code, panel = keycases[case]
            t = 19000 + 5200*i
            steps += [obs(t, case+"0", panel), [t+250,"key","keyUp",code],
                      obs(t+2400, case+"1", panel), [t+2600,"key","keyUp",code],
                      obs(t+4700, case+"2", panel)]
        def payload(seed):
            if any(k in key_selected for k in ("KEY-B","KEY-N")):
                seed[0]["data"].update(load(HERE/"fixtures"/"宠物坐骑样例.json"))
        dest = native(r.game, profile(payload), steps + [[19200+5200*len(key_selected),"exit"]])
        for case in key_selected:
            r.add(case, lambda case=case: require(
                result_ok(dest) and not get_obs(dest,"battle")
                and [bool(get_obs(dest, case+str(i))) for i in range(3)] == [False, True, False],
                f"{case[-1]} 键连续两次分别打开和关闭面板"), dest)

    cases = ("BAG-DRAG", "BAG-CROSS")
    if not r.should(*cases):
        return
    name = profile()
    start = BASE + [click(11400, "btn_bb"), [12800,"bag-tab","btn_dj"],
                    [13800,"bag-probe","initial"]]
    steps = start + [
        [14400,"mouse","mouseDown",539,158],
        [14600,"mouse","mouseMove",675,158],
        [14900,"mouse","mouseUp",675,158],
        [15600,"bag-probe","reordered"],
        [16600,"mouse","mouseDown",539,158],
        [20000,"bag-probe","held"],
        [20500,"key","keyDown",68], [20900,"bag-probe","d1"],
        [21400,"key","keyDown",65], [21800,"bag-probe","a"],
        [22300,"key","keyDown",68], [22700,"bag-probe","d2"],
        [23100,"mouse","mouseUp",539,158],
        [23700,"bag-probe","landed"],
        click(24300,"btn_prev"), [24900,"bag-probe","back"], [25400,"exit"]]
    dest = native(r.game, name, steps)
    p = lambda label: get_obs(dest,label)
    ids = lambda x: [slot[2] for slot in x["slots"]]
    def in_order_without_holes(observation):
        step = observation["slots"]
        return bool(step) and [slot[:2] for slot in step] == [
            slot[:2] for slot in p("initial")["slots"][:len(step)]]
    def same_page():
        before, after = ids(p("initial")), ids(p("reordered"))
        assert len(before) == 25 and after == before[1:3] + before[:1] + before[3:], (before[:5],after[:5])
        return {"拖动前首五格":before[:5],"拖动后首五格":after[:5]}
    r.add("BAG-DRAG", same_page, dest)
    if r.should("BAG-CROSS"):
        again = native(r.game, name, start + [click(14500,"btn_next"),
                       [15300,"bag-probe","again"], [16000,"exit"]])
        def cross_page():
            a = p("reordered")
            assert p("held")["drag"] and p("held")["alpha"] < 1, p("held")
            assert [p(t)["page"] for t in ("d1","a","d2","landed","back")] == [2,1,2,2,1]
            assert not p("landed")["drag"] and p("landed")["alpha"] == 1
            assert ids(p("landed")) == ids(a)[:1] + ids(p("d2"))[1:], ids(p("landed"))
            assert ids(p("back")) == ids(a)[1:] + ids(p("d2"))[:1], ids(p("back"))
            assert all(in_order_without_holes(p(t)) for t in ("landed","back"))
            assert ids(get_obs(again,"again")) == ids(p("landed")) and result_ok(again)
            return "长按后格子半透明，D→A→D，目标道具移到第 2 页首格，重启顺序一致"
        r.add("BAG-CROSS", cross_page, dest, again)
