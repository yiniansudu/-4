import unittest

from perf.summary import checked_saves, save_stages


class SaveWindowTest(unittest.TestCase):
    def setUp(self):
        self.rows = [[100, 102, 105, 105, 130, 150, 12], [150, 152, 153, 155, 170, 190, 14]]
        self.log = dict(result=dict(writes=2), saveMs=90, saveBytes=26)

    def check(self):
        return checked_saves(dict(rows=self.rows, overflow=False), self.log)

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
