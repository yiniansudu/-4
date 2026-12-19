package viewers.container
{
   import com.greensock.TweenMax;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import viewers.component.Drag;
   import viewers.component.MovieClipButton;
   import viewers.component.ViewerBasic;
   
   public class TownMap extends ViewerBasic
   {
      
      private var _mcDict:Dictionary = new Dictionary();
      
      private var _btnDict:Dictionary = new Dictionary();
      
      private var _townId:int;
      
      private var _drag:Drag;
      
      public function TownMap(param1:int)
      {
         _townId = param1;
         this.mouseEnabled = false;
         super();
      }
      
      public function get btns() : Vector.<MovieClipButton>
      {
         return _btnDict[_townId];
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         EventManager.on("onDragEnd",this.onDragEnd);
         changeTown(_townId);
      }
      
      private function onDragEnd(param1:Point) : void
      {
      }
      
      public function getBtnByIndex(param1:int) : MovieClip
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:MovieClip = _mcDict[_townId];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.numChildren)
         {
            _loc3_ = _loc2_.getChildAt(_loc4_) as MovieClip;
            if(_loc3_)
            {
               if(_loc3_.name == "s" + param1)
               {
                  return _loc3_;
               }
            }
            _loc4_++;
         }
         return null;
      }
      
      public function changeTown(param1:int) : Boolean
      {
         var _loc2_:MovieClip = _mcDict[_townId];
         if(_loc2_)
         {
            this.removeChild(_loc2_);
         }
         if(_drag)
         {
            _drag.destroy();
         }
         _townId = param1;
         _loc2_ = _mcDict[_townId];
         if(_loc2_)
         {
            if(_loc2_.width > 940 && _loc2_["levels_container"])
            {
               _drag = new Drag(_loc2_["levels_container"]);
            }
            else if(_loc2_.height > 590 && _loc2_["levels_container"])
            {
               _drag = new Drag(_loc2_["levels_container"]);
            }
            addChild(_loc2_);
            _loc2_.alpha = 0;
            TweenMax.to(_loc2_,0.4,{"alpha":1});
            return false;
         }
         var _loc4_:Vector.<MovieClipButton> = new Vector.<MovieClipButton>();
         var _loc3_:Class = _ass.getClass("town" + _townId,"assets_SelectPLace");
         if(!_loc3_)
         {
            _townId = 1;
            _loc3_ = _ass.getClass("town" + _townId,"assets_SelectPLace");
         }
         _loc2_ = new _loc3_();
         addChild(_loc2_);
         _mcDict[_townId] = _loc2_;
         if(_loc2_.width > 940 && _loc2_["levels_container"])
         {
            _drag = new Drag(_loc2_["levels_container"]);
         }
         else if(_loc2_.height > 590 && _loc2_["levels_container"])
         {
            _drag = new Drag(_loc2_["levels_container"]);
         }
         this.addBtns(_loc2_,_loc4_);
         this.addBtns(_loc2_["levels_container"],_loc4_);
         _btnDict[_townId] = _loc4_.concat();
         _loc2_.alpha = 0;
         TweenMax.to(_loc2_,0.4,{"alpha":1});
         return true;
      }
      
      private function addBtns(param1:MovieClip, param2:Vector.<MovieClipButton>) : void
      {
         var _loc5_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:MovieClipButton = null;
         if(!param1)
         {
            return;
         }
         _loc5_ = 0;
         while(_loc5_ < param1.numChildren)
         {
            _loc4_ = param1.getChildAt(_loc5_) as MovieClip;
            if(!(_loc4_ && _loc4_.name == "levels_container"))
            {
               if(_loc4_ && _loc4_.name.indexOf("s") == 0)
               {
                  if(_loc4_.name == "s0")
                  {
                     _loc4_.visible = false;
                  }
                  else
                  {
                     _loc3_ = new MovieClipButton(_loc4_);
                     param2.push(_loc3_);
                  }
               }
               else if(_loc4_)
               {
                  _loc4_.mouseEnabled = _loc4_.mouseChildren = false;
               }
            }
            _loc5_++;
         }
      }
      
      public function updateTown(param1:MovieClipButton) : void
      {
         if(_drag)
         {
            if(param1)
            {
               var _loc2_:Rectangle = param1.display.getBounds(param1.display.parent);
               if(_loc2_.right > 940)
               {
                  _drag.setX(-(_loc2_.right - 940));
               }
               if(_loc2_.bottom + 80 > 590)
               {
                  _drag.setY(-(_loc2_.bottom + 80 - 590));
               }
            }
         }
      }
   }
}

