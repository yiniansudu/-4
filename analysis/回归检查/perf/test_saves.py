import unittest

from perf.summary import checked_saves, save_stages, service_writes


class SaveWindowTest(unittest.TestCase):
    def setUp(self):
        self.rows = [[100, 102, 105, 105, 130, 150, 12], [150, 152, 153, 155, 170, 190, 14]]
        self.log = dict(result=dict(writes=2), saveMs=90, saveBytes=26)

    def check(self):
        return checked_saves(dict(rows=self.rows, overflow=False), self.log)

    def test_inner_and_outer_writes(self):
        ev = [
            ("service.local", 90, 150, "one", 0),
            ("service.callback", 150, 150, "one", 0),
            ("service.save", 150, 200, "one", 0),
        ]
        records, unknown = service_writes(ev, self.rows, 90)
        self.assertFalse(unknown)
        self.assertEqual(records[("one", "service.local")], [1, 60, 1, 50, 12])
        self.assertEqual(records[("one", "service.save")], [1, 50, 1, 40, 14])
        self.assertEqual(records[("one", "service.callback")], [1, 0, 0, 0, 0])
        other = [("service.local", 100, 150, "nested", 0)]
        self.assertEqual(service_writes(ev + other, self.rows, 90)[1], [(100, 150, 2)])
        self.assertEqual(service_writes(other, self.rows, 90)[1], [(150, 190, 0)])
        self.assertEqual(
            service_writes(ev, self.rows, 150)[0].keys(),
            {("one", "service.callback"), ("one", "service.save")},
        )
        with self.assertRaisesRegex(ValueError, "逆序"):
            service_writes([("service.local", 30, 10, "one", 0)], [], 0)

    def test_inside_and_crossing(self):
        self.assertEqual(save_stages(self.check(), 120, 160), [2, 1, 2, 15, 20])
        self.assertEqual(save_stages(self.rows, 0, 100), [0] * 5)
        self.assertEqual(save_stages(self.rows, 190, 220), [0] * 5)
        self.assertEqual(save_stages(self.rows, 150, 150), [0] * 5)
        self.assertEqual(
            sum(save_stages(self.rows, 0, 150)) + sum(save_stages(self.rows, 150, 300)), 90
        )
        with self.assertRaises(ValueError):
            save_stages(self.rows, 150, 120)

    def test_bad_rows(self):
        for pos, x in ((0, 149), (2, 161), (6, -1), (6, 20)):
            with self.subTest(pos=pos, x=x), self.assertRaises(ValueError):
                second = self.rows[1].copy()
                second[pos] = x
                checked_saves(dict(overflow=False, rows=[self.rows[0], second]), self.log)
        with self.assertRaises(ValueError):
            checked_saves(dict(overflow=True, rows=self.rows), self.log)
        with self.assertRaises(ValueError):
            checked_saves(dict(overflow=False, rows=self.rows[:1]), self.log)
        with self.assertRaises(ValueError):
            checked_saves(dict(overflow=False, rows=[self.rows[0][:6], self.rows[1]]), self.log)
        self.log["saveMs"] += 1
        with self.assertRaises(ValueError):
            self.check()
