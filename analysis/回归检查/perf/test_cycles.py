import unittest

from .cycles import (
    check_battle_steps,
    check_deaths,
    resting,
    return_peak,
    verify_battle,
    verify_cycle,
)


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

    def test_battle_rest_detects_missing_u_or_town(self):
        from .scenes import battle_rest

        steps = {t: command for t, *command in battle_rest()}
        check_battle_steps(steps)
        for t in [11300, 27500, 31850, 42900, 61300, 64800]:
            with self.subTest(t=t), self.assertRaisesRegex(ValueError, "实战"):
                check_battle_steps({**steps, t + 4 * 54000: ["checkpoint", "extra"]})

    def test_full_battle_workload(self):
        fight = dict(
            levels=[2],
            states=[41, 72],
            position=[1, 250],
            combo=3,
            peakLiving=3,
            deaths=6,
            spent=[[200, 20, 19, 72], [4110, 137, 19, 72]],
        )
        presses = [(160, 510), (4100, 4450)]
        verify_battle(fight, presses)
        for bad in (
            dict(levels=[3]),
            dict(states=[72]),
            dict(position=[1, 1]),
            dict(combo=0),
            dict(peakLiving=2),
            dict(deaths=5),
            dict(spent=fight["spent"][:1]),
            dict(spent=list(reversed(fight["spent"]))),
        ):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                verify_battle({**fight, **bad}, presses)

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
