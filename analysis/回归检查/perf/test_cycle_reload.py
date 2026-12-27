import copy
import json
import unittest

from perf import cycle_reload as cr


class CycleReloadTests(unittest.TestCase):
    def setUp(self):
        role = dict.fromkeys(
            ("fightSkills", "equipments", "fashions", "atk", "phyDef", "magRes", "hpMax", "mpMax"), 1
        )
        role.update(charID=2001, level=8, experience=527)
        self.head = dict(p1=role, spirit=45650, copyHistory=[], equipsBag={}, itemsBag={})
        self.state = dict(level=8, diskExp=527, diskSpirit=45650, spirit=45650)

    def test_anonymous(self):
        name = "new-abcdef012345"
        line = "[17] start " + name
        self.assertEqual(cr.anonymous_slot(line + "\r\n"), name)
        for text in (line + "a", line + "\n" + line, "[17] start ../" + name, "[17] start play"):
            with self.assertRaises(ValueError):
                cr.anonymous_slot(text)

    def test_version(self):
        data = dict(sha256="A", fixture="one", probeSource={})
        source = dict(data, mode="soak", runs=[{}])
        cr.same_environment(source, data)
        for row in (
            dict(mode="battle"),
            dict(runs=[{}, {}]),
            dict(sha256="B"),
            dict(fixture="two"),
            dict(probeSource={"a": "b"}),
        ):
            with self.assertRaises(ValueError):
                cr.same_environment(dict(source, **row), data)

    def test_backup(self):
        def encoded(**values):
            return json.dumps([dict(data=dict(self.head, **values))]).encode()

        a, b = encoded(logoutTime=1), encoded(logoutTime=22)
        rewards = [[0, 1, 6, 407], [234, 2, 8, 527]]
        cr.check_save(b, a, [len(a), len(b)], rewards)
        with self.assertRaises(ValueError):
            cr.check_save(b, a, [len(b), len(a)], rewards)
        other = encoded(spirit=5)
        with self.assertRaisesRegex(ValueError, "备份"):
            cr.check_save(b, other, [len(other), len(b)], rewards)
        with self.assertRaisesRegex(ValueError, "经验"):
            cr.check_save(b, a, [len(a), len(b)], rewards[:1])

    def test_restart(self):
        cr.verify_loaded(self.head, copy.deepcopy(self.head), self.state)
        for field in self.state:
            with self.assertRaises(ValueError):
                cr.verify_loaded(self.head, self.head, dict(self.state, **{field: 0}))
        for group in ("copyHistory", "equipsBag", "itemsBag"):
            with self.assertRaises(ValueError):
                cr.verify_loaded(self.head, dict(self.head, **{group: None}), self.state)
        for field in self.head["p1"]:
            changed = copy.deepcopy(self.head)
            changed["p1"][field] = -1
            with self.assertRaises(ValueError):
                cr.verify_loaded(self.head, changed, self.state)
