import unittest

from .role_trace import verify_missing, watch_results


class RolePaths(unittest.TestCase):
    @staticmethod
    def render(geared, enabled):
        url = "assets/man/2001/1V500_1.swf"
        metadata = ("metadata", 10, 11, url, 50493)
        first = 2 if geared else 1
        note = [first, first, 1, 1, 0, url, 0, "effect5", 1, 120, [7, -1, 9, -1]]
        events = []
        if enabled:
            events.extend([metadata, ("effectKey", 10, 11, "effect5_1", 2001)])
        events.extend(
            [
                ("work", 11, 12, *((11, 112104) if enabled else (31, 228483))),
                ("raster", 11, 12, "effect5_1_manid=2001", 31),
                ("roleClip", 13, 13, note, 1),
            ]
        )
        if enabled and not geared:
            events.append(("roleKey", 13, 14, "effect5", 15))
        work = (5, 48070) if enabled and not geared else (120, 154524 if geared else 170284)
        events.extend([("work", 15, 16, *work), ("raster", 15, 16, "effect5_manid=2001", 120)])
        return events

    def test_disambiguate_role(self):
        for mode in ("battle", "equipped"):
            for enabled in (False, True):
                geared = mode == "equipped"
                events = self.render(geared, enabled)
                watch_results(events, mode, enabled)
                with self.assertRaises(ValueError):
                    watch_results(events, mode, not enabled)
                with self.assertRaises(ValueError):
                    watch_results(events, "field", enabled)
                with self.assertRaises(ValueError):
                    watch_results(events[:-1], mode, enabled)

    def test_reject_repeated_metadata(self):
        events = self.render(False, True)
        self.assertEqual(events[0][0], "metadata")
        events.insert(-3, events[0])
        with self.assertRaisesRegex(ValueError, "检查"):
            watch_results(events, "battle", True)

    def test_missing_source(self):
        events = self.render(False, True)
        probes = (
            [("complete", 14, 14, 1, 120)]
            + [("lostKey", 14, 14, [j, 1], 1) for j in range(4)]
            + [("consumed", 14, 14, None, 1)]
        )
        events[-2:-2] = [events[-3]] * 6 + probes
        with self.assertRaisesRegex(ValueError, "完整绘制"):
            verify_missing(events, "battle")
        events[-2] = ("work", 15, 16, 120, 170284)
        verify_missing(events, "battle")
        with self.assertRaisesRegex(ValueError, "默认外观"):
            watch_results(events, "battle", True)
        for mark in probes:
            altered = events.copy()
            altered.remove(mark)
            with self.assertRaisesRegex(ValueError, "弱键"):
                verify_missing(altered, "battle")

    def test_wrong_area(self):
        events = self.render(False, True)
        events[-2] = ("work", 15, 16, 5, 48071)
        with self.assertRaisesRegex(ValueError, "默认外观"):
            watch_results(events, "battle", True)

    def test_reject_changed_branch(self):
        for i, value in ((4, 1), (6, 1), (7, "effect4"), (10, [7, -1])):
            events = self.render(False, True)
            clip = next(row for row in events if row[0] == "roleClip")
            clip[3][i] = value
            with self.assertRaisesRegex(ValueError, "服装"):
                watch_results(events, "dense", True)
        events = self.render(True, True)
        events.insert(-2, ("roleKey", 13, 14, "effect5", 15))
        with self.assertRaisesRegex(ValueError, "非默认"):
            watch_results(events, "equipped", True)
