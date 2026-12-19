package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class DragonItemEntity extends DestroyItemEntity
   {
      
      private var att:MovieClip;
      
      private var _speedy:Number = 15.4;
      
      private var _shootTime:int = 500;
      
      private var _triggerEntity:Entity;
      
      private var _closed:Boolean;
      
      private var _zhuMask:BitmapData;
      
      public function DragonItemEntity()
      {
         super();
      }
      
      override protected function buildIdle() : void
      {
         super.buildIdle();
         GameFrame.juggler.delayCall(checkNight,1000);
         var _loc1_:Class = _at.loaderInfo.applicationDomain.getDefinition("zhu") as Class;
         _zhuMask = new _loc1_();
      }
      
      private function checkNight() : void
      {
         if(BattleMap.Ins.night)
         {
            Bitmap(BattleMap.Ins.night).bitmapData.copyPixels(_zhuMask,_zhuMask.rect,new Point(this.position.x - _zhuMask.width / 2,this.position.y - _zhuMask.height / 2 - 26));
         }
         else
         {
            GameFrame.juggler.delayCall(checkNight,1000);
         }
      }
      
      override protected function onDie() : void
      {
         super.onDie();
         var _loc1_:Class = _at.loaderInfo.applicationDomain.getDefinition("attack1_1") as Class;
         _shootTime = 500;
         att = new _loc1_();
         att.x = this.position.x;
         att.y = this.position.y;
         BattleMap.Ins.addChild1(att);
         GameFrame.juggler.add(this);
      }
      
      override public function close() : void
      {
         super.close();
         _closed = true;
      }
      
      override public function canCollide() : Boolean
      {
         if(_closed)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Entity = null;
         super.advanceTime(param1);
         att.y += _speedy;
         _shootTime -= param1;
         if(_shootTime <= 0)
         {
            GameFrame.juggler.remove(this);
            if(att.parent && att.parent.contains(att))
            {
               att.parent.removeChild(att);
            }
            if(properties.properties.hasOwnProperty("dtrigger") && _closed == false)
            {
               _loc3_ = int(properties.properties.dtrigger);
               _loc2_ = BattleMap.Ins.map.findEntityByTriggerID(_loc3_);
               if(_triggerEntity)
               {
                  _loc2_ = _triggerEntity;
               }
               if(_loc2_)
               {
                  _triggerEntity = _loc2_;
                  _loc2_.trigger(this);
               }
            }
         }
      }
      
      override protected function onRevive() : void
      {
         super.onRevive();
         checkNight();
      }
   }
}

