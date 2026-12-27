import unittest

from .trace_windows import conversion, held_check, inside_entry, intersection, ticks


class DiagnosticWindows(unittest.TestCase):
    def test_intersection(self):
        ev = [("x", 31, 58), ("x", 10, 40), ("x", 35, 45), ("x", 61, 90)]
        self.assertEqual(intersection(ev, 20, 70), 47)
        with self.assertRaises(ValueError):
            intersection([("x", 2, 1)], 1, 20)

    def test_frame_bounds(self):
        events = [
            (tag, 100, 110, 0, 0)
            for tag in ("frameHandler", "logicalStep", "collision", "physics", "dead", "addExp")
        ]
        frames = [[t, 40] for t in range(40, 201, 40)]
        ans = ticks(events, frames, [[80, 2, 6, 699, 5], [120, 3, 7, 23, 5]])
        self.assertEqual(ans["intervals"][1]["outside"], 30)
        self.assertIsNone(ans["intervals"][1]["battleTick"])
        with self.assertRaises(ValueError):
            ticks(events, frames, [[80, 2, 6, 699, 5], [119, 3, 7, 23, 5]])
        with self.assertRaises(ValueError):
            ticks(events[:-1], frames, [[80, 2, 6, 699, 5], [120, 3, 7, 23, 5]])

    def test_load_end_tie(self):
        records = [
            ("work", 10, 14, 3, 3500),
            ("raster", 10, 14, "name", 7),
            ("entry", 10, 14, None, 0),
            ("work", 14, 14, 1, 1),
        ]
        self.assertEqual(conversion(inside_entry(records))["draws"], 3)
        for rows in (records[1:3], records, [("work", 10, 14, 8, 5), records[1]]):
            with self.assertRaises(ValueError):
                conversion(rows)

    def test_movie_clip(self):
        frames = [
            ("layout", 0, 1, [1, [1, 47, 0]], 0),
            ("gokuDraw", 1, 5, [0, 1, 20, 30], 1),
            ("layout", 0, 6, [2, [1, 47, 0]], 1),
            ("gokuDraw", 6, 12, [0, 1, 20, 30], 2),
            ("gokuSame", 0, 12, 2, 1),
        ]
        self.assertEqual(held_check(frames, "01", 1)["markedMs"], 6)
        for changed in (
            frames[:-1],
            [*frames[:-1], ("gokuSame", 0, 12, 2, 0)],
            [*frames[:2], ("layout", 0, 6, [2, [1, 47, 0]], 0), *frames[3:]],
            [*frames[:2], ("layout", 0, 6, [2, [2, 47, 0]], 1), *frames[3:]],
            [*frames[:2], ("layout", 0, 6, [2, [1, 47, 1]], 1), *frames[3:]],
            [*frames[:3], ("gokuDraw", 6, 12, [0, 2, 20, 30], 2), frames[4]],
        ):
            with self.assertRaises(ValueError):
                held_check(changed, "01", 1)
