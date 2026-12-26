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
                    ok=status, exit=code, 保护检查={"变化路径": changed, "对比路径数": 256}
                )
                with self.assertRaisesRegex(ValueError, "报告无效"):
                    load(["1234"])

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
