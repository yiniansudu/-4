"""Optional combat-only counters for the diagnostic build. Never loaded by run.py."""

import re

if __package__:
    from .diagnose import build, instrument
else:
    from diagnose import build, instrument


def combat(src):
    instrument(src, augment)


def augment(src, wrap, change):
    bench = "devlocal/BenchTrace"
    change(bench, "new Array(120000)", "new Array(500000)")
    change(
        bench,
        "      public static var pairs:int;",
        """      public static var pairs:int;
      public static var route:String;
      public static var narrow:int;
      public static var overlap:int;
      public static var pixels:int;
      public static var passed:int;
      public static var animFrame:int;
      public static var step:int;
      public static var timings:int;
      public static var callbacks:int;""",
    )
    # Label the exact call sites. Never request camps again just to infer a direction.
    battle = "viewers/container/BattleMapBase"
    source = (src / (battle + ".as")).read_text(encoding="utf-8")
    routes = set()
    for original in re.findall(r"Collide\.check\([^\n]+?\);", source):
        names = re.findall(r"(?:getCamp|_camp)([1-5])(Att|A)?", original)
        assert len(names) == 2
        route = ">".join(n + ("A" if att else "") for n, att in names)
        routes.add(route)
        change(battle, original, 'devlocal.BenchTrace.route="' + route + '"; ' + original)
    assert len(routes) == 36
    change(
        battle,
        "devlocal.BenchTrace.pairs=devlocal.BenchTrace.tests=",
        "devlocal.BenchTrace.step++; devlocal.BenchTrace.pairs=devlocal.BenchTrace.tests=",
    )

    collide = "com/game/engine/battle/Collide"
    change(
        collide,
        "         var _loc7_:int = 0;",
        """         var count1:int=param1.length;
         var count2:int=param2.length;
         var pairs:int=BenchTrace.pairs;
         var tests:int=BenchTrace.tests;
         var hits:int=BenchTrace.hits;
         BenchTrace.narrow=BenchTrace.overlap=BenchTrace.pixels=BenchTrace.passed=0;
         BenchTrace.timings=BenchTrace.callbacks=0;
         var _loc7_:int = 0;""",
    )
    change(
        collide,
        "                  _loc5_ = param2[_loc6_];",
        "                  devlocal.BenchTrace.pairs++; _loc5_ = param2[_loc6_];",
    )
    change(
        collide,
        "if(_loc4_.getCollidedWidth(_loc5_))",
        """BenchTrace.tests++;
                        BenchTrace.animFrame=-1;
                        var start:int=getTimer();
                        var passed:Boolean=_loc4_.getCollidedWidth(_loc5_);
                        BenchTrace.timings+=getTimer()-start;
                        if(passed)""",
    )
    change(
        collide,
        "_loc4_.collided(_loc4_,_loc5_);",
        """BenchTrace.hits++;
                           start=getTimer();
                           _loc4_.collided(_loc4_,_loc5_);""",
    )
    change(
        collide,
        "_loc5_.collided(_loc4_,_loc5_);",
        """_loc5_.collided(_loc4_,_loc5_);
                           BenchTrace.callbacks+=getTimer()-start;
                           BenchTrace.save("callback",start,[BenchTrace.step,BenchTrace.route,_loc7_,_loc6_,BenchTrace.animFrame]);""",
    )
    change(
        collide,
        "         remove(param2);",
        """         remove(param2);
         if(BenchTrace.pairs>pairs) {
            var initial:Array = [BenchTrace.step,BenchTrace.route,count1,count2];
            initial.push(BenchTrace.pairs-pairs,BenchTrace.tests-tests,BenchTrace.narrow,BenchTrace.overlap,
                         BenchTrace.pixels,BenchTrace.passed,BenchTrace.hits-hits,BenchTrace.timings,BenchTrace.callbacks);
            BenchTrace.save("route",flash.utils.getTimer(),initial);
         }""",
    )
    # Count the player implementation separately from other dispatch targets.
    player = "viewers/entitys/man/PlayerEntity"
    for before, after in [
        (
            "var _loc6_:Bitmap = getAttackBp();",
            "devlocal.BenchTrace.narrow++; var _loc6_:Bitmap = getAttackBp();",
        ),
        (
            "var _loc4_:Rectangle = _loc8_.intersection(_loc9_);",
            "devlocal.BenchTrace.overlap++; var _loc4_:Rectangle = _loc8_.intersection(_loc9_);",
        ),
        (
            "_loc2_ = _loc6_.bitmapData.hitTest(_loc5_,1,_loc7_.bitmapData,_loc3_,1);",
            """devlocal.BenchTrace.pixels++;
         _loc2_ = _loc6_.bitmapData.hitTest(_loc5_,1,_loc7_.bitmapData,_loc3_,1);
         if(_loc2_) BenchTrace.passed++;""",
        ),
        (
            "_ab.bitmapData = _loc1_.bd;",
            "devlocal.BenchTrace.animFrame=_loc3_; _ab.bitmapData = _loc1_.bd;",
        ),
    ]:
        change(player, before, after)
    # Reuse existing frame timers. Calling getTimer in every empty camp changed the workload.
    for target, needle, tag in [
        ("models/managers/BehaviorManager", "_AIs[_loc3_].execute(null);", "behavior"),
        ("models/managers/BuffModelManager", "updateBuff(_loc2_,param1);", "buff"),
    ]:
        change(
            target,
            "var perfStart:int=flash.utils.getTimer();",
            "var visits:int=0; var perfStart:int=flash.utils.getTimer();",
        )
        change(target, needle, "visits++; " + needle)
        change(target, f'save("{tag}",perfStart,null,0);', f'save("{tag}",perfStart,visits,0);')
    change(
        "models/managers/BuffModelManager",
        "_loc7_.splice(_loc9_,1);",
        'devlocal.BenchTrace.save("buffDelete",flash.utils.getTimer()); _loc7_.splice(_loc9_,1);',
    )
    buff = "models/managers/BuffModelManager"
    line = "_instBuffs[param1.entitieId].push(_loc13_);"
    path = src / (buff + ".as")
    source = path.read_text(encoding="utf-8")
    assert source.count(line) == 3
    path.write_bytes(source.replace(line, line + ' BenchTrace.save("buffInsert",getTimer());').encode())
    bag = "modules/backPack/BackPackModule"
    for method in (
        "setData",
        "setAttribute",
        "updateFight",
        "updateRoleDisplay",
        "changeEquip",
        "refreshEquip",
        "removePropAll",
        "createPropMessage",
        "createNumPageBar",
        "updateData",
    ):
        wrap(bag, method, tag="bag." + method)
    wrap(bag, "onNumTabBarHandler", "numTabIndex", "_loc4_ ? _loc4_.length : 0", tag="bag.page")
    wrap("models/vo/players/BagVO", "startSort", "_itemVos.length", tag="bag.sort")
    wrap("com/game/engine/animation/Juggler", "advanceTime", "_animatables.length", tag="juggler")
    wrap("viewers/entitys/man/SkillEntity", "advanceTime", "_effName", tag="skillTick")
    wrap("viewers/entitys/man/SkillEntity", "onHit", "_effName", tag="skillHit")


if __name__ == "__main__":
    build(combat)
