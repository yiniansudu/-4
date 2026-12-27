"""Diagnose a real drop, level change and role refresh. Modify the disposable build only."""

if __package__:
    from .diagnose import build, instrument
else:
    from diagnose import build, instrument


def level(src):
    instrument(src, augment, only_extra=True)


def augment(src, wrap, change):
    wrap("controllers/battle/EntityDeadCmd", "execute", tag="dead")
    wrap("controllers/battle/DropItemCmd", "execute", tag="drop")
    wrap("models/managers/UserModelManager", "addExp", "param1")
    wrap(
        "models/vo/UserVO",
        "updateExp",
        "this.charID",
        "this.level-beforeLevel",
        prefix=" var beforeLevel:int=this.level;",
    )
    wrap("models/vo/UserVO", "refreshRole", "this.charID", "this.level")
    wrap("models/vo/players/Equipment", "reUpdateRoleProperty", "_itemVos.length")
    wrap("models/managers/BuffModelManager", "removeEntityBuffs", "param1")
    for method in ("clear", "clearSuit", "StartByUpLevel", "addSuitAttribute"):
        wrap("models/managers/BuffSceneManager", method, tag="scene." + method)
    for view in ("RoleInfoViewer", "BottomBarViewer"):
        wrap("viewers/container/uis/" + view, "update", tag="hud." + view)
    # Observe only the notifications involved in level, health, equipment and buff changes.
    wrap(
        "org/puremvc/as3/core/View",
        "notifyObservers",
        "param1.getName()",
        "_loc3_ ? _loc3_.length : 0",
        tag="levelNotice",
        condition=" || ".join(
            'param1.getName()=="' + name + '"'
            for name in (
                "nfPlayerInfoChange",
                "NF_ROLE_LEVEL_UPDATE",
                "NF_UPDATE_BUFF_SCENE",
                "nfAddBuff",
                "nfDelBuff",
            )
        ),
    )
    change(
        "models/vo/UserVO",
        "protectedData.build(this.cloneToObject());\n            updateHP(this.hpMax,false);",
        """var beginBuild:int=flash.utils.getTimer();
            protectedData.build(this.cloneToObject());
            devlocal.BenchTrace.save("levelSnapshot",beginBuild,this.charID,this.level);
            updateHP(this.hpMax,false);""",
    )


def observe(src, wrap, change):
    augment(src, wrap, change)
    wrap("com/game/engine/core/GameFrame", "onEnterFrame", "name", tag="frameHandler")
    wrap("com/game/engine/core/GameFrame", "__enterFrame", "name", "int(param1)", tag="logicalStep")
    wrap("com/game/engine/animation/Juggler", "advanceTime", "_animatables.length", tag="juggler")
    wrap("viewers/container/SWBattleMap", "onEnter", tag="battleTick")
    wrap("utils/Physics", "step", tag="physics")
    wrap("viewers/container/BattleMapBase", "checkCollide", tag="collision")


def loop(src):
    instrument(src, observe, only_extra=True)


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--loop", action="store_true", help="另计实际帧回调、逻辑步和碰撞")
    args = parser.parse_args()
    build(loop if args.loop else level)
