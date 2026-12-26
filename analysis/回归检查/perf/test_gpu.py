import unittest

from .gpu import summarize


class GPUSummaryTests(unittest.TestCase):
    def setUp(self):
        self.gpu = dict(pid=12, created=124, errors=[], rows=[])
        self.proc = dict(pid=12, created=124)
        self.times = {k: k for k in [11300, 17100, 18000, 38300, 42900, 48700]}

    def windows(self):
        return summarize(self.gpu, self.proc, 50, self.times)["windows"]

    def test_boundaries(self):
        # The first row crosses the left boundary and the last crosses the right.
        for t, percent in zip(range(11000, 18000, 1000), [99, 1.0, 2.0, 3.0, 4.0, 83, 66]):
            self.gpu["rows"].append([t - 50, t + 950, 3, {"pid_12_a": percent, "pid_12_b": 0}])
        value = self.windows()["entry"]
        self.assertEqual(value["count"], 5)
        self.assertEqual(value["coveredMs"], 5000)
        self.assertEqual(value["engineCount"], 2)
        self.assertEqual(value["active"], {"a": [3, 83]})

    def test_missing_or_reused(self):
        self.assertFalse(self.windows())
        self.gpu["rows"] = [[t, t + 1000, 3, {"pid_121_other": 10}] for t in range(12000, 16000, 1000)]
        self.assertFalse(self.windows())
        self.gpu["created"] += 1
        with self.assertRaisesRegex(ValueError, "进程不同"):
            self.windows()


if __name__ == "__main__":
    unittest.main()
