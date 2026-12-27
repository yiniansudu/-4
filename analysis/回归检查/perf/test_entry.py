import unittest

from perf.stats import arrival, first_cast, first_move, left_turn, rush_cast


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

    def test_drop_or_repeat_frame(self):
        found = arrival(self.rows, self.control, self.frames, 50, 3)
        for altered in (self.rows[:2] + self.rows[3:], self.rows[:3] + self.rows[2:]):
            with self.assertRaisesRegex(ValueError, "不连续"):
                first_move(altered, self.frames, self.events, found, 50)

    def test_wrong_key_frame(self):
        found = arrival(self.rows, self.control, self.frames, 50, 3)
        for events in (
            [[560, 2, 68, 1], self.events[1]],
            [self.events[0], [1201, 4, 68, 0]],
        ):
            with self.assertRaisesRegex(ValueError, "帧时点"):
                first_move(self.rows, self.frames, events, found, 50)

    def test_left_turn(self):
        frames = [[t, 40] for t in range(40, 1280, 40)]
        rows = [
            dict(
                frame=i, t=t, level=3, hp=200, x=max(25, 90 - 5 * (i - 2)), state=2 if 2 < i < 19 else 1
            )
            for i, (t, _) in enumerate(frames, 1)
        ]
        events = [[81, 2, 65, 1], [682, 17, 65, 0], [761, 19, 85, 1], [961, 24, 85, 0]]

        def measure():
            return left_turn(rows, frames, events, dict(frame=2), [[80, 2, 1]])

        self.assertEqual(measure(), dict(frame=19, held=601, wait=79, x0=90, x1=25))
        rows[18]["state"] = 2
        with self.assertRaisesRegex(ValueError, "没有恢复"):
            measure()
        rows[18]["state"] = 1
        events[2] = [801, 20, 85, 1]
        with self.assertRaisesRegex(ValueError, "第一处"):
            measure()
        rows[16]["x"] = 90
        with self.assertRaisesRegex(ValueError, "向左"):
            measure()

    def test_rush_and_enemy_order(self):
        frames = [[t, 40] for t in range(40, 4000, 40)]
        rows = [
            dict(
                frame=i, t=t, level=3, hp=200, x=90 if i <= 6 else 490, state=72 if 6 <= i <= 12 else 1
            )
            for i, (t, _) in enumerate(frames, 1)
        ]
        events = [[201, 5, 85, 1], [801, 20, 85, 0]]
        fight = dict(spent=[[240, 6, 19, 72]], firstEnemy=1200)

        def measure():
            return rush_cast(rows, frames, events, dict(frame=5), fight, 100)

        result = measure()
        self.assertEqual(
            (result["delay"], result["shift"], result["distance"], result["enemy"]), (39, 79, 400, 999)
        )
        for early in (None, 210):
            fight["firstEnemy"] = early
            with self.assertRaisesRegex(ValueError, "顺序"):
                measure()
        fight["firstEnemy"] = 1200
        fight["spent"][0][2] = 18
        with self.assertRaisesRegex(ValueError, "动作和消耗"):
            measure()

    def test_early_and_warm_cast(self):
        frames = [[t, 40] for t in range(40, 6800, 40)]
        rows = [
            dict(frame=i, t=t, level=2, hp=200, state=72 if t in (840, 4240) else 1, enemies={})
            for i, (t, _) in enumerate(frames, 1)
        ]
        events = [[801, 20, 85, 1], [1401, 35, 85, 0]]
        stats = dict(hurt=[], hits=[], terminal=[], spent=[[840, 21, 19, 72], [4240, 106, 19, 72]])

        def measure():
            return first_cast(rows, frames, events, 20, stats, 100, 4200)

        self.assertEqual([x["delay"] for x in measure()], [39, 40])
        rows[5]["enemies"] = {11: (20, 1, 150, 60)}
        with self.assertRaisesRegex(ValueError, "交战"):
            measure()
        rows[5]["enemies"] = {}
        rows[39]["t"] -= 1
        with self.assertRaisesRegex(ValueError, "不完整"):
            measure()
        rows[39]["t"] += 1
        stats["spent"].pop()
        with self.assertRaisesRegex(ValueError, "两次"):
            measure()
