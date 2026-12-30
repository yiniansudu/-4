"""Guard the pet formation icon key against async row-reuse races."""
from __future__ import annotations

import xml.etree.ElementTree as ET
import unittest
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[2]


class PetFormationIcons(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        config = PROJECT / "造梦西游4/config/Pet.xml"
        cls.pets = {}
        for record in ET.parse(config).getroot().findall("RECORD"):
            values = {node.tag: (node.text or "").strip() for node in record}
            if values.get("id") in {"2002030", "2002040"}:
                cls.pets[values["id"]] = values

    def test_fox_and_jjli_select_distinct_head_images(self):
        self.assertEqual(self.pets["2002030"]["petHeadIcon"], "2002030.png")
        self.assertEqual(self.pets["2002040"]["petHeadIcon"], "2002040.png")
        assets = PROJECT / "造梦西游4/assets/icon/petHeadIcon"
        self.assertNotEqual((assets / "2002030.png").read_bytes(),
                            (assets / "2002040.png").read_bytes())

    def test_async_callbacks_keep_the_requested_pet_key(self):
        for relative in (
            "analysis/AS3Project/src/modules/petNpcTrain/view/PetPkLayoutView.as",
            "analysis/AS3Project/src/modules/petPk/view/PetPkLayoutView.as",
            "analysis/AS3Project/src/modules/petEquipDrop/view/PEDLayoutView.as",
        ):
            source = (PROJECT / relative).read_text(encoding="utf-8-sig")
            with self.subTest(view=relative):
                self.assertIn("var requestedIcon:String = data.petHeadIcon;", source)
                self.assertIn("onCompleteFor(requestedIcon,rest[0] as AssetItem);", source)
                self.assertIn("PropList.dataPetHead[requestedIcon] = item.bitmap;", source)
                self.assertIn("if(data && data.petHeadIcon == requestedIcon)", source)
                self.assertIn("addIcon(requestedIcon);", source)


if __name__ == "__main__":
    unittest.main()
