package viewers.container.layers
{
   import com.game.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import viewers.component.AnimationMovieclip;
   import viewers.entitys.others.FlyItemEntity;
   
   public class TopLayer extends LayerBasic
   {
      
      private var _baojiContainer:Sprite;
      
      private var _bleedContainer:Sprite;
      
      private var _mask:Bitmap;
      
      private var _hit1:AnimationMovieclip;
      
      private var _hit2:AnimationMovieclip;
      
      public function TopLayer()
      {
         super();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         _baojiContainer = new Sprite();
         addChild(_baojiContainer);
         _bleedContainer = new Sprite();
         addChild(_bleedContainer);
      }
      
      public function get baojiContainer() : Sprite
      {
         return _baojiContainer;
      }
      
      public function get bleedContainer() : Sprite
      {
         return _bleedContainer;
      }
      
      public function fly(param1:FlyItemEntity, param2:Point) : void
      {
         param1.flyTo(param2);
         addChild(param1.display);
      }
      
      public function createMask() : void
      {
         var _loc1_:BitmapData = null;
         if(!_mask)
         {
            _loc1_ = new BitmapData(2,2,true,0);
            _mask = new Bitmap(_loc1_);
            _mask.width = 940;
            _mask.height = 590;
         }
         addChild(_mask);
      }
      
      public function removeMask() : void
      {
         if(_mask && this.contains(_mask))
         {
            this.removeChild(_mask);
         }
      }
      
      public function showHit(param1:UserVO) : void
      {
         var _loc2_:Class = null;
         if(!_hit1)
         {
            _loc2_ = AssetManager.getIns().getClass("mission","hitCombo");
            _hit1 = new AnimationMovieclip(_loc2_,false);
            _hit1.x = 940 - 300;
            _hit1.y = 150;
            _hit1.addEventListener("complete",onhit1C);
            addChild(_hit1);
         }
         if(param1.ps == 1 || param1.ps == 2)
         {
            BattleModelManager.getIns().updateHitCombo();
            updateHit(param1);
         }
      }
      
      protected function onhit1C(param1:Event) : void
      {
         _hit1 = null;
         BattleModelManager.getIns().hitCombo = 0;
      }
      
      private function updateHit(param1:UserVO) : void
      {
         var _loc3_:AnimationMovieclip = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc3_ = this["_hit1"];
         _loc3_.mc.gotoAndPlay(1);
         var _loc2_:int = BattleModelManager.getIns().hitCombo;
         _loc2_ = Math.min(_loc2_,9999);
         var _loc4_:Array = String(_loc2_).split("");
         _loc4_ = _loc4_.reverse();
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc3_.mc["m" + (_loc5_ + 1)].gotoAndStop(1);
            _loc3_.mc["m" + (_loc5_ + 1)].visible = false;
            _loc5_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_.mc["m" + (_loc6_ + 1)].visible = true;
            _loc3_.mc["m" + (_loc6_ + 1)].gotoAndStop(int(_loc4_[_loc6_]) + 1);
            _loc6_++;
         }
      }
   }
}

