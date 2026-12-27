import unittest

from .cycles import check_deaths, resting, return_peak, verify_cycle


class CycleTests(unittest.TestCase):
    def test_align_then_measure_rest(self):
        raw = [[i, 0, (30 - i) * 1048576, (i + 1) * 1048576, 0, 100 + i] for i in range(12)]
        app = [dict(t=10, heap=100), dict(t=20, heap=1024), dict(t=21, heap=900)]
        self.assertEqual(
            resting(app, raw, 10, 20, 10),
            dict(restSamples=10, heapKiB=1024, wsMiB=20, privateMiB=2, handles=101),
        )
        with self.assertRaisesRegex(ValueError, "静置"):
            resting(app, raw[:10], 10, 20, 10)

    def test_first_peak_overlap(self):
        frames = [(100, 99), (120, 20), (220, 100), (320, 100), (1601, 101)]
        files = [[90, 105, 110, 130, 145, 150, 1000], [201, 204, 213, 227, 260, 270, 500]]
        self.assertEqual(return_peak(frames, files, 100), (100, 49))

    def test_death_must_match_previous_frame(self):
        rows = [dict(frame=5, enemies={11: (3017, 100, 70, 30)}), dict(frame=6, t=50)]
        event = [50, 6, 11, 3017, 100, 1]
        check_deaths(rows, [event])
        for bad in ([event, event], [[50, 6, 12, 3017, 100, 1]], [[50, 6, 11, 3017, 10, 1]]):
            with self.assertRaisesRegex(ValueError, "死亡"):
                check_deaths(rows, bad)

    def test_actual_cast(self):
        valid = dict(levels=[3], spent=[[100, 80, 19, 72]])
        verify_cycle(valid, 3, 80, 220)
        with self.assertRaisesRegex(ValueError, "关卡"):
            verify_cycle(valid, 2, 80, 220)
        for values in (
            [],
            [[100, 80, 19, 41]],
            [[100, 80, 66, 72]],
            [[79, 80, 19, 72]],
            [[1600, 80, 19, 72]],
        ):
            with self.assertRaises(ValueError):
                verify_cycle(dict(levels=[3], spent=values), 3, 80, 220)
