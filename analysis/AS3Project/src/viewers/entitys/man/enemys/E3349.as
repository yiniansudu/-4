package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3349 extends MonsterEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _effect3_1:SkillEntity;
      
      private var _effect3_2:SkillEntity;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _canZ:Boolean;
      
      private var _eff3:Boolean;
      
      private var _eff4:Boolean;
      
      private var _inEff4:Boolean;
      
      private var _effect4:SkillEntity;
      
      public function E3349()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(_inEff4)
         {
            return;
         }
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 73)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 29)
            {
               addEff3_1();
            }
            if(_effect3_1 && _effect3_1.deleted && _eff3 == false)
            {
               if(this.bodyPosition)
               {
                  this.bodyPosition.x = this._effect3_1.position.x;
               }
               _eff3 = true;
               GameFrame.juggler.delayCall(toIdle,495);
            }
         }
         if(_effect4 && _effect4.deleted)
         {
            _eff4 = true;
            setToDie();
            return;
         }
         super.advanceTime(param1);
      }
      
      private function addEff3_1() : void
      {
         if(_effect3_1)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo3.clone();
         var _loc5_:Vector2D = this.position.clone();
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc1_:Vector2D = this.position.clone();
         if(_loc3_)
         {
            _loc1_ = _loc3_.position.clone();
            _loc5_.x = _loc1_.x;
            _loc5_.y = this.position.y - 520;
         }
         var _loc2_:Vector2D = _loc5_.subtract(new Vector2D(_loc1_.x,_loc5_.y + 520));
         _loc4_.shootSpeedX = Math.abs(_loc2_.x) / (_loc4_.shootTime / 1000) / 3;
         _loc4_.shootSpeedY = Math.abs(_loc2_.y) / (_loc4_.shootTime / 1000) / 3;
         _effect3_1 = addSKillEntity("effect3_1",_loc4_,_loc5_,true,this.userVo.campId);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 74)
         {
            _eff4 = true;
            setToDie();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function skill3() : void
      {
         _effect3_2 = null;
         _effect3_1 = null;
         _eff3 = false;
         super.skill3();
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo.clone();
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
      }
      
      override public function setToDie() : void
      {
         this.isUnbeatable = true;
         if(_eff4)
         {
            super.setToDie();
            this.display.visible = false;
         }
         else if(_inEff4 == false)
         {
            _inEff4 = true;
            toIdle();
            this.display.visible = false;
            if(!_skillConfigVo4)
            {
               _skillConfigVo4 = this.manConfigVo.skills["effect4"];
            }
            _effect4 = addSKillEntity("effect4",this._skillConfigVo4,this.position,false,this.userVo.campId);
            this.isReadyCanAI = false;
         }
      }
   }
}

