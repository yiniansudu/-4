"""Measure resource and MovieClip work per batch, with no per-pixel or per-frame timer."""

if __package__:
    from .diagnose import build, instrument
else:
    from diagnose import build, instrument


def raster(src):
    instrument(src, observe, only_extra=True)


def observe(src, wrap, change):
    bitmap = "com/game/engine/utils/BitmapUtils"
    still = "com/game/engine/utils/StillFrames"
    man = "models/managers/ManResourceManager"
    wrap("controllers/GoInBattleCmd", "onLoadC1", tag="entry")
    wrap(man, "buildResourceByMan", "param2 ? param2.url : null", "param1", tag="resource")
    wrap(man, "buildResourceByRole", "param1", "param2", tag="role")
    wrap(man, "buildRemain", "param2 ? param2.url : null", "param3", tag="remain")
    if (src / (still + ".as")).is_file():
        wrap(still, "forAsset", "item.url", tag="assetKey")
    wrap(bitmap, "clearSameKeyFrame", "param1.length", tag="dedup")
    wrap(
        bitmap,
        "drawMcToBitmapdatas",
        "param1.name",
        "param1.totalFrames",
        tag="raster",
        prefix=" var perfDraws:int=0; var perfPixels:Number=0;",
    )
    change(
        bitmap,
        "var _loc11_:Object = {};",
        'devlocal.BenchTrace.save("bounds",perfStart); var _loc11_:Object = {};',
    )
    change(
        bitmap,
        "_loc14_.draw(_loc24_,_loc10_);",
        """_loc14_.draw(_loc24_,_loc10_);
               ++perfDraws;
               perfPixels+=_loc22_.width*_loc22_.height;""",
    )
    change(
        bitmap,
        "return [_loc23_,_loc25_];",
        """devlocal.BenchTrace.save("work",perfStart,perfDraws,perfPixels<=2147483647?int(perfPixels):-1);
         return [_loc23_,_loc25_];""",
    )


if __name__ == "__main__":
    build(raster)
