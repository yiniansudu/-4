"""Static consistency and source-contract checks for pet equipment challenges."""
from __future__ import annotations

import json
import re
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CONFIG = ROOT / "造梦西游4" / "config"
SRC = ROOT / "analysis" / "AS3Project" / "src"


def records(name: str) -> dict[int, ET.Element]:
    root = ET.parse(CONFIG / name).getroot()
    return {int(row.findtext("id", "0")): row for row in root.iter("RECORD")}


def check() -> dict:
    npc = records("PetNpc.xml")
    dungeon = records("Dungeon.xml")
    rewards = records("Reward.xml")
    monsters = records("Monster.xml")
    pets = records("Pet.xml")
    props = records("Prop.xml")
    entries = []
    for npc_id in range(2102, 2106):
        row = npc[npc_id]
        dungeon_id = int(row.findtext("dungeonId", "0"))
        reward_id = int(row.findtext("rewardId", "0"))
        reward = rewards[reward_id]
        reward_items = [int(x) for x in reward.findtext("itemId", "").split(";") if x]
        level = dungeon[dungeon_id]
        assert int(level.findtext("dungeonProp", "0")) == 143300002
        assert int(row.findtext("dungeonProp", "0")) == 143300002
        assert reward_items
        icon = ROOT / "造梦西游4" / "assets" / "icon" / "npc" / row.findtext("iconId", "")
        assert icon.is_file() and icon.stat().st_size > 0, icon
        lineup = []
        for monster_id in row.findtext("monsterId", "").split(";")[0].split(","):
            monster = monsters[int(monster_id)]
            pet_id = int(monster.findtext("petId", "0"))
            pet = pets[pet_id]
            pet_icon = ROOT / "造梦西游4" / "assets" / "icon" / "petHeadIcon" / pet.findtext("petHeadIcon", "")
            assert pet_icon.is_file() and pet_icon.stat().st_size > 0, pet_icon
            lineup.append({"monster": int(monster_id), "pet": pet_id,
                           "pet_name": pet.findtext("name"), "icon": str(pet_icon.relative_to(ROOT))})
        entries.append({"npc": npc_id, "name": row.findtext("name"), "dungeon": dungeon_id,
                        "ticket": 143300002, "reward": reward_id, "reward_items": reward_items,
                        "npc_icon": str(icon.relative_to(ROOT)), "first_lineup": lineup})

    pet_drop = records("PetEquipDrop.xml")
    material_maps = []
    for row in pet_drop.values():
        dungeon_id = int(row.findtext("dungeonId", "0"))
        expected = int(row.findtext("itemId", "0"))
        level = dungeon[dungeon_id]
        found = []
        for drop_id in re.findall(r"\d+", level.findtext("dropId", "")):
            drop = records("Drop.xml").get(int(drop_id))
            if drop and expected in [int(x) for x in drop.findtext("itemId", "").split(";") if x.isdigit()]:
                found.append(int(drop_id))
        assert found, {"dungeon": dungeon_id, "expected": expected}
        prop = props[expected]
        material_maps.append({"dungeon": dungeon_id, "material": expected,
                              "name": prop.findtext("name"), "drop_records": found})

    request_source = (SRC / "controllers" / "RequestServerCmd.as").read_text("utf-8")
    service_source = (SRC / "controllers" / "OfflinePetTraining.as").read_text("utf-8")
    gameover_source = (SRC / "modules" / "gameover" / "GameOverMediator.as").read_text("utf-8")
    assert 'OfflinePetTraining.finishEntry(requestvo,response,petTicketBefore)' in request_source
    assert 'OfflinePetTraining.claim(requestvo.param)' in request_source
    assert '"rewardData":petTrainReward' in gameover_source
    assert "LocalServerEquipHandler.addItem(TICKET_ID,-1)" in service_source
    assert "save.itemsBag.items.push({id:int(pendingItem.id),count:int(pendingItem.count)})" in service_source
    assert "requiredSlots > emptySlots" in service_source
    assert "return {code:200,items:items,showTips:true}" in service_source

    icon_pair = {}
    for pet_id in (2002030, 2002040):
        pet = pets[pet_id]
        icon_pair[pet.findtext("name")] = {
            "id": pet_id,
            "head_icon": pet.findtext("petHeadIcon"),
            "resource_id": pet.findtext("resourcesId"),
        }
        assert (ROOT / "造梦西游4" / "assets" / "icon" / "petHeadIcon" /
                pet.findtext("petHeadIcon", "")).is_file()

    return {"npc_challenges": entries, "material_challenges": material_maps,
            "pet_icon_pair": icon_pair,
            "source_contract": {"ticket_debit": True, "victory_reward_claim": True}}


if __name__ == "__main__":
    print(json.dumps(check(), ensure_ascii=False, indent=2))
