"""Measure two 2001 clips with every original image rendered. Diagnostic build only."""

if __package__:
    from .diagnose import build, instrument
    from .raster_trace import observe
else:
    from diagnose import build, instrument
    from raster_trace import observe


def extra(src, wrap, change):
    observe(src, wrap, change)
    path = "com/game/engine/utils/BitmapUtils"
    change(
        path,
        "var perfDraws:int=0;",
        """var perfDraws:int=0;
         var observeGoku:Boolean=param1.name=="effect5_1_manid=2001" || param1.name=="effect5_manid=2001";
         if(observeGoku) repeats=null;
         var kids:Array=observeGoku?[]:null;
         var other:MovieClip;
         var view:flash.display.DisplayObject;
         var wStart:int;
         var earlier:int;
         var childCount:int;
         var jx:int;
         var cmp:Object;
         var prevImg:BitmapData;
         var image:BitmapData;""",
    )
    change(
        path,
        "_loc14_.draw(_loc24_,_loc10_);",
        """if(observeGoku) {
                  var layout:Array=[];
                  var refs:Array=[];
                  earlier=1;
                  childCount=param1.numChildren;
                  if(childCount!=kids.length) earlier=0;
                  for(jx=0;jx<childCount;jx++) {
                     view=param1.getChildAt(jx);
                     other=view as MovieClip;
                     if(view!==kids[jx]) earlier=0;
                     refs.push(view);
                     layout.push(other ? other.currentFrame : -1,other ? other.totalFrames : -1,other ? int(other.isPlaying) : -1);
                  }
                  kids=refs;
                  devlocal.BenchTrace.save("layout",perfStart,[param1.currentFrame,layout],earlier);
                  wStart=flash.utils.getTimer();
               }
               _loc14_.draw(_loc24_,_loc10_);
               if(observeGoku)devlocal.BenchTrace.save("gokuDraw",wStart,[_loc22_.x,_loc22_.y,_loc22_.width,_loc22_.height],param1.currentFrame);""",
    )
    change(
        path,
        "_loc23_ = clearSameKeyFrame(_loc23_);",
        """if(observeGoku) {
               for(jx=1;jx<_loc23_.length;jx++){
                  prevImg=_loc23_[jx-1];
                  image=_loc23_[jx];
                  cmp=prevImg.compare(image);
                  devlocal.BenchTrace.save("gokuSame",perfStart,jx+1,(typeof cmp=="number" && cmp==0)?1:0);
                  if(cmp is BitmapData) BitmapData(cmp).dispose();
               }
               devlocal.BenchTrace.save("gokuEnd",perfStart,param1.name,_loc23_.length);
            }
            _loc23_ = clearSameKeyFrame(_loc23_);""",
    )


def diag(src):
    instrument(src, extra, only_extra=True)


if __name__ == "__main__":
    build(diag)
