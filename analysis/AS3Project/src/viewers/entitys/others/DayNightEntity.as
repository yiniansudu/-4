package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class DayNightEntity extends BattleItemEntity
   {
      
      private static const DAY:String = "day";
      
      private static const NIGHT:String = "night";
      
      private var whoStart:String;
      
      private var nightTime:Number;
      
      private var dayTime:Number;
      
      private var transTime:Number;
      
      private var _mask:Bitmap;
      
      private var _night:Boolean;
      
      private var _maskAlpha:Number = 0;
      
      private var _maskShape:Shape;
      
      private var _closed:Boolean;
      
      public function DayNightEntity()
      {
         super();
      }
      
      override protected function buildIdle() : void
      {
         var _loc1_:BitmapData = null;
         super.buildIdle();
         if(!BattleMap.Ins.night)
         {
            _loc1_ = new BitmapData(8000,700,true,4278190080);
            _mask = new Bitmap(_loc1_);
            BattleMap.Ins.toNight(_mask);
         }
         else
         {
            _mask = BattleMap.Ins.night as Bitmap;
         }
         _mask.alpha = 0;
      }
      
      override public function draw() : void
      {
         super.draw();
         dayTime = this.properties.properties.dayTime;
         nightTime = this.properties.properties.nightTime;
         whoStart = this.properties.properties.whoStart;
         transTime = this.properties.properties.transTime;
         transTime = 1 / (transTime / 1000 * 30);
      }
      
      override public function trigger(param1:Entity) : void
      {
         super.trigger(param1);
         if(whoStart == "night")
         {
            toNight();
         }
         else if(whoStart == "day")
         {
            toDay();
         }
         GameFrame.juggler.add(this);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_night)
         {
            _maskAlpha += transTime;
            if(_maskAlpha > 1)
            {
               _maskAlpha = 1;
            }
         }
         else
         {
            _maskAlpha -= transTime;
            if(_maskAlpha < 0)
            {
               _maskAlpha = 0;
            }
         }
         _mask.alpha = _maskAlpha;
         if(_nowMc)
         {
            _nowMc.gotoAndStop(_nowMc.currentFrame + 1);
         }
      }
      
      override public function close() : void
      {
         super.close();
         _closed = true;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         if(_mask)
         {
            BattleMap.Ins.toNight(null);
         }
      }
      
      private function toNight() : void
      {
         if(deleted || _closed)
         {
            return;
         }
         _mask.alpha = 0;
         _maskAlpha = 0;
         _night = true;
         BattleMap.Ins.toNight(_mask);
         playLink("idle1");
         GameFrame.juggler.delayCall(toDay,nightTime);
      }
      
      private function toDay() : void
      {
         if(deleted || _closed)
         {
            return;
         }
         _mask.alpha = 1;
         _maskAlpha = 1;
         _night = false;
         BattleMap.Ins.toNight(_mask);
         playLink("idle2");
         GameFrame.juggler.delayCall(toNight,dayTime);
      }
   }
}

