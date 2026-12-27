"""Eighth-round targeted checks for pickup initialization and failed image loads."""
import json
import sys
import xml.etree.ElementTree as ET

import run


def main():
    launcher = run.prepare()
    game, digest = run.copy_build(launcher, "explore")
    prop_ids = [int(row.findtext("id")) for row in ET.parse(
        run.APP / "config" / "Prop.xml").getroot().findall("RECORD")]
    if len(prop_ids) < 500:
        raise RuntimeError("隔离配置中的有效道具 ID 少于 500")

    capacity_evidence = {}
    for size in (499, 500):
        def seed_capacity(data):
            data[0]["data"]["itemsBag"]["items"] = [
                {"id": item_id, "count": 1} for item_id in prop_ids[:size]]
        profile = run.profile(seed_capacity)
        session = run.native(game, profile,
                             run.BASE + [[11200, "r8-capacity"], [13200, "exit"]])
        events = (session / "events.log").read_text("utf-8", errors="replace")
        expected = f"R8_ITEM_CAPACITY 500 {size} {'true' if size == 500 else 'false'}"
        if run.load(session / "process.json").get("exit") != 0 or expected not in events:
            raise AssertionError({"size": size, "expected": expected,
                                  "events": events[-2500:]})
        capacity_evidence[str(size)] = {"session": str(session), "expected": expected}

    profile = run.profile()
    invalid = run.APP / "assets" / "icon" / "prop" / "r8-invalid.png"
    pet_icon = run.APP / "assets" / "icon" / "prop" / "180400001V1.png"
    original_pet_icon = pet_icon.read_bytes()
    invalid.write_bytes(b"not a PNG; exercise LoaderInfo.IO_ERROR recovery")
    pet_icon.write_bytes(b"not a PNG; exercise DropEntity failure rendering")
    try:
        steps = run.BASE + [
            [11200, "r8-capacity"],
            [12000, "r8-asset-error"],
            [19000, "r8-drop-error"],
            [24500, "shot"],
            [31000, "exit"],
        ]
        session = run.native(game, profile, steps)
        status = run.load(session / "process.json").get("exit")
        events = (session / "events.log").read_text("utf-8", errors="replace")
        result = run.result_ok(session)
        decode_ok = "REAL_BUNDLE_FAIL assets/icon/prop/r8-invalid.png" in events and "R8_BUNDLE_COMPLETE" in events
        marker_ok = "R8_DROP_ERROR_MARKER 2" in events
        if status != 0 or not result or not decode_ok or not marker_ok:
            raise AssertionError({"exit": status, "result": result,
                                  "decode_ok": decode_ok,
                                  "marker_ok": marker_ok,
                                  "events": events[-4000:]})
        print(json.dumps({"version": game, "sha256": digest,
                          "session": str(session), "exit": status,
                          "capacity": capacity_evidence,
                          "decode_failure": "retried, skipped failed bundle resource, and completed bundle",
                          "drop_failure": "loading placeholder replaced by static marker",
                          "result": result}, ensure_ascii=False))
    finally:
        invalid.unlink(missing_ok=True)
        pet_icon.write_bytes(original_pet_icon)


if __name__ == "__main__":
    main()
