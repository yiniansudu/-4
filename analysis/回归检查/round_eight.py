"""Eighth-round targeted checks for pickup initialization and failed image loads."""
import json
import sys
import xml.etree.ElementTree as ET

import run


def exercise(launcher=None):
    launcher = launcher or run.prepare()
    game, digest = run.copy_build(launcher, "explore")
    # This is the actual four-generals route, not the unrelated generic drop
    # sample used by the earlier icon-failure check.
    expected_bosses = {
        "2036": ("赤鲤巢穴", "3301", "1097,1164", "211121001"),
        "2037": ("黄尝巢穴", "3303", "1099,1164", "214121001"),
        "2038": ("白鳝巢穴", "3304", "1101,1164", "212121001"),
        "2043": ("乌鲳巢穴", "3313;3315", "1111,1164;-1", "213121001"),
    }
    config_dir = run.APP / "config"
    drop_rows = {r.findtext("id"): r for r in ET.parse(config_dir / "Drop.xml").getroot().findall("RECORD")}
    equip_rows = {r.findtext("id"): r for r in ET.parse(config_dir / "Equipment.xml").getroot().findall("RECORD")}
    prop_rows = {r.findtext("id"): r for r in ET.parse(config_dir / "Prop.xml").getroot().findall("RECORD")}
    resource_rows = {r.findtext("resourcesId"): r for r in ET.parse(config_dir / "Resource.xml").getroot().findall("RECORD")}
    boss_rows = {}
    for filename in ("Dungeon.xml", "Dungeon-new.xml"):
        records = {r.findtext("id"): r for r in ET.parse(config_dir / filename).getroot().findall("RECORD")}
        for dungeon_id, expected in expected_bosses.items():
            row = records[dungeon_id]
            actual = (row.findtext("name"), row.findtext("monsterID"), row.findtext("dropId"))
            if actual != expected[:3]:
                raise AssertionError({"file": filename, "dungeon": dungeon_id, "actual": actual})
            boss_rows[filename + ":" + dungeon_id] = {"name": actual[0], "monster": actual[1], "drop": actual[2]}

    resource_manifest = []
    for dungeon_id, (name, monster_ids, full_drop_ids, equip_id) in expected_bosses.items():
        drop_id = full_drop_ids.split(",")[0]
        drop = drop_rows[drop_id]
        equip_candidates = [drop.findtext("equ" + str(i)) for i in range(1, 8)]
        if set(equip_candidates) != {equip_id} or drop.findtext("equProbability") != "0.3333" or drop.findtext("equMaxNum") != "1":
            raise AssertionError({"drop": drop_id, "equipCandidates": equip_candidates})
        equip = equip_rows[equip_id]
        resource = resource_rows[equip.findtext("resourceId")]
        battle_icon = (resource.findtext("battle") or "").strip()
        icon_path = run.APP / "assets" / "icon" / "prop" / battle_icon
        if not battle_icon or not icon_path.is_file():
            raise AssertionError({"boss": name, "equip": equip_id, "battleIcon": battle_icon, "exists": icon_path.is_file()})
        resource_manifest.append({"boss": name, "monster": monster_ids, "dropId": drop_id,
                                  "equipId": equip_id, "equipName": equip.findtext("name"),
                                  "probability": drop.findtext("equProbability"),
                                  "maxCount": drop.findtext("equMaxNum"),
                                  "battleIcon": battle_icon, "iconBytes": icon_path.stat().st_size})

    linglong = prop_rows["178100001"]
    linglong_resource = resource_rows[linglong.findtext("resourceId")]
    scale_icon = (linglong_resource.findtext("normal") or "").strip()
    scale_path = run.APP / "assets" / "icon" / "prop" / scale_icon
    scale_drop = drop_rows["1164"]
    if (not scale_icon or not scale_path.is_file() or scale_drop.findtext("itemId") != "178100001"
            or scale_drop.findtext("itemProbability") != "0.5" or scale_drop.findtext("itemMaxNum") != "1"):
        raise AssertionError({"prop": "178100001", "icon": scale_icon, "exists": scale_path.is_file(),
                              "dropItem": scale_drop.findtext("itemId"),
                              "probability": scale_drop.findtext("itemProbability"),
                              "max": scale_drop.findtext("itemMaxNum")})
    resource_manifest.append({"bosses": "四将军共用掉落", "dropId": "1164", "itemId": "178100001",
                              "itemName": linglong.findtext("name"), "probability": drop_rows["1164"].findtext("itemProbability"),
                              "normalIcon": scale_icon, "iconBytes": scale_path.stat().st_size})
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
        equip_lines = [line for line in events.splitlines() if "R8_EQUIP_CAPACITY " in line]
        equip_ok = (len(equip_lines) == 1 and
                    equip_lines[0].split("R8_EQUIP_CAPACITY ", 1)[-1].startswith("500 ") and
                    equip_lines[0].endswith(" false"))
        if run.load(session / "process.json").get("exit") != 0 or expected not in events or not equip_ok:
            raise AssertionError({"size": size, "expected": expected,
                                  "equip_capacity": equip_lines, "events": events[-2500:]})
        capacity_evidence[str(size)] = {"session": str(session), "expected": expected,
                                        "equip_capacity": equip_lines[0]}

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
        failure_evidence = {"version": game, "sha256": digest,
                          "session": str(session), "exit": status,
                          "bosses": boss_rows, "water_drop_resources": resource_manifest,
                          "capacity": capacity_evidence,
                          "decode_failure": "retried, skipped failed bundle resource, and completed bundle",
                          "drop_failure": "loading placeholder replaced by static marker",
                          "result": result}
    finally:
        invalid.unlink(missing_ok=True)
        pet_icon.write_bytes(original_pet_icon)

    water_profile = run.profile()
    water_session = run.native(game, water_profile, run.BASE + [
        [11200, "r8-water-drops"], [24500, "shot"], [34000, "exit"]])
    water_events = (water_session / "events.log").read_text("utf-8", errors="replace")
    expected_runtime = {
        "red-carp": "89x86", "yellow-eel": "89x86", "white-eel": "89x86",
        "black-bream": "89x86", "linglong-scale": "50x50",
    }
    runtime_evidence = {}
    for sample, size in expected_runtime.items():
        matching = [line for line in water_events.splitlines() if "R8_WATER_DROP " + sample + " " in line]
        if len(matching) != 1 or "bitmap " + size not in matching[0]:
            raise AssertionError({"sample": sample, "expected": size, "events": matching,
                                  "tail": water_events[-5000:]})
        runtime_evidence[sample] = matching[0]
    if run.load(water_session / "process.json").get("exit") != 0 or not run.result_ok(water_session):
        raise AssertionError({"session": str(water_session), "events": water_events[-5000:]})
    return {"capacity_and_failure": failure_evidence, "water_drop_runtime": runtime_evidence,
            "sessions": [failure_evidence["session"], str(water_session)]}


if __name__ == "__main__":
    print(json.dumps(exercise(), ensure_ascii=False))
