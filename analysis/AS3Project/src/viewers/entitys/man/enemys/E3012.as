package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.ManResourceManager;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.enemys.skills.DropAxeEntity;
   
   public class E3012 extends MonsterEntity
   {
      
      private var flyAxe:DropAxeEntity;
      
      private var _removed:Boolean;
      
      public function E3012()
      {
         super();
      }
      
      public function get removed() : Boolean
      {
         return _removed;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         _body.gravMass = 0;
         _body.shapes.at(0).filter.collisionMask = 0;
         _body.shapes.at(1).filter.collisionMask = 0;
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
         _nowAnimation.loop = true;
         skillConfigVo.back = true;
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
      }
      
      override public function toDie() : void
      {
         clearShoot();
         if(_actionState != 100)
         {
            _actionState = 100;
            updateAnimation();
            _nowAnimation.loop = false;
         }
         BehaviorManager.getIns().removeAIByEntity(this.userVo.entitieId);
         onDie();
         super.destory();
      }
      
      override public function destory() : void
      {
         super.destory();
         if(flyAxe)
         {
            flyAxe.destory();
         }
         flyAxe = null;
      }
      
      override protected function checkInput() : void
      {
         var _loc1_:Vec2 = null;
         if(_body)
         {
            _loc1_ = _body.velocity.copy();
            updateKeyVelocity(_loc1_);
            updateBodyVelocity(_loc1_);
         }
      }
      
      override protected function onDie() : void
      {
         super.onDie();
         var _loc1_:Vector2D = this.position.clone();
         flyAxe = new DropAxeEntity("dead");
         flyAxe.setAssets(ManResourceManager.getIns().getResourceByManId(this.userVo.charID));
         flyAxe.start(_loc1_);
         BattleMap.Ins.addChild1(flyAxe.display);
         GameFrame.juggler.delayCall(remove,20000);
      }
      
      private function remove() : void
      {
         BehaviorManager.getIns().removeAIByEntity(userVo.entitieId);
         BattleModelManager.getIns().removeEntityByUid(Id,true);
         _removed = true;
      }
   }
}

