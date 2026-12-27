import unittest
from unittest.mock import patch

from . import replay


class ReplayTests(unittest.TestCase):
    def test_pair_sequence(self):
        self.assertEqual(replay.batches(3), [("A", 1), ("B", 2), ("A", 2), ("B", 1)])
        self.assertEqual(replay.batches(2), [("A", 1), ("B", 2), ("A", 1)])

    def test_reject_foreign_build(self):
        with patch.object(replay.subprocess, "check_output", return_value=b"wrong"):
            with self.assertRaisesRegex(ValueError, "哈希"):
                replay.original()

    def test_supported_modes(self):
        self.assertEqual(
            set(replay.MODES),
            {
                "battle",
                "battleRest",
                "dense",
                "first",
                "firstDense",
                "cast",
                "castDense",
                "rush",
                "rushDense",
                "gear",
                "fire",
                "cross",
                "field",
                "upgrade",
            },
        )

    def test_reload_process_count(self):
        with (
            patch.object(replay.subprocess, "run") as run,
            patch.object(replay, "read") as read,
            patch("builtins.print"),
        ):
            key = "3" * 32
            run.return_value.stdout = "ZaomengRegression-" + key + ".json"
            read.return_value = dict(sha256=replay.DIGEST, runs=[{}] * 4, mode="field")
            self.assertEqual(replay.benchmark("field", 2, "local"), key)
            read.return_value["runs"].pop()
            with self.assertRaisesRegex(ValueError, "模式或轮数"):
                replay.benchmark("field", 2, "local")

    def test_subprocess_argument_and_mode(self):
        with (
            patch.object(replay.subprocess, "run") as run,
            patch.object(replay, "read") as read,
            patch("builtins.print"),
        ):
            key = "5" * 32
            run.return_value.stdout = "ZaomengRegression-" + key + ".json\n"
            read.return_value = dict(sha256=replay.DIGEST, runs=[{}], mode="first")
            self.assertEqual(replay.benchmark("first", 1, "local"), key)
            self.assertEqual(run.call_args.args[0][-2:], ["--build", "local"])
            with self.assertRaisesRegex(ValueError, "版本"):
                replay.benchmark("first", 1, None)
            with self.assertRaisesRegex(ValueError, "轮数"):
                replay.benchmark("first", 2, "local")
            with self.assertRaisesRegex(ValueError, "模式"):
                replay.benchmark("dense", 1, "local")
