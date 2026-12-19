package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.geom.Point;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class LightEntity extends BattleItemEntity
   {
      
      private static const DAY:String = "day";
      
      private static const NIGHT:String = "night";
      
      private var _mask2:Shape;
      
      private var _lightTime:Number;
      
      private var _bd1:BitmapData;
      
      private var _lightMask:BitmapData;
      
      public function LightEntity()
      {
         super();
      }
      
      override protected function buildIdle() : void
      {
         super.buildIdle();
         var _loc1_:Class = _at.loaderInfo.applicationDomain.getDefinition("light") as Class;
         _lightMask = new _loc1_();
      }
      
      override public function draw() : void
      {
         super.draw();
         _lightTime = this.properties.properties.lightTime;
         _mask2 = new Shape();
         _mask2.graphics.beginFill(16777215);
         _mask2.graphics.drawCircle(0,0,200);
         _mask2.graphics.endFill();
         var _loc1_:Point = this.display.parent.globalToLocal(this.display.localToGlobal(new Point()));
         _mask2.x = _loc1_.x;
         _mask2.y = _loc1_.y;
      }
      
      override public function trigger(param1:Entity) : void
      {
         super.trigger(param1);
         Show();
      }
      
      public function Show() : void
      {
         _actionState = 41;
         updateAnimation();
         Bitmap(BattleMap.Ins.night).bitmapData.copyPixels(_lightMask,_lightMask.rect,new Point(this.position.x - _lightMask.width / 2,this.position.y - _lightMask.height / 2 - 100));
         GameFrame.juggler.delayCall(Hide,_lightTime);
      }
      
      public function Hide() : void
      {
         var _loc1_:BitmapData = null;
         _actionState = 1;
         updateAnimation();
         if(Bitmap(BattleMap.Ins.night))
         {
            _loc1_ = _lightMask.clone();
            _loc1_.fillRect(_loc1_.rect,4278190080);
            Bitmap(BattleMap.Ins.night).bitmapData.copyPixels(_loc1_,_loc1_.rect,new Point(this.position.x - _loc1_.width / 2,this.position.y - _loc1_.height / 2 - 100));
         }
      }
   }
}

