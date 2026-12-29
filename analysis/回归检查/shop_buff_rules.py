from __future__ import annotations
import json
import sys
import uuid
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import run
from extra_checks import healthy

ITEM_ID = 169100001
SHOP_ID = 6025
OLD_LIMIT = 40


def seed_shop(seed):
    data = seed[0]["data"]
    data["petArenaCoin"] = 50000
    data["weekBuyGoodsNum"] = [{"itemId": ITEM_ID, "num": OLD_LIMIT}]


def main():
    with run.run_lock():
        before = run.protected_paths()
        launcher = run.prepare()
        game, digest = run.copy_build(launcher, "explore")
        name = run.profile(seed_shop)
        steps = run.BASE + [[11400, "notify", "CMD_CREATE_SHOP", 6],
                            [13300, "r3-shop", "catalog", ITEM_ID, True, "ShopPetView"],
                            run.state(14500, "after-ui", [ITEM_ID])]
        steps.extend([[15000 + index * 200, "shop-buy", f"buy{index:02d}", SHOP_ID]
                      for index in range(OLD_LIMIT)])
        finish = 15000 + OLD_LIMIT * 200
        steps += [run.state(finish + 300, "purchased", [ITEM_ID]), [finish + 1000, "exit"]]
        shop_session = run.native(game, name, steps)
        reload_session = run.native(game, name,
            run.BASE + [run.state(12400, "reload", [ITEM_ID]), [13200, "exit"]])

        buff_name = run.profile()
        buff_session = run.native(game, buff_name,
            run.BASE + [[12600, "buff-rules", "rules"], [13400, "exit"]])
        buff_reload_session = run.native(game, buff_name,
            run.BASE + [[12800, "buff-reload", "reload"], [13800, "exit"]])
        healthy(shop_session)
        healthy(reload_session)
        healthy(buff_session)
        healthy(buff_reload_session)
        catalog = run.get_obs(shop_session, "catalog")
        row = next(row for row in catalog["goods"] if row[1] == ITEM_ID)
        assert row[0] == 6025 and row[7:9] == [-1, -1], row
        assert catalog["button"] == "btn_gm" and catalog["limitText"] == "", catalog
        replies = [run.load(shop_session / f"obs-buy{i:02d}-reply.json")
                   for i in range(OLD_LIMIT)]
        assert all(reply["code"] == 200 for reply in replies), replies
        after_ui = run.get_state(shop_session, "after-ui")
        assert run.count(after_ui, ITEM_ID) == (1, 1), after_ui
        final = run.get_state(shop_session, "purchased")
        reload = run.get_state(reload_session, "reload")
        buff = run.get_obs(buff_session, "rules")
        buff_reload = run.get_obs(buff_reload_session, "reload")
        assert run.count(final, ITEM_ID) == (1, OLD_LIMIT + 1), final
        assert (final["petArenaCoin"], final["diskPetArenaCoin"]) == (49700, 37700), final
        assert run.count(reload, ITEM_ID) == (OLD_LIMIT + 1, OLD_LIMIT + 1), reload
        assert (reload["petArenaCoin"], reload["diskPetArenaCoin"]) == (37700, 37700), reload
        assert buff["initial"] == [3, 10000, 9900103], buff
        assert buff["town"] == [3, 10000], buff
        assert buff["map"] == [3, 7500], buff
        assert buff["savedMap"] == [7500, 5000, 3], buff
        assert buff["exitMap"] == [3, 7500, 7500, 5000], buff
        assert buff["shortRefresh"] == [3, 7500], buff
        assert buff["longRefresh"] == [3, 12000], buff
        assert buff["differentBuffs"][0] == 3 and buff["differentBuffs"][1] != buff["differentBuffs"][2], buff
        assert buff["special98001"] == 500000, buff
        assert (buff_reload["loaded"] >= 3 and buff_reload["remaining"] == 12000 and
                buff_reload["afterTownWait"] == 12000 and buff_reload["special"] == 500000 and
                buff_reload["specialAfterTownWait"] == 500000), buff_reload
        after = run.protected_paths()
        changed = [p for p in before.keys() | after.keys() if before.get(p) != after.get(p)]
        assert not changed, changed
        result = {
            "构建": game, "SHA256": digest,
            "斗宠商店": {"商品ID": ITEM_ID, "原配置周限购": OLD_LIMIT,
                         "购买成功次数": len(replies) + 1, "扣除斗宠积分": 12300,
                         "购买后的当前进程库存": run.count(final, ITEM_ID),
                         "库存重启后": run.count(reload, ITEM_ID),
                         "剩余斗宠积分": reload["petArenaCoin"],
                         "限购文字": catalog["limitText"],
                         "会话": [shop_session.name, reload_session.name]},
            "Buff计时": buff, "重登持久化": buff_reload,
            "会话": [buff_session.name, buff_reload_session.name],
            "保护路径变化": changed,
        }
        out = run.SANDBOX / "reports" / f"shop-buff-rules-{uuid.uuid4().hex[:8]}.json"
        run.dump(out, result)
        print(json.dumps(result, ensure_ascii=False, indent=2))
        print(f"证据文件：{out}")


if __name__ == "__main__":
    main()
