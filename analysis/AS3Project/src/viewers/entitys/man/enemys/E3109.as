package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3109 extends MonsterEntity
   {
      
      private var _eff3:Array = [0,0,0];
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3109()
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
               if(_nowAnimation && _actionState == 73)
               {
                  if(_nowAnimation.currentFrame >= 8)
                  {
                     addeff31(0);
                  }
                  if(_nowAnimation.currentFrame >= 18)
                  {
                     addeff31(1);
                  }
                  if(_nowAnimation.currentFrame >= 34)
                  {
                     addeff31(2);
                  }
               }
            }
         }
         if(_effect2_1 && _effect2_1.deleted == false)
         {
            this.bodyPosition.x = _effect2_1.position.x;
            updateDisplay();
         }
      }
      
      private function addeff31(param1:int) : void
      {
         if(_eff3[param1] == 1)
         {
            return;
         }
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc4_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc3_)
         {
            _loc4_ = _loc3_.position.clone();
         }
         var _loc2_:Vector2D = this.position.subtract(_loc4_);
         skillConfigVo.shootSpeedX = Math.abs(_loc2_.x) / (skillConfigVo.shootTime / 1000) / 3;
         _eff3[param1] = [1];
         addSKillEntity(skillConfigVo.assetLink[0],skillConfigVo,this.position,true,this.userVo.campId);
      }
      
      override protected function skill3() : void
      {
         _eff3 = [0,0,0];
         super.skill3();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(_effect2_1)
         {
            _effect2_1.destory();
         }
         _effect2_1 = null;
         var _loc1_:SkillConfigVO = skillConfigVo;
         GameFrame.juggler.delayCall(addEffect2_1,825);
      }
      
      private function addEffect2_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc3_:SkillConfigVO = _skillConfigVo2;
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
         _effect2_1 = addSKillEntity("effect2_1",_loc3_,this.position.clone(),false,this.userVo.campId);
         _effect2_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
      
      override protected function onBeginSkil() : void
      {
         skillConfigVo.shootFrame = -1;
         super.onBeginSkil();
         if(_actionState == 72)
         {
            if(!_skillConfigVo2)
            {
               _skillConfigVo2 = skillConfigVo.clone();
            }
         }
      }
   }
}

