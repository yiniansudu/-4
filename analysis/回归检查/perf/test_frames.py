import unittest

from .check_frames import expected_assets, expected_clips, same_build, verify
from .check_timelines import (
    EFFECTS,
    PROJECT,
    ROLE,
    audit,
    inspect,
    static_children,
    tags,
)


class FrameGuardTests(unittest.TestCase):
    def test_known_assets(self):
        audit(PROJECT, PROJECT / "analysis/AS3Project/src/com/game/engine/utils/StillFrames.as")

    def test_static_children(self):
        def tag(number, data=b""):
            return ((number << 6) | len(data)).to_bytes(2, "little") + data

        def clip(sid, frames, *commands):
            return (
                39,
                sid.to_bytes(2, "little")
                + frames.to_bytes(2, "little")
                + b"".join(commands)
                + frames * tag(1)
                + tag(0),
            )

        place = tag(26, bytes([2, 1, 0, 2, 0]))
        inner = tag(70, bytes([2, 0, 1, 0, 3, 0]))
        table = {1: clip(1, 3, place), 2: clip(2, 1, inner), 3: (83, b"")}
        static_children(1, table)
        for unsafe in (
            clip(2, 2, inner),
            clip(2, 1, place),
            clip(2, 1, tag(12)),
            clip(2, 1, tag(26, bytes([0x80, 1, 0]))),
            clip(2, 1, tag(70, bytes([2, 8, 1, 0, 3, 0]))),
            clip(2, 1, tag(26, bytes([2, 1, 0, 4, 0]))),
        ):
            with self.assertRaises(ValueError):
                static_children(1, {**table, 2: unsafe})

    def test_role_key_scope(self):
        import zlib

        raw = (PROJECT / "造梦西游4/assets/man" / (ROLE + ".swf")).read_bytes()
        block = raw if raw.startswith(b"FWS") else b"FWS" + raw[3:8] + zlib.decompress(raw[8:])
        original = inspect(block)[1]
        key = inspect(block, vectors=True)[1]
        self.assertNotEqual(original, key)
        parts = list(tags(block, 12 + (5 + 4 * (block[8] >> 3) + 7) // 8))

        def flip(index):
            return block[:index] + bytes([block[index] ^ 0x80]) + block[index + 1 :]

        for kind in (2, 22, 32, 83):
            pos = next(i for tag, data, i, _ in parts if tag == kind and len(data) > 5)
            self.assertNotEqual(key, inspect(flip(pos + 1), vectors=True)[1])
            self.assertEqual(key, inspect(flip(pos + 4), vectors=True)[1])
            self.assertNotEqual(original, inspect(flip(pos + 4))[1])

        abc = next(i for tag, _, i, _ in parts if tag == 82)
        self.assertNotEqual(key, inspect(flip(abc + 12), vectors=True)[1])
        for sid, *_ in EFFECTS.values():
            body, start = next(
                (data, i)
                for tag, data, i, _ in parts
                if tag == 39 and int.from_bytes(data[:2], "little") == sid
            )
            place = next(i for tag, data, i, _ in tags(body, 4) if tag in (26, 70) and len(data) > 5)
            self.assertNotEqual(key, inspect(flip(start + place + 3), vectors=True)[1])

    def test_asset_change(self):
        # Keep the header, tag length and end marker. A bitmap payload byte can change
        # without invalidating the structure key. Header, IDs and timeline are included.
        import zlib

        raw = (PROJECT / "造梦西游4/assets/man/3001/1.swf").read_bytes()
        block = raw if raw.startswith(b"FWS") else b"FWS" + raw[3:8] + zlib.decompress(raw[8:])
        size, key, clips = inspect(block)
        first = next(
            start
            for kind, data, start, _ in tags(block, 12 + (5 + 4 * (block[8] >> 3) + 7) // 8)
            if kind in (35, 36) and len(data) > 8
        )

        def flip(index):
            return block[:index] + bytes([block[index] ^ 1]) + block[index + 1 :]

        self.assertEqual(inspect(flip(first + 8)), (size, key, clips))
        self.assertNotEqual(inspect(flip(first + 1))[1], key)
        # Flipping the low byte creates a duplicate symbol ID in this particular asset.
        with self.assertRaises(AssertionError):
            inspect(flip(first))
        with self.assertRaises((AssertionError, ValueError)):
            inspect(block[:-1])

    def test_must_exercise_path(self):
        # A clean game with no events, a diagnostic with no coverage and a trace
        # containing even one wrong pixel must never pass the render check.
        for events in ([], [("held", 1, 1, "idle", 1)], [("mismatch", 1, 1, "pixel", 0)]):
            with self.assertRaises(ValueError):
                verify("battle", events, False, False)
        probes = [("keyProbe", 0, 0, url, 0) for url in expected_assets("battle").elements()]
        verify("battle", probes, True, False)
        with self.assertRaisesRegex(ValueError, "回退检查"):
            verify("battle", probes + probes[:1], True, False)
        with self.assertRaises(ValueError):
            verify("battle", probes, False, False)
        with self.assertRaises(ValueError):
            verify("battle", probes, True, True)
        with self.assertRaises(ValueError):
            verify("battle", probes + [("held", 0, 0, "idle", 0)], True, False)

    def test_incomplete_rejections(self):
        for mode, count in (("battle", 562), ("dense", 419)):
            probes = [("keyProbe", 0, 0, url, 0) for url in expected_assets(mode).elements()]
            rows = [("rejected", 0, 0, None, 0)] * count
            verify(mode, probes + rows, True, True)
            for bad in (rows[1:], rows + rows[:1]):
                with self.assertRaises(ValueError):
                    verify(mode, probes + bad, True, True)

    def test_guarded_build(self):
        report = dict(sha256="a" * 64, game="game-" + "a" * 16 + ".swf")
        self.assertEqual(same_build(report, None), report["sha256"])
        with self.assertRaises(ValueError):
            same_build(report, "b" * 64)
        with self.assertRaises(ValueError):
            same_build(dict(report, game="game-" + "c" * 16 + ".swf"), None)

    def test_worn(self):
        rows = [("guardTry", 0, 0, "effect5_1", 105)]
        for (name, length, marks), copies in expected_clips("dense", False, worn=True).items():
            for _ in range(copies):
                rows.extend(("held", 0, 0, name, i) for i in marks)
                rows.append(("clip", 0, 0, name, length))
        self.assertEqual(verify("dense", rows, False, False, worn=True)[1], 743)
        with self.assertRaisesRegex(ValueError, "部件数"):
            verify("dense", rows + [("guardTry", 0, 0, "effect5", 15)], False, False, worn=True)
        with self.assertRaises(ValueError):
            verify("dense", rows[:-1], False, False, worn=True)

    def test_same_number_wrong_position(self):
        # Equal totals can hide substituting a different image or a different held frame.
        for stale in (False, True):
            records = [("guardTry", 0, 0, name, 15 * effect[2]) for name, effect in EFFECTS.items()]
            if stale:
                records.extend(("guardStop", 0, 0, name, 3) for name in EFFECTS)
            for (name, length, marks), copies in expected_clips("battle", stale).items():
                for _ in range(copies):
                    records.extend(("held", 0, 0, name, i) for i in marks)
                    records.append(("clip", 0, 0, name, length))
            verify("battle", records, False, False, stale)
            with self.assertRaisesRegex(ValueError, "部件数"):
                verify("battle", records[1:], False, False, stale)
            edge = next(i for i, r in enumerate(records) if r[0] == "held")
            clip, position = records[edge][3:]
            for name, i in ((clip, position + 1), ("other", position)):
                wrong = records.copy()
                wrong[edge] = ("held", 0, 0, name, i)
                with self.assertRaises(ValueError):
                    verify("battle", wrong, False, False, stale)
            with self.assertRaises(ValueError):
                verify("battle", records, False, False, not stale)
            with self.assertRaises(ValueError):
                verify("battle", records + [("held", 0, 0, clip, 1)], False, False, stale)

    def test_role_keeps_animated_children_out_of_static_table(self):
        raw = (PROJECT / "造梦西游4/assets/man" / (ROLE + ".swf")).read_bytes()
        for name in EFFECTS:
            with self.assertRaisesRegex(ValueError, "子图可能有独立动画"):
                inspect(raw, (name,))

    def test_wrong_asset_same_count(self):
        events = [("keyProbe", 0, 0, url, 0) for url in expected_assets("dense").elements()]
        events[0] = ("keyProbe", 0, 0, "assets/man/0/x.swf", 0)
        with self.assertRaisesRegex(ValueError, "回退检查"):
            verify("dense", events, True, False)


if __name__ == "__main__":
    unittest.main()
