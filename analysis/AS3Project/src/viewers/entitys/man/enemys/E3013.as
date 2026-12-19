package viewers.entitys.man.enemys
{
   import com.game.engine.textures.Texture;
   import flash.display.Sprite;
   import models.ai.acs.AIBasic;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.skills.TsSkill4;
   import viewers.entitys.man.skills.ts2.ArrowShenJinStay;
   
   public class E3013 extends MonsterEntity
   {
      
      private var _effect4_1:TsSkill4;
      
      private var _isSkill:Boolean;
      
      private var _isHurt:Boolean;
      
      private var _eff1_1:SkillEntity;
      
      private var _eff1:SkillEntity;
      
      private var s1:int;
      
      private var s4:int;
      
      public var used:Boolean = false;
      
      private var _tsSkill2:SkillConfigVO;
      
      private var _attack1_1:SkillEntity;
      
      public function E3013()
      {
         super();
      }
      
      override protected function onAttacking() : void
      {
         if(skillConfigVo)
         {
            if(_actionState == 71)
            {
               skillConfigVo.level = s1;
            }
            else if(_actionState == 74)
            {
               skillConfigVo.level = s4;
            }
         }
         super.onAttacking();
      }
      
      override protected function CollideBeforeCan() : Boolean
      {
         var _loc1_:Boolean = true;
         if(_attackUserVo)
         {
            if(_attackUserVo.charID != 2002)
            {
               return false;
            }
         }
         return _loc1_;
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         _isSkill = true;
         var _loc1_:SkillConfigVO = skillConfigVo.clone();
         _eff1_1 = addSKillEntity("effect1_1",_loc1_,this.position.clone(),false,_parent.userVo.campId);
         _eff1 = addSKillEntity("effect1",_loc1_,this.position.clone(),false,-1);
         _eff1_1.updateByBody(false);
         _eff1.updateByBody(false);
         this._nowAnimation.visible = false;
      }
      
      override protected function skill4() : void
      {
         if(_effect4_1)
         {
            _effect4_1.destroy();
            _effect4_1 = null;
         }
         super.skill4();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_actionState == 74)
         {
            if(_nowAnimation.currentFrame >= 5)
            {
               addEff4_1();
            }
         }
         if(_eff1_1)
         {
            _eff1_1.position = this.position;
         }
         if(_eff1)
         {
            _eff1.position = this.position;
         }
         if(_attack1_1 && _attack1_1.body)
         {
            _attack1_1.bodyPosition.x = this.bodyPosition.x;
            _attack1_1.bodyPosition.y = this.bodyPosition.y + 80;
         }
         super.advanceTime(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(getIsAttacking())
         {
            BattleModelManager.getIns().removeEntityByUid(this.Id,true);
            clear();
         }
      }
      
      private function clear() : void
      {
         if(_attack1_1)
         {
            BattleModelManager.getIns().removeEntityByUid(_attack1_1.Id,true);
         }
         _attack1_1 = null;
         BattleModelManager.getIns().removeHated(this.userVo);
         BehaviorManager.getIns().removeAIByEntity(this.userVo.entitieId);
         BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
         BattleModelManager.getIns().removeEntityByUid(this.Id,false);
      }
      
      private function addEff4_1() : void
      {
         if(_effect4_1)
         {
            return;
         }
         var _loc2_:Vector.<Texture> = _parent.assetDict["ac"]["effect4_1"];
         var _loc1_:Vector.<Texture> = _parent.assetDict["ac"]["effect4_2"];
         _effect4_1 = new TsSkill4(_loc2_,_loc1_,skillConfigVo);
         Sprite(_display.getChildAt(0)).addChild(_effect4_1.effect4_2);
         Sprite(_display.getChildAt(0)).addChildAt(_effect4_1.effect4_1,0);
      }
      
      override protected function onHurt() : void
      {
         _isHurt = true;
         super.onHurt();
      }
      
      override public function toDie() : void
      {
         var _loc1_:SkillConfigVO = null;
         clearShoot();
         if(_isHurt && _isSkill == false)
         {
            if(_actionState != 100)
            {
               _actionState = 100;
               updateAnimation();
               _nowAnimation.loop = false;
            }
            _loc1_ = _tsSkill2;
            if(_loc1_.isAwake)
            {
            }
            _loc1_ = _loc1_.subs[0];
            addSKillEntity("dead",_loc1_,this.position.clone(),false,_parent.userVo.campId);
         }
         clear();
         BattleModelManager.getIns().removeEntityByUid(this.Id,false);
         onDie();
         destory();
      }
      
      override public function destory() : void
      {
         clear();
         super.destory();
      }
      
      override public function stopAI(param1:AIBasic, param2:Boolean = false) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.stopAI(param1,param2);
         toDie();
      }
      
      public function setSkill14(param1:int, param2:int, param3:SkillConfigVO) : void
      {
         this.s4 = param2;
         this.s1 = param1;
         _tsSkill2 = param3;
         if(_tsSkill2.id == 1103220)
         {
         }
      }
      
      override public function addtsArrow(param1:ArrowShenJinStay) : void
      {
      }
   }
}

