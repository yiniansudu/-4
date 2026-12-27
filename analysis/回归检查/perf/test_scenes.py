"""Exercise the command sequences without launching a game."""

import json
import subprocess
import unittest

from perf import cycles, scenes
from perf.encounters import WINDOWS


class ScriptTest(unittest.TestCase):
    def test_increasing_steps(self):
        for script in (
            scenes.burst,
            scenes.burstLong,
            scenes.battle_rest,
            scenes.field_capacity,
            scenes.equipped,
            scenes.fire,
            scenes.stagger,
            scenes.mall,
            lambda: scenes.cast(2),
            lambda: scenes.cast(2, True),
            lambda: scenes.cast(3, True),
            lambda: scenes.cast(3),
        ):
            steps = script()
            with self.subTest(script=script):
                self.assertTrue(all(x[0] < y[0] for x, y in zip(steps, steps[1:])))
                self.assertEqual(steps[-1][1:], ["exit"])

    def test_five_battles_repeat_existing_inputs(self):
        seq = scenes.battle_rest()
        source = [r for r in scenes.battle() if r[0] >= 11300 and r[1] in ("key", "perf", "click")]
        actions = [r for r in seq if r[0] >= 11300 and r[1] in ("key", "perf", "click")]
        self.assertEqual(actions, [[t + i * 54000, *args] for i in range(5) for t, *args in source])
        self.assertEqual(
            [t for t, cmd, *_ in seq if cmd == "checkpoint"], [64800 + i * 54000 for i in range(5)]
        )
        names = [r[2] for r in seq if r[1] == "exists" and r[0] >= 11300]
        self.assertEqual(len(names), len(set(names)))
        self.assertEqual(seq[-1], [281200, "exit"])

    def test_same_soak_loop(self):
        seq = scenes.cycles(cycles.COUNTS["soak"])
        shorter = scenes.cycles(cycles.COUNTS["endurance"])
        self.assertEqual(seq[: len(shorter) - 1], shorter[:-1])
        ticks = [x[0] for x in seq]
        self.assertEqual(ticks, sorted(set(ticks)))
        self.assertEqual(seq[-1], [11300 + 49 * 24500 + 24400, "exit"])
        self.assertLess(seq[-1][0] + 55000, 1700000)
        for offset, step in (
            (0, ["click", "s2"]),
            (8750, ["key", "keyDown", 85]),
            (9100, ["key", "keyUp", 85]),
            (11500, ["key", "keyUp", 13]),
            (16600, ["click", "btn_bb"]),
            (24000, ["checkpoint"]),
        ):
            observed = [t for t, *args in seq if args == step]
            self.assertEqual(observed, [11300 + 24500 * j + offset for j in range(50)])

    def test_fire_seed_and_keys(self):
        role = dict(
            charID=2001,
            fightSkills=[dict(type="attack", skillId=k) for k in (1101010, 1101020, 1101030)],
        )
        fixture = [dict(data=dict(p1=role))]
        scenes.fire_seed(fixture)
        self.assertEqual([s["skillId"] for s in role["fightSkills"]][-2:], [1101040, 1101050])
        with self.assertRaises(ValueError):
            scenes.fire_seed(fixture)
        actions = [row[:3] for row in scenes.fire() if row[-1] == 76]
        self.assertEqual(
            actions,
            [
                [19300, "key", "keyDown"],
                [19550, "key", "keyUp"],
                [26650, "key", "keyDown"],
                [26900, "key", "keyUp"],
            ],
        )

    def test_switch_before_fire_and_reload(self):
        for switch in (False, True):
            seq = scenes.kit_fire(switch)
            ticks = [r[0] for r in seq]
            self.assertEqual(ticks, sorted(set(ticks)))
            self.assertIn([11300, "click", "s3"], seq)
            early = [row for row in seq if row[1] in ("gear-off", "r3-wear")]
            self.assertEqual(len(early), 8 if switch else 0)
            delay = scenes.KIT_DELAY if switch else 0
            self.assertIn([40400 + delay, "gear-state", "worn"], seq)
            self.assertEqual(
                [row[0] - delay for row in seq if row[1:] == ["key", "keyDown", 76]], [19300, 26650]
            )
            self.assertEqual(seq[-1], [49500 + delay, "exit"])

    def test_equipped_observation_only(self):
        steps = scenes.equipped()
        i = steps.index([40400, "gear-state", "inBattle"])
        self.assertEqual(steps[i - 1][1:3], ["exists", "bag"])
        self.assertEqual(steps[i + 1][1:], ["key", "keyUp", 67])
        self.assertEqual(steps[:i] + steps[i + 1 :], scenes.battle())

    def test_turn_and_forward_input(self):
        for level in (2, 3):
            for forward in (False, True):
                steps = scenes.cast(level, forward)
                self.assertEqual(steps[3], [11500, "perf", True, level, 85 if forward else 65])
                self.assertEqual(
                    [s for s in steps if s[1] == "key" and s[-1] == 85],
                    [] if forward else scenes.key(19200, 85, 350),
                )
                self.assertEqual(steps[-1], [28300, "exit"])

    def test_extended_burst(self):
        short, long = scenes.burst(), scenes.burstLong()
        self.assertEqual(long[: len(short) - 4], short[:-4])
        self.assertEqual(len(long) - len(short), 100)
        self.assertEqual(long[-4:], [[t + 22500, *args] for t, *args in short[-4:]])
        for name, steps in (("burst", short), ("burstLong", long)):
            commands = [s for s in steps if s[1] == "pursue"]
            self.assertEqual((commands[0][0], commands[-1][0]), WINDOWS[name])
            self.assertTrue(all(s[2:] == [False, False] for s in commands[:-1]))
            self.assertTrue(all(b[0] - a[0] == 225 for a, b in zip(commands[:-2], commands[1:-1])))
            # Allow room for the other arguments within the Windows command line limit.
            arg = json.dumps(steps, separators=(",", ":"))
            self.assertLess(len(subprocess.list2cmdline([arg])), 31000)

    def test_capacity_in_battle(self):
        steps = scenes.field_capacity()
        changes = [s for s in steps if s[1] == "nth" and s[-2] in ("btn_next", "btn_prev")]
        self.assertEqual([s[-2] for s in changes], ["btn_next"] * 7 + ["btn_prev"] * 7)
        checks = [s for s in steps if s[1] == "bagpage" and s[2].startswith("step")]
        self.assertEqual(
            checks, [[s[0] + 200, "bagpage", "step" + str(i)] for i, s in enumerate(changes, 1)]
        )
        self.assertEqual([s[-1] for s in steps if s[1] == "r3-wear"], scenes.GEAR[:2])
        self.assertEqual([s[-1] for s in steps if s[1] == "key"], [67, 67, 13])
        self.assertEqual(
            [s for s in steps if s[1] == "gear-state"],
            [
                [t + scenes.FIELD_DELAY, *args]
                for t, *args in scenes.capacity()
                if args[0] == "gear-state"
            ],
        )
