import unittest

from .stats import fire_casts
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

    def test_outside_callback(self):
        self.events[4] = ("firePart1", 115, 116, 1101051, 5)
        with self.assertRaisesRegex(ValueError, "回调"):
            self.verify()

    def test_outside_cast(self):
        self.events.append(("fireTick", 0, 0, [0, -1, -1], 0))
        with self.assertRaisesRegex(ValueError, "窗口外"):
            self.verify()
