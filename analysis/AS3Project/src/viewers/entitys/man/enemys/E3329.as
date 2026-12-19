package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3329 extends MonsterEntity
   {
      
      private var _eff4:Array = [0,0,0,0];
      
      private var _effect3_1:SkillEntity;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function E3329()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(!(_nowAnimation && _actionState == 71))
         {
            if(!(_nowAnimation && _actionState == 72))
            {
               if(_nowAnimation && _actionState == 74)
               {
                  if(_nowAnimation.currentFrame >= 26)
                  {
                     addeff41(0);
                  }
                  if(_nowAnimation.currentFrame >= 34)
                  {
                     addeff41(1);
                  }
                  if(_nowAnimation.currentFrame >= 42)
                  {
                     addeff41(2);
                  }
                  if(_nowAnimation.currentFrame >= 51)
                  {
                     addeff41(3);
                  }
               }
            }
         }
         if(_effect3_1 && _effect3_1.deleted)
         {
            this.bodyPosition.x = _effect3_1.position.x;
            updateDisplay();
            this.toIdle();
            this.isUnbeatable = false;
            _effect3_1 = null;
         }
      }
      
      private function addeff41(param1:int) : void
      {
         if(_eff4[param1] == 1)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo4.clone();
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc5_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(param1 == 0)
         {
            _loc4_.x = 52;
            _loc4_.y = -96;
         }
         else if(param1 == 1)
         {
            _loc4_.x = 55;
            _loc4_.y = -114;
         }
         else if(param1 == 2)
         {
            _loc4_.x = 16;
            _loc4_.y = -116;
         }
         else if(param1 == 3)
         {
            _loc4_.x = 10;
            _loc4_.y = -89;
         }
         if(_loc3_)
         {
            _loc5_ = _loc3_.position.clone();
         }
         var _loc2_:Vector2D = this.position.subtract(_loc5_);
         _loc4_.shootSpeedX = Math.abs(_loc2_.x) / (_loc4_.shootTime / 1000) / 3;
         _eff4[param1] = [1];
         addSKillEntity(_loc4_.assetLink[0],_loc4_,this.position,true,this.userVo.campId);
      }
      
      override protected function skill4() : void
      {
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         _eff4 = [0,0,0,0];
         super.skill4();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(_effect3_1)
         {
            _effect3_1.destory();
         }
         _effect3_1 = null;
         var _loc1_:SkillConfigVO = skillConfigVo;
         GameFrame.juggler.delayCall(addEffect3_1,1452);
      }
      
      private function addEffect3_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.isUnbeatable = true;
         var _loc3_:SkillConfigVO = _skillConfigVo3;
         _loc3_.summonMonster = -1;
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x += this.direction * 100;
         if(this.direction == 1)
         {
            _loc2_.x = this.screenRange.width - 100;
         }
         else
         {
            _loc2_.x = this.screenRange.x + 100;
         }
         var _loc1_:Vector2D = _loc2_.subtract(this.position);
         _loc3_.shootSpeedX = Math.abs(_loc1_.x) / (_loc3_.shootTime / 1000) / 3;
         _effect3_1 = addSKillEntity("effect3_1",_loc3_,this.position.clone(),true,this.userVo.campId);
         _effect3_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         if(_actionState == 73)
         {
            if(!_skillConfigVo3)
            {
               _skillConfigVo3 = skillConfigVo.clone();
            }
         }
      }
   }
}

