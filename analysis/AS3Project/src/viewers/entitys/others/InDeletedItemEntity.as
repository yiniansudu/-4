package viewers.entitys.others
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   import flash.geom.Rectangle;
   import models.constants.GroupType;
   import nape.callbacks.InteractionCallback;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import utils.Physics;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class InDeletedItemEntity extends BattleItemEntity
   {
      
      private var _oldCollidmask:int;
      
      private var _man:Entity;
      
      private var b2:Body;
      
      private var _delay:DelayedCall;
      
      public function InDeletedItemEntity()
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
               _man = param2.userData.data.entity;
               if(_delay)
               {
                  GameFrame.juggler.remove(_delay);
               }
               _delay = GameFrame.juggler.delayCall(onDie,properties.properties.dieTime);
               _standed = true;
            }
         }
      }
      
      override public function handEndOnFloor(param1:InteractionCallback) : void
      {
         super.handEndOnFloor(param1);
      }
      
      override protected function onDie() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Body = null;
         if(_standed == false)
         {
            return;
         }
         super.onDie();
         if(this.properties.properties.hasOwnProperty("canUseKey"))
         {
            if(this.properties.properties.canUseKey == "0")
            {
               RoleEntity(_man).canuseKey = false;
               _loc2_ = Physics.Ins.space.bodies.length - 1;
               while(_loc2_ >= 0)
               {
                  _loc1_ = Physics.Ins.space.bodies.at(_loc2_);
                  if(!(_loc1_.userData && _loc1_.userData.data.group == "ground"))
                  {
                     if(_loc1_.userData && _loc1_.userData.data.group == GroupType.SAND)
                     {
                     }
                  }
                  _loc2_--;
               }
            }
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(b2)
         {
            if(b2.space)
            {
               b2.space.bodies.remove(b2);
            }
         }
      }
      
      override protected function die() : void
      {
         super.die();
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
         b2 = BattleMap.Ins.map.createItem(new Rectangle(this.body.position.x,this.body.position.y + 4,this.body.bounds.width,this.body.bounds.height),"ground",BodyType.STATIC);
      }
      
      override public function setMaterial(param1:Number, param2:Number, param3:Number = -1) : void
      {
      }
   }
}

