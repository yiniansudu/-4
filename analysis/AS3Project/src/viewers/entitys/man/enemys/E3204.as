package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3204 extends MonsterEntity
   {
      
      private var _wait:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3204()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 72 && _wait == false && _nowAnimation && _nowAnimation.currentFrame >= 5)
         {
            _nowAnimation.pause();
         }
         super.advanceTime(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState == 73)
         {
            goToDie();
            _display.visible = false;
            E3203(_parent).addSonByEff3();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      public function toContinueEffect2() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc1_:Vector2D = null;
         _wait = true;
         if(isDie || deleted)
         {
            return;
         }
         _nowAnimation.resume();
         if(_skillConfigVo2)
         {
            _loc2_ = this._parent.userVo.getHatredEntity();
            _loc3_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc2_)
            {
               _loc3_ = _loc2_.position.clone();
            }
            _loc1_ = this.position.subtract(_loc3_);
            _skillConfigVo2.shootSpeedX = Math.abs(_loc1_.x) / (_skillConfigVo2.shootTime / 1000) / 3;
         }
      }
      
      override public function changeTOAnimationByAc(param1:int) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         if(currentActionState == 73)
         {
            return;
         }
         _wait = false;
         super.changeTOAnimationByAc(param1);
         onAttacking();
         if(currentActionState == 71 || currentActionState == 72 || currentActionState == 73)
         {
            if(_nowAnimation)
            {
               _nowAnimation.loop = false;
            }
         }
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc1_:Vector2D = null;
         if(currentActionState == 72)
         {
            if(!_skillConfigVo2)
            {
               _skillConfigVo2 = skillConfigVo;
            }
            _loc2_ = this._parent.userVo.getHatredEntity();
            _loc3_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc2_)
            {
               _loc3_ = _loc2_.position.clone();
            }
            _loc1_ = this.position.subtract(_loc3_);
            _skillConfigVo2.shootSpeedX = Math.abs(_loc1_.x) / (_skillConfigVo2.shootTime / 1000) / 3;
         }
         super.onBeginSkil();
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
      }
      
      override public function canCollide() : Boolean
      {
         return false;
      }
      
      override public function getCollidedWidth(param1:ICollide) : Boolean
      {
         return false;
      }
      
      override public function collided(param1:ICollide, param2:ICollide) : void
      {
         super.collided(param1,param2);
      }
      
      override protected function onHurt() : void
      {
      }
      
      override public function setToDie() : void
      {
         if(this.userVo.hp <= 0)
         {
         }
         super.setToDie();
      }
      
      override public function floow(param1:Entity) : void
      {
         if(this._body)
         {
            this._body.position.setxy(param1.body.position.x,param1.body.position.y);
         }
         this.updateDirection(param1.direction);
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         var _loc2_:int = currentActionState;
         super.updateAnimation(param1);
         if(currentActionState == 1 && _loc2_ != 1)
         {
            trace(currentActionState);
            trace(currentActionState);
         }
      }
   }
}

