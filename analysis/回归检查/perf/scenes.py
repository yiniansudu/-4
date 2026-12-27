"""All times are relative to the launcher ready marker, in milliseconds."""

import run as r
from perf.stats import KIT_DELAY

TOWN = "viewers.container::TownMap"
IDS = [301010001, 302010001]


def equip_seed(seed):
    data = seed[0]["data"]
    suit, weapon = [
        dict(id=i, entityId="fashion-" + str(i), time=-1, part=part, itemType="fashion", count=1)
        for i, part in zip(IDS, ("suit", "fashionWeapon"))
    ]
    data["fashionsBag"]["items"] = [suit]
    data["equipsBag"]["items"].append(weapon)
    data["p1"].update(level=80, charID=2001, showFashion=2)


def key(t, code, length):
    return [[t, "key", "keyDown", code], [t + length, "key", "keyUp", code]]


GEAR = [200001001, 201001001, 210001001, 211001001]


def gear_seed(seed):
    bag = seed[0]["data"]["equipsBag"]
    items = [next(x for x in bag["items"] if x["id"] == key) for key in GEAR]
    for item in items:
        item["entityId"] = "gear-" + str(item["id"])
    bag["items"] = items


def capacity_seed(seed, extra):
    gear_seed(seed)
    bag = seed[0]["data"]["equipsBag"]
    bag["itemCount"] = 500
    # Only the two first-set items are worn. Keep their item IDs unambiguous.
    for i in range(extra):
        bag["items"].append(dict(bag["items"][2 + i % 2], entityId="extra-" + str(i)))
    for order, item in enumerate(bag["items"]):
        item["bagOrder"] = order


def gear(field=False):
    steps = list(r.BASE)
    if field:
        steps.extend([r.click(11300, "s2"), [11600, "perf", True], r.obs(17000, "left", TOWN)])
    t = 18100 if field else 11400

    def open_bag(when):
        return [when, "key", "keyUp", 67] if field else r.click(when, "btn_bb")

    steps.extend([open_bag(t), [t + 1700, "gear-state", "start"]])
    for i, index in enumerate([0, 1, 2, 3, 2, 3, 0, 1]):
        when = t + 2200 + 1800 * i
        item = GEAR[index]
        steps.extend(
            [
                [when, "gear-off", item] if i in (4, 5) else [when, "r3-wear", str(i), item],
                [when + 1500, "gear-state", str(i)],
            ]
        )
    steps.extend(
        [
            r.nth(t + 17100, r.BAG, "btn_close"),
            r.obs(t + 18600, "closed", r.BAG),
            open_bag(t + 19300),
            [t + 21100, "gear-state", "again"],
            r.nth(t + 21800, r.BAG, "btn_close"),
            r.obs(t + 23300, "closedAgain", r.BAG),
        ]
    )
    if field:
        steps.extend([[t + 24000, "key", "keyUp", 13], r.obs(t + 28700, "town", TOWN)])
    return steps + [[t + (29900 if field else 24600), "exit"]]


def battle(probe=True):
    return r.BASE + [
        r.click(11300, "s2"),
        [11500, "perf", probe],
        r.obs(17100, "left", TOWN),
        *key(18000, 68, 1200),
        *key(19400, 75, 250),
        *key(20500, 68, 2100),
        *key(23000, 74, 300),
        *key(23600, 74, 300),
        *key(24200, 74, 350),
        *key(25000, 74, 300),
        *key(25600, 74, 300),
        *key(27500, 85, 350),
        *key(31500, 85, 350),
        *key(35000, 74, 300),
        *key(35700, 74, 300),
        *key(36500, 32, 300),
        [38300, "key", "keyUp", 67],
        r.obs(40000, "bag", r.BAG),
        [41000, "key", "keyUp", 67],
        [42900, "key", "keyUp", 13],
        r.obs(48700, "town", TOWN),
        [49500, "exit"],
    ]


def battle_rest():
    """Repeat the actual battle script, extending only the time spent in town."""
    steps = list(r.BASE)
    script = battle()[len(r.BASE) : -1]
    for i in range(5):
        offset = i * 54000
        for when, cmd, *args in script:
            if cmd == "exists":
                args[0] += str(i)
            steps.append([when + offset, cmd, *args])
        steps += [
            r.obs(49500 + offset, "closed" + str(i), r.BAG),
            r.obs(61300 + offset, "rest" + str(i), TOWN),
            [64800 + offset, "checkpoint"],
        ]
    return steps + [[65200 + offset, "exit"]]


def fire_seed(fixture):
    """Only equip two additional first-level active skills in the anonymous starter."""
    role = fixture[0]["data"]["p1"]
    skills = role["fightSkills"]
    active = [s["skillId"] for s in skills if s["type"] == "attack"]
    if role["charID"] != 2001 or active != [1101010, 1101020, 1101030]:
        raise ValueError("火魔斩匿名夹具不符")
    skills[3:3] = [dict(type="attack", skillId=skill, level=1) for skill in (1101040, 1101050)]


def fire():
    return r.BASE + [
        r.click(11300, "s3"),
        [11500, "perf", True],
        r.obs(17100, "left", TOWN),
        *key(18000, 74, 250),
        *key(18700, 65, 350),  # Face away. Forward L spawns enemies before recovery.
        *key(19300, 76, 250),
        *key(24000, 68, 2500),
        *key(26650, 76, 250),
        [38300, "key", "keyUp", 67],
        r.obs(40000, "bag", r.BAG),
        [41000, "key", "keyUp", 67],
        [42900, "key", "keyUp", 13],
        r.obs(48700, "town", TOWN),
        [49500, "exit"],
    ]


def kit_seed(seed):
    gear_seed(seed)
    fire_seed(seed)


def kit_fire(switch):
    steps = fire()
    steps.insert(steps.index([41000, "key", "keyUp", 67]), [40400, "gear-state", "worn"])
    if not switch:
        return steps
    # The first run enters with default clothes, then uses the same eight real changes as field.
    cut = steps.index([18000, "key", "keyDown", 74])
    changing = [row for row in gear(True) if 18100 <= row[0] <= 41400]
    return steps[:cut] + changing + [[t + KIT_DELAY, *action] for t, *action in steps[cut:]]


def equipped():
    steps = battle()
    close = steps.index([41000, "key", "keyUp", 67])
    steps.insert(close, [40400, "gear-state", "inBattle"])
    return steps


def bag(reload=False):
    opening = r.BASE + [
        r.click(11400, "btn_bb"),
        r.obs(12800, "open", r.BAG),
        [13200, "bag-tab", "btn_sz"],
    ]
    if reload:
        return opening + [[14800, "r3-state", "reload"], [15500, "exit"]]
    return opening + [
        [14700, "r3-wear", "suit", IDS[0]],
        [16200, "r3-wear", "weapon", IDS[1]],
        [17800, "r3-state", "after"],
        r.nth(19200, r.BAG, "btn_close"),
        r.obs(20700, "closed", r.BAG),
        r.click(21800, "btn_bb"),
        r.obs(23200, "reopen", r.BAG),
        [24400, "exit"],
    ]


def cycles(n, cross=False):
    steps = list(r.BASE)
    for i in range(n):
        t = 11300 + i * 24500
        steps.extend(
            [
                r.click(t, "s3" if cross and i % 2 else "s2"),
                [t + 300, "perf", True],
                r.obs(t + 5200, "left" + str(i), TOWN),
                *key(t + 5600, 68, 2800),
                *key(t + 8750, 85, 350),
                [t + 11500, "key", "keyUp", 13],
                r.obs(t + 16000, "town" + str(i), TOWN),
                r.click(t + 16600, "btn_bb"),
                r.obs(t + 18300, "bag" + str(i), r.BAG),
                r.nth(t + 18700, r.BAG, "btn_close"),
                r.obs(t + 20500, "closed" + str(i), r.BAG),
                [t + 24000, "checkpoint"],
            ]
        )
    return steps + [[t + 24400, "exit"]]


def first_move(level):
    return r.BASE + [
        r.click(11300, "s" + str(level)),
        [11500, "perf", True, level],
        r.obs(17100, "left", TOWN),
        [18400, "key", "keyUp", 13],
        r.obs(23200, "town", TOWN),
        [24000, "exit"],
    ]


def cast(level, rush=False):
    # Forward U spawns enemies. Only the left-facing script tests repeated empty casts.
    steps = r.BASE + [
        r.click(11300, "s" + str(level)),
        [11500, "perf", True, level, 85 if rush else 65],
        r.obs(17100, "left", TOWN),
    ]
    if not rush:
        steps.extend(key(19200, 85, 350))
    return steps + [
        [22500, "key", "keyUp", 13],
        r.obs(27600, "town", TOWN),
        [28300, "exit"],
    ]


def whiff():
    return r.BASE + [
        r.click(11300, "s2"),
        [11600, "perf", True],
        r.obs(17100, "left", TOWN),
        *key(18000, 65, 1300),
        *key(23000, 74, 300),
        *key(27500, 85, 350),
        *key(31500, 85, 350),
        [38300, "key", "keyUp", 13],
        r.obs(43300, "back", TOWN),
        [44000, "exit"],
    ]


def idle():
    return r.BASE + [
        r.obs(11300, "town", TOWN),
        r.click(27300, "s2"),
        [27600, "perf", True],
        r.obs(33000, "left", TOWN),
        *key(49000, 68, 900),
        *key(50300, 75, 250),
        [53000, "key", "keyUp", 13],
        r.obs(58000, "back", TOWN),
        [59000, "exit"],
    ]


def turns():
    return r.BASE + [
        r.click(11400, "btn_bb"),
        [13200, "bagpage", "first"],
        *[r.nth(14000 + i * 400, r.BAG, "btn_next") for i in range(7)],
        [17000, "bagpage", "last"],
        *[r.nth(18000 + i * 400, r.BAG, "btn_prev") for i in range(7)],
        [21100, "bagpage", "back"],
    ]


def pages():
    return turns() + [
        r.nth(21800, r.BAG, "btn_close"),
        r.obs(23100, "closed", r.BAG),
        [24000, "exit"],
    ]


def capacity():
    return turns() + [
        [21700, "gear-state", "start"],
        [22500, "r3-wear", "0", GEAR[0]],
        [24000, "gear-state", "0"],
        [24500, "r3-wear", "1", GEAR[1]],
        [26000, "gear-state", "1"],
        r.nth(26800, r.BAG, "btn_close"),
        r.obs(28300, "closed", r.BAG),
        r.click(29000, "btn_bb"),
        [30900, "gear-state", "again"],
        r.nth(31600, r.BAG, "btn_close"),
        r.obs(33200, "closedAgain", r.BAG),
        [33900, "exit"],
    ]


FIELD_DELAY = 6700


def field_capacity():
    """Same inventory and wear actions as capacity(), from the empty spawn point."""
    steps = r.BASE + [r.click(11300, "s2"), [11600, "perf", True], r.obs(17000, "left", TOWN)]
    page = 0
    for stamp, *action in capacity()[len(r.BASE) : -1]:
        when = stamp + FIELD_DELAY
        if action == ["click", "btn_bb"]:
            action = ["key", "keyUp", 67]
        steps.append([when, *action])
        if "btn_next" in action or "btn_prev" in action:
            page += 1
            steps.append([when + 200, "bagpage", "step" + str(page)])
    return steps + [
        [40600, "key", "keyUp", 13],
        r.obs(45100, "town", TOWN),
        [46400, "exit"],
    ]


OVER = "modules.gameover::GameOverModule"


def defeat_seed(seed):
    history = seed[0]["data"]["copyHistory"]
    ids = {entry["id"] for entry in history}
    for level in [*range(3, 10), 1001, *range(10, 15)]:
        if level not in ids:
            history.append(dict(id=level, num=1, level=1))


def defeat():
    return r.BASE + [
        r.click(11300, "s15"),
        [11600, "perf", True],
        r.obs(17400, "left", TOWN),
        *key(18000, 68, 3700),
        [27000, "shot"],
        [67000, "shot"],
        r.obs(107000, "defeat", OVER),
        [107600, "shot"],
        r.nth(109000, OVER, "btn_fhdt"),
        r.obs(114000, "back", TOWN),
        [115000, "exit"],
    ]


def finish():
    steps = r.BASE + [r.click(11300, "s2"), [11600, "perf", True], r.obs(16800, "left", TOWN)]
    steps.extend([[t, "pursue", False] for t in range(17500, 158000, 225)])
    return steps + [
        [158600, "pursue", True],
        r.obs(162000, "victory", OVER),
        [162600, "shot"],
        r.nth(164000, OVER, "btn_fhdt"),
        r.obs(169500, "back", TOWN),
        [171000, "exit"],
    ]


BURST_EXTRA = 22500


def burst(extra=0):
    steps = r.BASE + [r.click(11300, "s3"), [11600, "perf", True], r.obs(16800, "left", TOWN)]
    steps.extend([[t, "pursue", False, False] for t in range(17500, 204000 + extra, 225)])
    return steps + [
        [204100 + extra, "pursue", True, False],
        [205000 + extra, "key", "keyUp", 13],
        r.obs(210000 + extra, "back", TOWN),
        [211000 + extra, "exit"],
    ]


def burstLong():
    return burst(BURST_EXTRA)


def visual():
    steps = battle()
    steps.extend(
        [
            [18700, "shot"],
            [23200, "shot"],
            [27700, "shot"],
            [31700, "shot"],
            [40400, "shot"],
            [49000, "shot"],
        ]
    )
    return sorted(steps, key=lambda a: a[0])


def stagger():
    # Walk up to the enemies, then press U once during an observed hit reaction.
    return r.BASE + [
        r.click(11300, "s3"),
        [11500, "perf", True],
        r.obs(17100, "left", TOWN),
        *key(17600, 68, 3400),
        [21700, "watch-hurt"],
        [42000, "checkpoint"],
        [42500, "key", "keyUp", 13],
        r.obs(47600, "back", TOWN),
        [48300, "exit"],
    ]


def mall():
    steps = r.BASE + [
        r.click(11400, "btn_sc"),
        [13200, "shelf", "open"],
        r.click(13600, "btn_dj"),
        [15400, "shelf", "items"],
    ]
    for i in range(14):
        when = 16000 + 1000 * i
        button = "btn_next" if i < 7 else "btn_prev"
        steps += [r.nth(when, r.MALL, button), [when + 800, "shelf", str(i)]]
    return steps + [
        [30100, "checkpoint"],
        r.nth(30400, r.MALL, "btn_close"),
        r.obs(32100, "closed", r.MALL),
        [32600, "exit"],
    ]


def contact():
    return r.BASE + [
        r.click(11300, "s2"),
        [11600, "perf", True],
        r.obs(16700, "left", TOWN),
        *key(17600, 68, 3400),
        [21700, "checkpoint"],
        [42000, "checkpoint"],
        [42500, "key", "keyUp", 13],
        r.obs(47600, "back", TOWN),
        [48300, "exit"],
    ]


def dense():
    steps = battle()
    steps[2] = r.click(11300, "s3")
    return steps
