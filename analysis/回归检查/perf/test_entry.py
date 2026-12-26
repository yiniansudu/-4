import unittest

from perf.stats import arrival, first_move


class StartTest(unittest.TestCase):
    frames = [[100, 100], [500, 400], [540, 40], [580, 40], [1200, 620], [2100, 900]]
    control = [[500, 2, 1]]
    events = [[501, 2, 68, 1], [1201, 5, 68, 0]]

    def setUp(self):
        self.rows = [
            dict(t=t, frame=i, level=3, state=s, x=x, hp=30 if s != -1 else -1)
            for i, (t, s, x) in enumerate(
                [(100, -1, -1), (500, 1, 90), (540, 2, 90), (580, 2, 94), (1200, 2, 98)], 1
            )
        ]

    def test_action_and_position(self):
        capture = arrival(self.rows, self.control, self.frames, 50, 3)
        self.assertEqual(capture, dict(before=1, appearance=450, enabled=450, frame=2))
        action = first_move(self.rows, self.frames, self.events, capture, 50)
        self.assertEqual([action[k] for k in ("move", "shift", "clickToShift")], [39, 79, 530])

    def test_cannot_start_late(self):
        with self.assertRaises(ValueError):
            arrival(self.rows[1:], self.control, self.frames, 50, 3)
        with self.assertRaises(ValueError):
            arrival(self.rows, [[540, 2, 1]], self.frames, 50, 3)
        with self.assertRaises(ValueError):
            arrival(self.rows, self.control, self.frames, 50, 2)

    def test_not_delivered(self):
        capture = arrival(self.rows, self.control, self.frames, 50, 3)
        with self.assertRaises(ValueError):
            first_move(self.rows, self.frames, self.events[:1], capture, 50)
        for row in self.rows:
            row["x"] = 90
        with self.assertRaises(ValueError):
            first_move(self.rows, self.frames, self.events, capture, 50)
