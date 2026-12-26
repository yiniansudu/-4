"""Observe teardown and the next local service response in an isolated, disposable build."""

if __package__:
    from .diagnose import build, instrument
else:
    from diagnose import build, instrument


def returning(src):
    instrument(src, observe, only_extra=True)


def observe(src, wrap, change):
    for file, method, name in (
        ("controllers/GoToTownCmd", "execute", "town.command"),
        ("controllers/SyncDropCmd", "execute", "sync.command"),
        ("controllers/SyncDropCmd", "onSendComplete", "sync.receive"),
        ("models/managers/BattleModelManager", "getFinishCopyToServer", "battle.finish"),
        ("models/managers/BattleModelManager", "init", "battle.init"),
        ("models/managers/BuffModelManager", "clearAllBuff", "buff.clear"),
        ("models/managers/BuffSceneManager", "End", "buff.end"),
        ("com/game/net/AssetManager", "clearBattle", "battle.clear"),
        ("models/managers/DragonResourceManager", "disposeBattleUrl", "battle.dragon"),
        ("viewers/container/BattleMapMediator", "onRemove", "battle.remove"),
        ("viewers/container/BattleMapBase", "onSuperDestroy", "battle.destroy"),
        ("viewers/MainMediator", "showTown", "town.show"),
        ("models/managers/UserModelManager", "onStart", "user.start"),
    ):
        wrap(file, method, tag=name)
    wrap(
        "com/game/net/AssetItem",
        "destory",
        "leavingAsset",
        tag="destroy",
        prefix=" var leavingAsset:String=this.url;",
    )
    change(
        "com/game/net/AssetItem",
        "_loaderInfo.loader.unloadAndStop(true);",
        """var startUnload:int=flash.utils.getTimer();
            _loaderInfo.loader.unloadAndStop(true);
            devlocal.BenchTrace.save("unload",startUnload,leavingAsset);""",
    )
    wrap(
        "org/puremvc/as3/core/View",
        "notifyObservers",
        "param1.getName()",
        "_loc3_ ? _loc3_.length : 0",
        tag="notice",
        condition='param1.getName()=="nfGoToTown" || param1.getName()=="cmdGoToTown"',
    )
    change(
        "org/puremvc/as3/patterns/observer/Observer",
        "package org.puremvc.as3.patterns.observer\n{",
        "package org.puremvc.as3.patterns.observer\n{\n   import flash.utils.getQualifiedClassName;",
    )
    wrap(
        "org/puremvc/as3/patterns/observer/Observer",
        "notifyObserver",
        "getQualifiedClassName(context)",
        tag="receiver",
        condition='param1.getName()=="nfGoToTown"',
    )
    # The offline branch is asynchronous. Time the bodies, not the setTimeout scheduling call.
    for action, label in (
        ("response = LocalServerMethod.getReceive(requestvo);", "local"),
        ("handReceiveOnRequest(response);", "callback"),
        ("LocalHold.saveDataAll();", "save"),
    ):
        change(
            "controllers/RequestServerCmd",
            action,
            f"""var start{label}:int=flash.utils.getTimer();
                  {action}
                  devlocal.BenchTrace.save("service.{label}",start{label},requestvo.route);""",
        )


if __name__ == "__main__":
    build(returning)
