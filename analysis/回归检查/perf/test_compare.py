import unittest
from pathlib import Path
from unittest.mock import patch

from . import compare
from .compare import load, measurements, pair
from .summary import key_events


class TestPairs(unittest.TestCase):
    def test_order(self):
        a = ("aa", "A", {})
        b = ("bb", "B", {})
        self.assertEqual(pair([a, b, b, a], "aa"), [(a, b), (a, b)])
        for runs in ([], [a, b, b], [a, a, b, b], [a, b, a, ("cc", "C", {})]):
            with self.assertRaises(ValueError):
                pair(runs, "aa")

    def test_invalid_report(self):
        path = Path("result")
        with patch.object(Path, "glob", return_value=[path]), patch.object(compare, "read") as read:
            for status, changed, code in ((False, [], 0), (True, ["play.json"], 0), (True, [], 1)):
                read.return_value = dict(
                    ok=status,
                    exit=code,
                    workerExit=0,
                    保护检查={"变化路径": changed, "对比路径数": 256},
                )
                with self.assertRaisesRegex(ValueError, "报告无效"):
                    load(["1234"])

    def test_unsampled_exit(self):
        with (
            patch.object(Path, "glob", return_value=[Path("result")]),
            patch.object(compare, "read") as read,
        ):
            for flag in ("exit", "workerExit"):
                read.return_value = dict(
                    ok=True, 保护检查={"变化路径": [], "对比路径数": 256}, **{flag: 0}
                )
                with self.assertRaisesRegex(ValueError, "报告无效"):
                    load(["1234"])

    def test_first_recomputed(self):
        frames = [[t, 40] for t in range(40, 6400, 40)]
        actors = [
            dict(
                frame=i,
                t=t,
                state=-1 if i < 30 else (1 if i < 32 else 2),
                hp=10 if i >= 30 else 0,
                x=90 + max(0, i - 32),
                level=3,
            )
            for i, (t, _) in enumerate(frames, 1)
            if i >= 3
        ]
        times = {11300: 100, 17100: 3850, 18400: 4100, 23200: 6100}
        obj = {"control": [[1200, 30, 1]]}
        keys = [[1201, 30, 68, 1], [1801, 45, 68, 0]]
        from json import dumps, loads

        capture = compare.arrival(actors, obj["control"], frames, 100, 3)
        data = loads(
            dumps(
                dict(
                    kind="firstDense",
                    observations=dict(left=False, town=True),
                    arrival=capture,
                    firstMove=compare.first_move(actors, frames, keys, capture, 100),
                    combat=dict(levels=[3]),
                    cpu=5.2,
                    peakMiB=100,
                    entry=compare.metrics(frames, 100, 3850),
                    **{"return": compare.metrics(frames, 4100, 6100)},
                )
            )
        )
        with (
            patch.object(compare, "actors", return_value=actors),
            patch.object(compare, "read", side_effect=[obj, keys, obj, keys]),
        ):
            out = compare.first_measurements(data, Path("test"), frames, times, 600)
            self.assertEqual((out["move"], out["shift"], out["clickToShift"]), (79, 119, 1220))
            data["firstMove"]["shift"] -= 1
            with self.assertRaisesRegex(ValueError, "位移"):
                compare.first_measurements(data, Path("test"), frames, times, 600)

    def test_keys(self):
        marks = [
            [1000, 0, [200, "key", "keyDown", 85], 0],
            [1060, 1, [260, "key", "keyUp", 85], 0],
            [1110, 2, [310, "key", "keyDown", 85], 0],
        ]
        events = [
            ("handKey", 1000, 1015, 85, 0),
            ("handKey", 1020, 1021, 74, 1),
            ("handKey", 1070, 1073, 85, 1),
            ("handKey", 1114, 1120, 85, 1),
        ]
        self.assertEqual(list(key_events(marks, events)), [(1000, 85, None), (1110, 85, (4, 6))])

    def test_probe(self):
        with (
            patch.object(Path, "exists", return_value=True),
            patch.object(compare, "read", return_value={"exit": 0}),
        ):
            with self.assertRaisesRegex(ValueError, "诊断版"):
                measurements({"exit": 0}, Path("session"))


if __name__ == "__main__":
    unittest.main()
