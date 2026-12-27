import unittest
from json import dumps, loads
from pathlib import Path
from unittest.mock import patch

from . import compare
from .compare import load, measurements, pair
from .summary import key_events


class TestPairs(unittest.TestCase):
    def test_pair_requires_own_reload(self):
        with (
            patch.object(Path, "glob", return_value=[Path("report")]),
            patch.object(compare, "read") as read,
        ):
            report = dict(
                ok=True,
                exit=0,
                workerExit=0,
                保护检查={"变化路径": [], "对比路径数": 256},
                mode="gear",
                sha256="a" * 64,
                game="game-" + "a" * 16 + ".swf",
                runs=[dict(kind="gear", session="run-" + "0" * 12)],
            )
            read.return_value = report
            with self.assertRaisesRegex(ValueError, "缺少重启"):
                load(["1234"])
            report["runs"].append(dict(kind="check", session="run-" + "1" * 12))
            with self.assertRaisesRegex(ValueError, "重启会话类型"):
                load(["1234"])
            report["runs"][-1].update(kind="gearReload", session=report["runs"][0]["session"])
            with self.assertRaisesRegex(ValueError, "重复"):
                load(["1234"])

    def test_equipment_after_restart(self):
        items = [[n, "gear-" + str(n)] for n in (200001001, 201001001, 210001001, 211001001)]
        rows = []
        live = [None, None]
        labels = ["start", *map(str, range(8)), "again", "reload"]
        for i, label in enumerate(labels):
            if 1 <= i <= 8:
                item = [0, 1, 2, 3, None, None, 0, 1][i - 1]
                live[(i - 1) % 2] = items[item] if item is not None else None
            bag = [x for x in items if x not in live]
            power = sum(x[0] for x in live if x)
            rows.append(
                dict(
                    label=label,
                    bag=True,
                    items=bag,
                    savedItems=bag,
                    live=live[:],
                    stored=live[:],
                    stats=[power],
                    equipmentBuffs=[],
                    buffs=[],
                    spirit=12,
                )
            )
        compare.gear_state(rows)
        for field, value in (
            ("stored", [None, None]),
            ("savedItems", []),
            ("stats", [0]),
            ("equipmentBuffs", [1]),
        ):
            with self.assertRaises(ValueError):
                compare.gear_state(rows[:-1] + [dict(rows[-1], **{field: value})])

    def test_upgrade_overlap_and_experience(self):
        frames = [[40, 40], [130, 90], [143, 13], [161, 18]]
        events = dict(rewards=[[40, 1, 6, 699, 5], [130, 2, 7, 23, 5]], terminal=[[120, 2]])
        data = {"work": ()}
        with patch.object(compare, "read", return_value=dict(level=7, diskExp=23)) as read:
            compare.upgrade_measurements(
                data, events, frames, Path("reload"), [[125, 125, 126, 132, 140, 147, 10]]
            )
            self.assertEqual((data["level"], data["three"], data["overlap"]), (90, 121, 5))
            read.return_value["diskExp"] = 0
            with self.assertRaisesRegex(ValueError, "重载经验"):
                compare.upgrade_measurements(data, events, frames, Path("reload"), [])

    def test_order(self):
        a = ("aa", "A", {})
        b = ("bb", "B", {})
        self.assertEqual(pair([a, b, b, a], "aa"), [(a, b), (a, b)])
        for runs in ([], [a, b, b], [a, a, b, b], [a, b, a, ("cc", "C", {})]):
            with self.assertRaises(ValueError):
                pair(runs, "aa")

    def test_invalid_report(self):
        path = Path("result")
        with patch.object(Path, "glob", return_value=[path]), patch.object(compare, "read") as read:
            for status, changed, code in ((False, [], 0), (True, ["play.json"], 0), (True, [], 1)):
                read.return_value = dict(
                    ok=status,
                    exit=code,
                    workerExit=0,
                    保护检查={"变化路径": changed, "对比路径数": 256},
                )
                with self.assertRaisesRegex(ValueError, "报告无效"):
                    load(["1234"])

    def test_unsampled_exit(self):
        with (
            patch.object(Path, "glob", return_value=[Path("result")]),
            patch.object(compare, "read") as read,
        ):
            for flag in ("exit", "workerExit"):
                read.return_value = dict(
                    ok=True, 保护检查={"变化路径": [], "对比路径数": 256}, **{flag: 0}
                )
                with self.assertRaisesRegex(ValueError, "报告无效"):
                    load(["1234"])

    def test_first_recomputed(self):
        frames = [[t, 40] for t in range(40, 6400, 40)]
        actors = [
            dict(
                frame=i,
                t=t,
                state=-1 if i < 30 else (1 if i < 32 else 2),
                hp=10 if i >= 30 else 0,
                x=90 + max(0, i - 32),
                level=3,
            )
            for i, (t, _) in enumerate(frames, 1)
            if i >= 3
        ]
        times = {11300: 100, 17100: 3850, 18400: 4100, 23200: 6100}
        obj = {"control": [[1200, 30, 1]]}
        keys = [[1201, 30, 68, 1], [1801, 45, 68, 0]]

        capture = compare.arrival(actors, obj["control"], frames, 100, 3)
        data = loads(
            dumps(
                dict(
                    kind="firstDense",
                    observations=dict(left=False, town=True),
                    arrival=capture,
                    firstMove=compare.first_move(actors, frames, keys, capture, 100),
                    combat=dict(levels=[3]),
                    cpu=5.2,
                    peakMiB=100,
                    entry=compare.metrics(frames, 100, 3850),
                    **{"return": compare.metrics(frames, 4100, 6100)},
                )
            )
        )

        def measure():
            return compare.first_measurements(data, actors, obj["control"], keys, frames, times, 600)

        out = measure()
        self.assertEqual((out["move"], out["shift"], out["clickToShift"]), (79, 119, 1220))
        data["firstMove"]["shift"] -= 1
        with self.assertRaisesRegex(ValueError, "位移"):
            measure()

    def test_recheck_skill_workload(self):
        frames = [[t, 40] for t in range(40, 4000, 40)]
        rows = [
            dict(
                frame=i,
                t=t,
                level=2,
                state=-1 if i < 5 else (72 if i == 6 else 1),
                hp=100,
                x=90 if i < 7 else 490,
                combo=0,
                mp=200 if i < 6 else 181,
                enemies={} if i < 30 else {8: (123, 30, 570, 10)},
            )
            for i, (t, _) in enumerate(frames, 1)
        ]
        raw = dict(control=[[200, 5, 1]], terminal=[])
        events = [[201, 5, 85, 1], [401, 10, 85, 0]]
        times = {11300: 40, 17100: 1950, 22500: 2100, 27600: 3900}
        arrived = compare.arrival(rows, raw["control"], frames, 40, 2)
        fight = dict(compare.combat(rows), enabled=200, terminal=[], peakLiving=1, firstEnemy=1200)
        dash = compare.rush_cast(rows, frames, events, arrived, fight, 40)
        data = dict(
            kind="rush",
            observations=dict(left=False, town=True),
            arrival=arrived,
            combat=fight,
            casts=[dash],
            cpu=6.0,
            peakMiB=500,
            entry=compare.metrics(frames, 40, 1950),
            **{"return": compare.metrics(frames, 2100, 3900)},
        )
        data = loads(dumps(data))

        def measure():
            compare.checked_combat(rows, raw, frames, data["combat"])
            return compare.first_measurements(data, rows, raw["control"], events, frames, times, 500)

        out = measure()
        self.assertEqual(
            (out["clickToCast"], out["cast"], out["enemy"], out["shift"]), (200, 39, 999, 79)
        )
        for key in ("firstEnemy", "peakLiving", "spent", "hurt", "terminal", "hits"):
            with self.subTest(key=key), patch.dict(data["combat"], {key: None}):
                with self.assertRaisesRegex(ValueError, key):
                    measure()
        with self.assertRaisesRegex(ValueError, "缺帧"):
            compare.checked_combat(rows[:12] + rows[13:], raw, frames, fight)
        data["casts"][0]["delay"] -= 1
        with self.assertRaisesRegex(ValueError, "实际技能"):
            measure()

    def test_two_casts_and_turn(self):
        frames = [[t, 40] for t in range(40, 6800, 40)]
        rows = [
            dict(
                frame=i,
                t=t,
                level=3,
                hp=200,
                x=90 if i < 5 else 25,
                state=-1 if i < 3 else (2 if 3 < i < 20 else (72 if i in (21, 106) else 1)),
                enemies={},
            )
            for i, (t, _) in enumerate(frames, 1)
        ]
        control = [[120, 3, 1]]
        keys = [[121, 3, 65, 1], [721, 18, 65, 0], [801, 20, 85, 1], [1001, 25, 85, 0]]
        times = {11300: 40, 17100: 3800, 19200: 4200, 22500: 5000, 27600: 6700}
        arrived = compare.arrival(rows, control, frames, 40, 3)
        turn = compare.left_turn(rows, frames, keys, arrived, control)
        fight = dict(
            levels=[3], hurt=[], hits=[], terminal=[], spent=[[840, 21, 19, 72], [4240, 106, 19, 72]]
        )
        data = dict(
            kind="castDense",
            observations=dict(left=False, town=True),
            arrival=arrived,
            turnInput=turn,
            combat=fight,
            casts=compare.first_cast(rows, frames, keys[2:], 20, fight, 40, 4200),
            cpu=6.0,
            peakMiB=500,
            entry=compare.metrics(frames, 40, 3800),
            **{"return": compare.metrics(frames, 5000, 6700)},
        )
        data = loads(dumps(data))

        def measure():
            return compare.first_measurements(data, rows, control, keys, frames, times, 500)

        out = measure()
        self.assertEqual((out["clickToCast"], out["cast"], out["warm"]), (800, 39, 40))
        with patch.dict(data["turnInput"], {"wait": 0}):
            with self.assertRaisesRegex(ValueError, "转身"):
                measure()
        data["casts"][1]["window"]["worst"] -= 1
        with self.assertRaisesRegex(ValueError, "实际技能"):
            measure()

    def test_keys(self):
        marks = [
            [1000, 0, [200, "key", "keyDown", 85], 0],
            [1060, 1, [260, "key", "keyUp", 85], 0],
            [1110, 2, [310, "key", "keyDown", 85], 0],
        ]
        events = [
            ("handKey", 1000, 1015, 85, 0),
            ("handKey", 1020, 1021, 74, 1),
            ("handKey", 1070, 1073, 85, 1),
            ("handKey", 1114, 1120, 85, 1),
        ]
        self.assertEqual(list(key_events(marks, events)), [(1000, 85, None), (1110, 85, (4, 6))])

    def test_probe(self):
        with (
            patch.object(Path, "exists", return_value=True),
            patch.object(compare, "read", return_value={"exit": 0}),
        ):
            with self.assertRaisesRegex(ValueError, "诊断版"):
                measurements({"exit": 0}, Path("session"))


if __name__ == "__main__":
    unittest.main()
