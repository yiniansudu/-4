"""Observe delivery and the existing input lock without evaluating gameplay predicates twice."""

if __package__:
    from .diagnose import build, instrument
else:
    from diagnose import build, instrument


def keys(src):
    instrument(src, observe, only_extra=True)


def observe(src, wrap, change):
    role = "viewers/entitys/man/RoleEntity"
    wrap(role, "handKey", "param1", "param2")
    wrap(role, "onKeyDown", "param1", "int(currentActionState)", tag="roleDown")
    block = """if(canManipulate == false && !((param1 == 87 || param1 == 38) && _inGateWay))
         {
            if(param1 != 32 && param1 != 96 && (param1 != 72 && param1 != 103))
            {
               return;
            }
         }"""
    change(
        role,
        block,
        block.replace(
            "return;",
            'devlocal.BenchTrace.save("locked",flash.utils.getTimer(),param1,int(currentActionState)); return;',
        ),
    )
    wrap(
        "models/vo/UserVO",
        "updateHP",
        "this.charID",
        "int(this.hp-perfHp)",
        condition="this.hp != perfHp",
        prefix=" var perfHp:Number=this.hp;",
    )


if __name__ == "__main__":
    build(keys)
