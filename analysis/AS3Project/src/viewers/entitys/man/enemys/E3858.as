package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.constants.GroupType;
   import models.vo.BodyUserData;
   import nape.callbacks.InteractionCallback;
   import nape.dynamics.Arbiter;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.MassMode;
   import nape.shape.Shape;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3858 extends MonsterEntity
   {
      
      private var _lifeTime:int;
      
      private var wall1:Body;
      
      private var shapeScale:Number = 2;
      
      public function E3858()
      {
         super();
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.userVo.canNotAddBuff = true;
         this.setLifeTime(this.userVo.configVo.param2.lifeTime || 10000);
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         this.properties = new ObjectVO();
         this.properties.properties = new Dictionary();
         wall1 = BattleMap.Ins.map.createItem(new Rectangle(this.position.x,this.position.y + 40,125,1),GroupType.WALL2,BodyType.KINEMATIC);
         wall1.align();
         var _loc2_:BodyUserData = new BodyUserData();
         _loc2_.group = GroupType.WALL2;
         wall1.userData.data = _loc2_;
         _loc2_.entity = this;
         wall1.mass = 0.1;
         wall1.massMode = MassMode.FIXED;
         wall1.shapes.at(0).filter.collisionMask = -1;
         wall1.shapes.at(0).scale(1,shapeScale);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Shape = null;
         if(deleted || isDie)
         {
            return;
         }
         if(wall1)
         {
            _loc2_ = wall1.shapes.at(0);
            if(_loc2_.bounds.height < 400)
            {
               shapeScale += 50;
               _loc2_.scale(1,shapeScale / _loc2_.bounds.height);
            }
            wall1.position.setxy(this.bodyPosition.x,this.bodyPosition.y + 80 - _loc2_.bounds.height / 2);
         }
         super.advanceTime(param1);
      }
      
      override public function collided(param1:ICollide, param2:ICollide) : void
      {
         var _loc3_:SkillEntity = null;
         super.collided(param1,param2);
         try
         {
            _loc3_ = param1 as SkillEntity;
            if(_loc3_ && _loc3_.body)
            {
               _loc3_.body.velocity.setxy(0,0);
               _loc3_.maxVelocity.setxy(0,0);
               _loc3_.canWalk = false;
            }
         }
         catch(error:Error)
         {
         }
      }
      
      override protected function onHurt() : void
      {
         super.onHurt();
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
      
      override public function destory() : void
      {
         if(wall1 && wall1.space)
         {
            wall1.space.bodies.remove(wall1);
            wall1 = null;
         }
         super.destory();
      }
   }
}

