import unittest

from perf.monitor import check_tree, family
from perf.stats import align, combat, metrics, validate
from perf.summary import frame_load, key_copies


class LoadWindowTests(unittest.TestCase):
    def setUp(self):
        self.usage = dict(
            pid=42,
            created=116444736000000000,
            rows=[
                [0, 0, 0, 0, 0, 0, 0, 0, 0],
                [200, 0.1, 0, 0, 0, 0, 100, 200, 0],
                [600, 0.11, 0, 0, 0, 0, 150, 210, 90],
                [800, 0.18, 0, 0, 0, 0, 150, 310, 100],
            ],
        )
        self.marks = dict(clocks=[[10, 0, 10], [610, 600, 610]])
        self.log = dict(pid=42, alignOffsetMs=10)
        self.frames = [[100, 100], [210, 110], [300, 90], [651, 351], [900, 249]]

    def load(self):
        return list(frame_load(self.log, self.usage, self.marks, self.frames, 100))

    def test_nearest_brackets_and_uncovered(self):
        first, second, last = self.load()
        self.assertEqual(first[:3], (2, 210, 110))
        self.assertEqual(
            first[3], dict(fromMs=10, untilMs=210, wallMs=200, cpuMs=100, busyPercent=50, gapMs=200)
        )
        self.assertEqual(
            second[3], dict(fromMs=210, untilMs=810, wallMs=600, cpuMs=80, busyPercent=76.19, gapMs=400)
        )
        self.assertIsNone(last[3])

    def test_pid_counter_and_sampling_failures(self):
        self.log["pid"] = 41
        with self.assertRaisesRegex(ValueError, "PID"):
            self.load()
        self.log["pid"] = 42
        self.log["alignOffsetMs"] = 20
        with self.assertRaisesRegex(ValueError, "偏差"):
            self.load()
        self.log["alignOffsetMs"] = 10
        self.usage["rows"][3][1] = 0.05
        with self.assertRaisesRegex(ValueError, "计数"):
            self.load()
        self.usage["rows"][2][0] = 200
        with self.assertRaisesRegex(ValueError, "无序"):
            self.load()

    def test_clock_step_before_marks(self):
        self.usage["rows"][0][0] = 3267.76
        self.usage["rows"][1][0] = 1788.67
        with self.assertRaisesRegex(ValueError, "无序"):
            self.load()

    def test_elapsed_clock_checks_whole_capture(self):
        # A forward jump can be gone again before the first common mark.
        self.usage["elapsedMs"] = [0, 200, 600, 800]
        self.assertTrue(self.load())
        self.usage["rows"][1][0] = 300
        with self.assertRaisesRegex(ValueError, "偏差"):
            self.load()

    def test_bad_elapsed_clock(self):
        for elapsed in ([], [0, 200, 800], [0, 200, 200, 800], [0, 200, float("nan"), 800]):
            with self.subTest(elapsed=elapsed):
                self.usage["elapsedMs"] = elapsed
                with self.assertRaisesRegex(ValueError, "单调时钟"):
                    self.load()

    def test_no_alignment_no_load(self):
        del self.log["alignOffsetMs"]
        self.assertEqual(self.load(), [])


class CopyProbeTests(unittest.TestCase):
    def test_copy_totals(self):
        first = [
            "asset",
            100,
            100,
            100,
            2,
            5,
            5,
            1000,
            160,
            1100,
            170,
            1200,
            170,
            1205,
            180,
            1205,
            180,
            1300,
            180,
        ]
        second = [*first[:3], 0, *first[4:]]
        self.assertEqual(
            key_copies([(20, 0, first, 1), (30, 40, second, 1)]),
            ([200, 100, 4], [200, 200, 10, 0, 190, 20, 0, 20, 0, 0]),
        )
        with self.assertRaises(ValueError):
            key_copies([(20, 0, first, 0)])
        for n, value in ((2, 101), (3, 5), (4, 101), (6, 6)):
            bad = first.copy()
            bad[n] = value
            with self.assertRaises(ValueError):
                key_copies([(20, 0, bad, 1)])


class TreeTest(unittest.TestCase):
    def test_family_and_snapshot_limits(self):
        rows = {
            20: (8, 32, "adl.exe"),
            100: (20, 7, "conhost.exe"),
            8: (0, 1, "other.exe"),
            110: (100, 5, "helper.exe"),
            4: (8, 1, "irrelevant.exe"),
            50: (1, 2, "adl.exe"),
        }
        self.assertEqual(family(rows, 20), (32, [[100, 20, 7, "conhost.exe"], [110, 100, 5, "other"]]))
        with self.assertRaises(ValueError):
            family(rows, 8)
        with self.assertRaises(ValueError):
            family(rows, 70)

    def test_tree_pid_reuse(self):
        usage = dict(pid=200, created=10)
        rows = [[t, 32, [], 3] for t in (1, 1010, 2020)]
        tree = dict(usage, rows=rows)
        self.assertEqual(check_tree(tree, usage)["samples"], 3)
        for change in ({"pid": 201}, {"created": 9}, {"rows": rows[1:]}, {"rows": rows[::-1]}):
            with self.assertRaises(ValueError):
                check_tree(dict(tree, **change), usage)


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
