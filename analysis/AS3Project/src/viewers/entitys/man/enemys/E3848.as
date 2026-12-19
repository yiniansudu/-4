package viewers.entitys.man.enemys
{
   import dragonBones.events.FrameEvent;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3848 extends MonsterEntity
   {
      
      private var effect11Time:int;
      
      private var temp_effect11Time:int;
      
      private var _currFollowMan:PlayerEntity;
      
      private var _oldLayerIndex:int;
      
      public function E3848()
      {
         super();
      }
      
      override public function attack(param1:int = 41) : void
      {
         if(param1 == 711)
         {
            super.toSkill(param1);
            return;
         }
         super.attack(param1);
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toIdle")
         {
            this.toIdle();
         }
      }
      
      override protected function CollideBeforeCan() : Boolean
      {
         return super.CollideBeforeCan();
      }
      
      override public function canCollide() : Boolean
      {
         return super.canCollide();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.temp_effect11Time > 0)
         {
            if(_currFollowMan && _currFollowMan.body)
            {
               this.floow(_currFollowMan);
            }
            else
            {
               this.temp_effect11Time = 0;
            }
            this.temp_effect11Time -= param1;
            if(this.temp_effect11Time <= 0)
            {
               this.armature.animation.gotoAndPlay("effect12");
               this.isReadyCanAI = true;
               _currFollowMan = null;
               this.setLayerIndex(this._oldLayerIndex);
               BattleMap.Ins.swapManLayerChild();
            }
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 72)
         {
            this.kill();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function getSkillConfigVo(param1:int) : SkillConfigVO
      {
         if(param1 == 711)
         {
            return super.getSkillConfigVo(71).subs[0];
         }
         return super.getSkillConfigVo(param1);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.effect11Time = 2000;
         if(this.userVo.configVo.param2)
         {
            this.effect11Time = this.userVo.configVo.param2.skill1.effect11Time;
         }
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         if(param3 && this.getSkillConfigVo(71) && param3.id == this.getSkillConfigVo(71).id)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            this.toIdle();
            this.isReadyCanAI = false;
            this._currFollowMan = param1;
            this._oldLayerIndex = this.layerIndex;
            this.setLayerIndex(this._currFollowMan.layerIndex + 1);
            BattleMap.Ins.swapManLayerChild();
            this.toAttack(711);
            if(_nowAnimation)
            {
               _nowAnimation.loop = true;
            }
            this.temp_effect11Time = this.effect11Time;
         }
         else if(param3 && this.getSkillConfigVo(72) && param3.id == this.getSkillConfigVo(72).id)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            this.kill();
         }
      }
      
      private function kill() : void
      {
         var _loc1_:SkillConfigVO = this.getSkillConfigVo(72);
         addSKillEntity("effect2_1",_loc1_,this.position.clone(),false,this.userVo.campId);
         this.userVo.setHP(0);
      }
   }
}

