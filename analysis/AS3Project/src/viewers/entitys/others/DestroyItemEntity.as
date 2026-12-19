package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import flash.events.Event;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   
   public class DestroyItemEntity extends BattleItemEntity
   {
      
      private var _oldCollidmask:int;
      
      public function DestroyItemEntity()
      {
         super();
      }
      
      override protected function standInFloor(param1:Body, param2:Body) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         super.standInFloor(param1,param2);
         if(this.properties.properties.hasOwnProperty("collisionMask"))
         {
            _loc3_ = this.properties.properties.collisionMask;
            _loc4_ = _loc3_.split("|");
            if(_loc4_.indexOf(ManEntity(param2.userData.data.entity).userVo.type) >= 0)
            {
               GameFrame.juggler.delayCall(onDie,properties.properties.dieTime);
            }
         }
         else
         {
            GameFrame.juggler.delayCall(onDie,properties.properties.dieTime);
         }
      }
      
      override protected function onDie() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Entity = null;
         if(properties.properties.hasOwnProperty("delayRevive"))
         {
            if(this.body)
            {
               this.body.shapes.at(0).filter.collisionMask = 0;
            }
            GameFrame.juggler.delayCall(onRevive,properties.properties.delayRevive);
            _actionState = 100;
            updateAnimation();
            _loc3_ = 0;
            while(_loc3_ > this.display.numChildren)
            {
               if(this.display.getChildAt(_loc3_).name == "hurteff")
               {
                  _display.setChildIndex(this.display.getChildAt(_loc3_),this.display.numChildren - 1);
                  break;
               }
               _loc3_++;
            }
            reSetHurtNum();
            if(_nowMc)
            {
               _nowMc.addEventListener("enterFrame",one2);
            }
            if(properties.properties.hasOwnProperty("trigger"))
            {
               _loc2_ = int(properties.properties.trigger);
               _loc1_ = BattleMap.Ins.map.findEntityByTriggerID(_loc2_);
               if(_loc1_)
               {
                  _loc1_.trigger(this);
               }
            }
            return;
         }
         super.onDie();
      }
      
      override protected function die() : void
      {
         super.die();
         if(_nowMc)
         {
            _nowMc.addEventListener("enterFrame",one);
         }
      }
      
      protected function one(param1:Event) : void
      {
         if(_nowMc.currentFrame >= _nowMc.totalFrames)
         {
            _nowMc.removeEventListener("enterFrame",one);
            destory();
         }
      }
      
      protected function one2(param1:Event) : void
      {
         if(_nowMc.currentFrame >= _nowMc.totalFrames)
         {
            _nowMc.removeEventListener("enterFrame",one);
            _nowMc.stop();
         }
      }
      
      protected function onRevive() : void
      {
         _actionState = 1;
         updateAnimation();
         if(this.userVo)
         {
            this.userVo.updateHP(this.userVo.hpMax,false);
         }
         if(this.body)
         {
            this.body.shapes.at(0).filter.collisionMask = this._oldCollidmask;
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         _oldCollidmask = this.body.shapes.at(0).filter.collisionMask;
      }
   }
}

