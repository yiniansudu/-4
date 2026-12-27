import unittest

from .stats import check_switches, fire_casts, fire_times
from .trace_windows import expected_fire_frames, fire_chain


class FireTests(unittest.TestCase):
    def setUp(self):
        self.frames = [[i * 40, 40] for i in range(1, 161)]
        self.samples = [
            dict(
                t=t,
                frame=n,
                level=3,
                state=75 if 6 <= n <= 65 or 97 <= n <= 156 else 1,
                hp=900,
                mp=753 - 66 * int(n >= 6) - 66 * int(n >= 97),
                combo=2 if n >= 106 else 0,
                enemies={2: (3017, 25, 520, 484)} if n >= 88 else {},
            )
            for n, (t, _) in enumerate(self.frames, 1)
        ]
        self.times = {19300: 220, 19550: 470, 24000: 3000, 26650: 3850, 26900: 4100, 38300: 6300}
        self.fight = dict(
            levels=[3],
            spent=[[240, 6, 66, 75], [3880, 97, 66, 75]],
            states=[1, 41, 75],
            hits=[[4240, 106, 2, 3017, 25, 75, 2]],
            terminal=[],
        )

    def parse(self):
        return fire_casts(self.samples, self.fight, self.frames, self.times)

    def test_switch_gear_entities_and_stats(self):
        ids = [101, 102, 103, 104]
        gear = [[n, f"gear-{n}"] for n in ids]
        pairs = [(0, 0), (1, 0), (1, 2), (3, 2), (3, 4), (0, 4), (0, 0), (1, 0), (1, 2), (1, 2)]
        power = {
            (0, 0): [4809, 753, 541, 110, 0, 36836],
            (1, 0): [4809, 753, 549, 110, 0, 37099],
            (1, 2): [4858, 753, 549, 112, 0, 37327],
            (3, 2): [4858, 753, 556, 112, 0, 38020],
            (3, 4): [4907, 753, 556, 114, 0, 38251],
            (0, 4): [4907, 753, 541, 114, 0, 37292],
        }
        rows = []
        for label, (x, y) in zip(["start", *map(str, range(8)), "again"], pairs):
            pair = [gear[j - 1] if j else None for j in (x, y)]
            rest = [g for g in gear if g not in pair]
            rows.append(
                dict(
                    label=label,
                    live=pair,
                    stored=pair,
                    bag=True,
                    spirit=10,
                    buffs=[2],
                    equipmentBuffs=[],
                    items=rest,
                    savedItems=rest,
                    stats=power[x, y],
                )
            )
        check_switches(rows, ids, 10, [2])
        for i, field, value in [
            (4, "stored", []),
            (7, "items", []),
            (9, "buffs", []),
            (2, "stats", power[3, 4]),
            (3, "stats", power[3, 4]),
            (5, "equipmentBuffs", [5]),
            (7, "stats", power[1, 0][:-1] + [36836]),
        ]:
            changed = list(rows)
            changed[i] = dict(rows[i], **{field: value})
            with self.assertRaises(ValueError):
                check_switches(changed, ids, 10, [2])

    def test_preserve_real_kit_delivery_times(self):
        steps = {19300: 21100, 42900: 44900, 43000: 45220, 44300: 46533}
        self.assertEqual(fire_times(steps, True), {18000: 45220, 19300: 46533})
        self.assertEqual(fire_times(steps, False), steps)

    def test_full_action(self):
        a, b = self.parse()
        self.assertEqual((a["latency"], a["count"], a["elapsed"], a["targets"]), (20, 60, 2400, []))
        self.assertEqual((b["firstHit"], b["latency"], b["targets"], b["combo"]), (360, 30, [2], 2))
        self.assertGreater(b["full"]["n"], b["onset"]["n"])

    def test_short_action_and_no_idle(self):
        self.samples[60]["state"] = 1
        with self.assertRaisesRegex(ValueError, "完整播放"):
            self.parse()
        self.samples[60]["state"] = 75
        self.samples[156]["state"] = 5
        with self.assertRaisesRegex(ValueError, "待机"):
            self.parse()

    def test_late_release_and_wrong_spend(self):
        self.times[19550] = 2700
        with self.assertRaisesRegex(ValueError, "松开"):
            self.parse()
        self.times[19550] = 470
        self.samples[5]["mp"] = 752
        with self.assertRaisesRegex(ValueError, "起手帧"):
            self.parse()

    def test_missing_hit_or_unknown_target(self):
        self.fight["hits"][0][2] = 14
        with self.assertRaisesRegex(ValueError, "命中"):
            self.parse()
        self.fight["hits"] = []
        with self.assertRaisesRegex(ValueError, "命中"):
            self.parse()

    def test_in_level_changes_have_a_separate_frame_contract(self):
        def changed_route():
            return fire_casts(self.samples, self.fight, self.frames, self.times, switched=True)

        with self.assertRaisesRegex(ValueError, "61 帧"):
            changed_route()
        self.samples[65]["state"] = self.samples[156]["state"] = 75
        self.times[38300] = 6400
        self.assertEqual([c["count"] for c in changed_route()], [61, 61])
        with self.assertRaisesRegex(ValueError, "60 帧"):
            self.parse()

    def test_drop_or_early_mob(self):
        self.samples[17]["enemies"] = {3: (3015, 1, 555, 484)}
        with self.assertRaisesRegex(ValueError, "空放"):
            self.parse()
        self.samples[17]["enemies"] = {}
        self.samples[20]["frame"] = 0
        with self.assertRaisesRegex(ValueError, "帧缺失"):
            self.parse()

    def test_wrong_action_and_missing_recovery(self):
        self.fight["spent"][0][-1] = 72
        with self.assertRaisesRegex(ValueError, "耗蓝"):
            self.parse()
        self.fight["spent"][0][-1] = 75
        self.samples = self.samples[:130]
        with self.assertRaisesRegex(ValueError, "收招"):
            self.parse()


class FireChainTests(unittest.TestCase):
    def setUp(self):
        self.frames = [(i * 10, 10) for i in range(1, 151)]
        self.events = []
        self.casts = []
        for n in (4, 78):
            t = n * 10
            self.casts.append(dict(first=n, count=60, sent=t - 6, released=t + 80))
            self.events.extend(
                [
                    ("fireStart", t - 3, t - 3, 1101050, 75),
                    ("roleDown", t - 4, t - 2, 76, 75),
                    ("handKey", t - 5, t - 1, 76, 1),
                    ("handKey", t + 81, t + 82, 76, 0),
                    ("firePart1", t + 63, t + 64, 1101051, 5),
                    ("firePart2", t + 383, t + 384, 1101052, 37),
                ]
            )
            for i, parts in enumerate(expected_fire_frames()):
                self.events.append(("fireTick", t + i * 10, t + i * 10 + 9, parts, 0))
            self.events.append(("fireEnd", t + 592, t + 595, 58, 0))

    def verify(self):
        return fire_chain(self.events, self.frames, self.casts)

    def test_effect_frames(self):
        self.assertEqual([c["ticks"] for c in self.verify()["casts"]], [59, 59])
        self.assertEqual(self.events[6 + 38][3], [37, -2, 0])
        self.assertEqual(self.events[-2][3], [57, -2, 18])
        self.events[6 + 38][3][1] = 29
        with self.assertRaisesRegex(ValueError, "局部帧"):
            self.verify()

    def test_switched_effect_end(self):
        with self.assertRaisesRegex(ValueError, "不完整"):
            fire_chain(self.events, self.frames, self.casts, switched=True)
        for cast in self.casts:
            cast["count"] = 61
        for i, row in reversed(list(enumerate(self.events))):
            if row[0] == "fireEnd":
                t = row[1] - 2
                self.events[i : i + 1] = [
                    ("fireTick", t, t + 9, [58, -2, 19], 0),
                    ("fireEnd", t + 12, t + 15, 59, 0),
                ]
        checked = fire_chain(self.events, self.frames, self.casts, switched=True)
        self.assertEqual([c["ticks"] for c in checked["casts"]], [60, 60])
        with self.assertRaisesRegex(ValueError, "不完整"):
            self.verify()
        self.events[-2][3][-1] = 18
        with self.assertRaisesRegex(ValueError, "局部帧"):
            fire_chain(self.events, self.frames, self.casts, switched=True)

    def test_outside_callback(self):
        self.events[4] = ("firePart1", 115, 116, 1101051, 5)
        with self.assertRaisesRegex(ValueError, "回调"):
            self.verify()

    def test_outside_cast(self):
        self.events.append(("fireTick", 0, 0, [0, -1, -1], 0))
        with self.assertRaisesRegex(ValueError, "窗口外"):
            self.verify()
