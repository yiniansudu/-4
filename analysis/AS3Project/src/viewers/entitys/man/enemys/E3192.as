package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3192 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _releaseSon:Boolean;
      
      private var _efft:Boolean;
      
      public function E3192()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(_efft == true)
         {
            return;
         }
         _releaseSon = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 15 && _releaseSon == false)
            {
               _releaseSon = true;
               checkZhaoHuan(_skillConfigVo3);
            }
         }
      }
      
      override protected function skill1() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
         var _loc1_:Array = MathUtil.randNum(1,15);
         _loc4_ = 0;
         while(_loc4_ < 10)
         {
            _loc3_ = _loc1_[_loc4_] * 80 + this.screenRange.x;
            _loc2_ = 0;
            GameFrame.juggler.delayCall(addeff1,_loc4_ * 500 + 462,_loc3_,_loc2_);
            _loc4_++;
         }
      }
      
      private function addeff1(param1:Number, param2:Number) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity("effect1_1",_skillConfigVo1,new Vector2D(param1,param2),true,this.userVo.campId);
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc1_:Vector2D = null;
         if(currentActionState == 72)
         {
            _loc2_ = this.userVo.getHatredEntity();
            _loc3_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc2_)
            {
               _loc3_ = _loc2_.position.clone();
            }
            _loc1_ = this.position.subtract(_loc3_);
            skillConfigVo.shootSpeedX = Math.abs(_loc1_.x) / (skillConfigVo.shootTime / 1000) / 3;
         }
         super.onBeginSkil();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         super.skill3();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(currentActionState != 73)
         {
            super.checkZhaoHuan(param1);
         }
         if(_releaseSon == true)
         {
            super.checkZhaoHuan(param1);
         }
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         var _loc3_:Vector2D = null;
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            _actionState = 0;
            isReadyCanAI = false;
            this.clearStiff();
            this.toIdle();
            _skillConfigVo = param1;
            _efft = true;
            this.display.visible = false;
            _loc3_ = this.position.clone();
            addSKillEntity("effect4",param1,_loc3_,false,this.userVo.campId);
            GameFrame.juggler.delayCall(show,5000);
         }
      }
      
      private function show() : void
      {
         _efft = false;
         isReadyCanAI = true;
         this.display.visible = true;
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         super.handOnFloor(param1);
         if(_efft)
         {
            isReadyCanAI = false;
         }
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         if(deleted || isDie || currentActionState == 74 && (param1.config.type == 17 || param1.config.type == 171))
         {
            return;
         }
         super.addBuff(param1,param2);
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         super.delBuff(param1);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
   }
}

