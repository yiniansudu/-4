import unittest

from perf.stats import align, combat, metrics, validate


class FrameTest(unittest.TestCase):
    frames = [[20, 20], [120, 100], [153, 33], [203, 50]]
    steps = [[200, "exit"]]

    def test_boundary(self):
        m = metrics(self.frames, 21, 203)
        self.assertEqual((m["ms"], m["n"], m["p50"], m["p99"]), (183, 3, 50, 100))
        self.assertEqual((m["over50"], m["over100"]), (2, 1))
        self.assertEqual(m["crossing"], [[120, 100]])
        self.assertEqual(metrics(self.frames, 20, 120)["n"], 1)

    def test_incomplete(self):
        marks = dict(overflow=False, steps=[[203, 4, self.steps[0], 0]])
        self.assertEqual(validate(self.frames, marks, self.steps), {200: 203})
        for rows in ([], self.frames[:-1], self.frames[:1] + self.frames[2:]):
            with self.assertRaises(ValueError):
                validate(rows, marks, self.steps)
        with self.assertRaises(ValueError):
            validate(self.frames, marks, [[100, "click"], *self.steps])
        with self.assertRaises(ValueError):
            metrics(self.frames, 42, 208)

    def test_same_millisecond(self):
        m = metrics([[30, 30], [30, 0], [65, 35]], 0, 65)
        self.assertEqual((m["n"], m["zero"], m["ms"]), (3, 1, 65))
        with self.assertRaises(ValueError):
            metrics([[30, 30], [29, -1], [65, 36]], 0, 65)

    def test_common_clock(self):
        created = 116444736000000000 + 10000 * 1000
        self.assertEqual(align([[0, 1100, 0], [500, 1601, 502]], created), (-100, 0))
        for rows in (
            [],
            [[0, 1100, 0]],
            [[0, 1100, 0], [500, 2100, 500]],
            [[0, 1100, 0], [0, 1100, 51]],
        ):
            with self.assertRaises(ValueError):
                align(rows, created)

    def test_identity(self):
        with self.assertRaises(ValueError):
            combat([])
        a = dict(
            t=10, frame=1, level=2, state=41, hp=300, mp=70, x=2, combo=0, enemies={1: (42, 100, 5, 2)}
        )
        b = dict(a, t=43, frame=2, enemies={2: (42, 60, 5, 2)})
        self.assertFalse(combat([a, b])["hits"])
        b.update(enemies={1: (42, 60, 5, 2)})
        self.assertEqual(combat([a, b])["hits"][0][4], 40)


if __name__ == "__main__":
    unittest.main()
