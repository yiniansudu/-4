import unittest

from perf.stats import stagger


class HurtTest(unittest.TestCase):
    def setUp(self):
        self.frames = [[t, 40] for t in range(40, 4040, 40)]
        self.rows = [
            dict(frame=i, t=t, level=3, hp=100 if i < 50 else 99, state=5 if 50 <= i < 58 else 1)
            for i, (t, _) in enumerate(self.frames, 1)
        ]
        self.events = [[2001, 50, 85, 1], [2202, 55, 85, 0]]
        self.control = [[500, 13, 1], [2000, 50, 0], [2320, 58, 1]]
        self.fight = dict(levels=[3], hurt=[[2000, 50, 1, 5]], spent=[])

    def record(self):
        return stagger(self.rows, self.frames, self.events, self.control, self.fight, 100, 3980)

    def test_distinguish_input_and_cast(self):
        result = self.record()
        self.assertEqual((result["held"], result["recovery"], result["casts"]), (201, 319, []))
        self.fight["spent"] = [[2320, 58, 19, 72]]
        self.assertEqual(self.record()["casts"], self.fight["spent"])

    def test_must_lose_health(self):
        self.fight["hurt"] = []
        with self.assertRaises(ValueError):
            self.record()

    def test_must_recover(self):
        self.control.pop()
        with self.assertRaises(ValueError):
            self.record()

    def test_no_missing_interval_or_duplicate_key(self):
        self.rows.pop(51)
        with self.assertRaises(ValueError):
            self.record()
        self.setUp()
        self.events *= 2
        with self.assertRaises(ValueError):
            self.record()
