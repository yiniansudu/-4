import unittest

from perf.encounters import damage, equipment_delta, nearby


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
