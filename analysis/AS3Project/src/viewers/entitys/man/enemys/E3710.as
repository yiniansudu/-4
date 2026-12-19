package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import models.vo.BuffVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3710 extends MonsterEntity
   {
      
      private var _speeded:Boolean;
      
      private var _seekPosX:Number = 0;
      
      private var _seekPosY:Number = 0;
      
      public function E3710()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.shapes.at(0).filter.collisionMask = 0;
         param1.shapes.at(1).filter.collisionMask = 0;
         param1.userData.data.collisionMask = 0;
         toWalk();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(skillConfigVo)
         {
            skillConfigVo.nowCD -= param1;
         }
         if(currentActionState == 1)
         {
            toWalk();
         }
         super.advanceTime(param1);
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
         if(this.nowAnimation && currentActionState == 71)
         {
            this.nowAnimation.loop = true;
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function walkTo(param1:Number, param2:Number) : void
      {
         _seekPosX = param1;
         _seekPosY = param2;
      }
      
      override protected function buildIdle() : void
      {
         if(deleted)
         {
            return;
         }
         toWalk();
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param1.config.type == 21)
         {
            _speeded = true;
         }
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.type == 21)
         {
            _speeded = false;
            toWalk();
         }
      }
      
      override protected function onBeginSkil() : void
      {
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         var _loc2_:Vector2D = new Vector2D(_seekPosX,_seekPosY);
         _loc2_ = _loc2_.subtract(this.position);
         _loc2_.normalize();
         _loc2_ = _loc2_.multiply(this._walkX_accelerationMax);
         var _loc3_:Number = _loc2_.x;
         var _loc4_:Number = _loc2_.y;
         if(getIsAttacking() && currentActionState == 41)
         {
            _loc3_ = _loc4_ = 0;
         }
         _body.velocity.setxy(_loc3_,_loc4_);
      }
      
      override public function updateBodyVelocityNow(param1:Vec2) : void
      {
         super.updateBodyVelocityNow(param1);
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         return true;
      }
      
      override public function toWalk() : void
      {
         if(deleted || isDie)
         {
            return;
         }
         if(_body && this.isReadyCanAI)
         {
            _isAttack = false;
            setMaterial(0,0);
            walk();
         }
      }
      
      override public function getAttacking() : Boolean
      {
         return false;
      }
      
      override public function setToDie() : void
      {
         if(_isDie)
         {
            return;
         }
         setMaterial(100,100);
         die();
         ApplicationFacade.getInstance().sendNotification("cmdStageClear");
         oldsetToDie();
      }
      
      protected function oldsetToDie() : void
      {
         super.setToDie();
      }
      
      override public function toIdle() : void
      {
         if(_isDie)
         {
            return;
         }
         toWalk();
      }
      
      override protected function onDieAfterVel() : void
      {
         super.onDieAfterVel();
      }
      
      override protected function hide(param1:Number) : void
      {
         _tweeHide = TweenMax.to(_display,param1,{
            "alpha":0,
            "onComplete":destory,
            "delay":2
         });
      }
   }
}

