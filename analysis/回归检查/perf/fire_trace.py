"""Observe the actual L key and the two successive effects of Wukong's fifth skill."""

if __package__:
    from .diagnose import build, instrument
    from .key_trace import observe
else:
    from diagnose import build, instrument
    from key_trace import observe


def extra(src, wrap, change):
    observe(src, wrap, change)
    wk = "viewers/entitys/man/WKEntity"
    wrap(wk, "skill5", "skillConfigVo.id", "int(currentActionState)", tag="fireStart")
    for i in (1, 2):
        name = f"_effect5_{i}"
        link = "effect5_1" if i == 1 else "effect51"
        line = (
            f'         {name} = addSKillEntity("{link}",_loc1_,this.position,false,this.userVo.campId);'
        )
        change(
            wk,
            line,
            line
            + f'\n         devlocal.BenchTrace.save("firePart{i}",flash.utils.getTimer(),_loc1_.id,_nowAnimation.currentFrame);',
        )
    last = "               _effect5_2 = null;\n               toIdle();"
    change(
        wk,
        last,
        '               devlocal.BenchTrace.save("fireEnd",flash.utils.getTimer(),_nowAnimation.currentFrame);\n'
        + last,
    )
    wrap(
        wk,
        "advanceTime",
        """[_nowAnimation.currentFrame,
                !_effect5_1 ? -1 : (_effect5_1.deleted ? -2 :
                     (_effect5_1.nowAnimation ? _effect5_1.nowAnimation.currentFrame : -3)),
                !_effect5_2 ? -1 : (_effect5_2.deleted ? -2 :
                     (_effect5_2.nowAnimation ? _effect5_2.nowAnimation.currentFrame : -3))]""",
        tag="fireTick",
        condition="_actionState == 75 && !deleted && !isDie",
    )


def trace(src):
    instrument(src, extra, only_extra=True)


if __name__ == "__main__":
    build(trace)
