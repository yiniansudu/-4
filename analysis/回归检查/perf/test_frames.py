import unittest

from .check_frames import verify
from .check_timelines import PROJECT, audit, inspect, tags


class FrameGuardTests(unittest.TestCase):
    def test_known_assets(self):
        audit(PROJECT, PROJECT / "analysis/AS3Project/src/com/game/engine/utils/StillFrames.as")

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
        self.assertNotEqual(inspect(flip(first))[1], key)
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
