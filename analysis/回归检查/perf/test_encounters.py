import json
import unittest

from perf.encounters import burst_windows, damage, equipment_delta, nearby
from perf.stats import metrics


class EncounterTest(unittest.TestCase):
    def test_same_target_and_frame(self):
        rows = {9: {"enemies": {2: (3001, 10, 500, 100), 3: (3001, 10, 500, 100)}}, 10: {"t": 300}}
        terminal = [[300, 10, 2, 3001, 10, 2], [300, 10, 3, 3001, 10, 2]]
        affected = damage(rows, terminal, [[300, 10, 2, 3001, 10, 72, 2]])
        self.assertEqual(affected, {10: {2, 3}})
        with self.assertRaises(ValueError):
            damage(rows, [[300, 10, 2, 3001, 11, 2]], [])
        with self.assertRaises(ValueError):
            damage(rows, [], [[301, 10, 2, 3001, 10, 72, 2]])

    def test_natural_burst(self):
        frames = [[t, 40] for t in range(40, 50001, 40)]
        rows = {
            i: dict(t=t, frame=i, level=3, state=1, hp=30, enemies={})
            for i, (t, _) in enumerate(frames, 1)
        }
        status = [[20000, 500, 10000, 0, 0], [20040, 501, 0, 1, 15000], [35040, 876, 0, 0, -15]]
        keys = [[20002, 500, 32, 1], [20242, 506, 32, 0]]
        releases = [
            dict(
                press=20002,
                begin=20040,
                frame=501,
                peak=10000,
                end=35040,
                near=metrics(frames, 18540, 21540),
                active=metrics(frames, 20040, 35040),
            )
        ]
        releases = json.loads(json.dumps(releases))

        def observe(events=keys, back=49000, summary=releases):
            return burst_windows(
                rows,
                frames,
                status,
                events,
                summary,
                1000,
                48000,
                back,
                {501: {10}, 502: {10, 11}},
                [[24000, 600, 1, 1]],
            )

        (record,) = observe()
        self.assertEqual(
            (record["duration"], record["keyToActive"], record["readyToKey"]), (15000, 38, 2)
        )
        self.assertEqual((record["active"]["targets"], record["active"]["hurt"]), (2, 1))
        self.assertIsNotNone(record["before"])
        self.assertIsNone(record["after"])
        with self.assertRaisesRegex(ValueError, "按放"):
            observe(keys[:1])
        with self.assertRaisesRegex(ValueError, "派发"):
            observe([[20002, 499, 32, 1], keys[1]])
        with self.assertRaisesRegex(ValueError, "蓄满"):
            observe([[19962, 499, 32, 1], keys[1]])
        with self.assertRaisesRegex(ValueError, "自然结束"):
            observe(back=35039)
        with self.assertRaisesRegex(ValueError, "次数"):
            observe(summary=releases * 2)
        rows[750]["hp"] = 0
        with self.assertRaisesRegex(ValueError, "阵亡"):
            observe()
        rows[750]["hp"] = 30
        releases[0]["active"]["worst"] += 1
        with self.assertRaisesRegex(ValueError, "窗口"):
            observe()

    def test_drops_and_saved_counts(self):
        event = "_finishCopy.pickItems=,"
        before = [200001001, 201001001, 201001001]
        rows = event + "200001001,201001001\n" + event + "\n"
        after = before + [200001001, 201001001]
        self.assertEqual(equipment_delta(rows, before, after), after[-2:])
        self.assertEqual(equipment_delta((event + "\n") * 2, before, before), [])
        for bad in (event, rows + "anything" + event, event + "123\n" + event):
            with self.assertRaises(ValueError):
                equipment_delta(bad, before, before)
        for wrong in (before, after + [200001001], after[:-1]):
            with self.assertRaises(ValueError):
                equipment_delta(rows, before, wrong)

    def test_overlap_and_edges(self):
        frames = [[20, 20], [50, 30], [50, 0], [80, 30], [120, 40], [150, 30], [170, 20], [300, 130]]
        # (20,80] and (50,110] form one window. (240,300] keeps the entire crossing interval.
        sample = nearby(frames, [80, 50, 270], 30)
        self.assertEqual((sample["events"], sample["n"], sample["ms"]), (3, 4, 190))
        self.assertEqual(sample["counts"], [1, 1])
        self.assertEqual(sample["quantiles"], [30, 130, 130, 130])
        self.assertEqual(sample["perMinute"], [315.79, 315.79])
        self.assertIsNone(nearby(frames, [], 30))
        with self.assertRaises(ValueError):
            nearby(frames, [25], 30)
        with self.assertRaises(ValueError):
            nearby(frames, [271], 30)
