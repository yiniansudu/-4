import unittest

from .check_frames import verify
from .check_timelines import PROJECT, audit, inspect, static_children, tags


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
        probes = [("keyProbe", 0, 0, str(i), 0) for i in range(6)]
        verify("battle", probes, True, False)
        with self.assertRaises(ValueError):
            verify("battle", probes, False, False)
        with self.assertRaises(ValueError):
            verify("battle", probes, True, True)
        with self.assertRaises(ValueError):
            verify("battle", probes + [("held", 0, 0, "idle", 0)], True, False)


if __name__ == "__main__":
    unittest.main()
