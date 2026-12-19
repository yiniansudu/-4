package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.events.FrameEvent;
   import models.constants.ManType;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.prefabs.others.Grass1;
   
   public class E4103 extends MonsterEntity
   {
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      private var skill4Time:int;
      
      private var _grasss:Array = [];
      
      private var currGrass:Entity;
      
      private var skill4TotalTime:int = 2000;
      
      private var isSkill5:Boolean;
      
      public function E4103()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               SimpleTextLog.getIns().log2("this.userVo.configVo.param=",this.userVo.configVo.param);
               this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
               this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
               this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
               this.skill4TotalTime = this.userVo.configVo.param2.skill4.cd;
            }
         }
         catch(error:Error)
         {
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function randomGrass() : void
      {
         var _loc1_:int = 0;
         _grasss.push(BattleMap.Ins.map.getEntityByName("草丛1"));
         _grasss.push(BattleMap.Ins.map.getEntityByName("草丛2"));
         _grasss.push(BattleMap.Ins.map.getEntityByName("草丛3"));
         _grasss.push(BattleMap.Ins.map.getEntityByName("草丛4"));
         _loc1_ = 0;
         while(_loc1_ < _grasss.length)
         {
            Grass1(_grasss[_loc1_]).ToPlay("idle");
            _loc1_++;
         }
         MathUtil.randArr(_grasss);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(skill4Time > 0 && !isDie && !deleted)
         {
            skill4Time -= param1;
            if(skill4Time <= 0)
            {
               randomGrass();
               currGrass = _grasss.shift();
               Grass1(currGrass).ToPlay("idle1");
               this.body.position = new Vec2(currGrass.position.x,currGrass.position.y);
               toAttack(74);
               this.display.visible = true;
            }
         }
         if(isSkill5 && currentActionState != 75)
         {
            toResumeAI();
            this.isCloseAI = false;
            isSkill5 = false;
         }
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param1.id == this.protectSkillConfigVo.id)
         {
            toPauseAI();
            toAttack(75);
            isSkill5 = true;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:BuffVO = null;
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toHideInGrass")
         {
            this.toHide();
            skill4Time = skill4TotalTime;
            _loc2_ = BuffModelManager.getIns().getManAllBuffsByEid(this.userVo.entitieId) || [];
            _loc4_ = _loc2_.length - 1;
            while(_loc4_ >= 0)
            {
               _loc3_ = _loc2_[_loc4_];
               if(_loc3_.config.id != this.birthAddBuffId)
               {
                  BuffModelManager.getIns().del(_loc3_);
               }
               _loc4_--;
            }
            _loc2_.length = 0;
            SimpleTextLog.getIns().log2("-------------------------------toHideInGrass");
            this.userVo.canNotAddBuff = true;
         }
         else if(param1.frameLabel == "effect4_end")
         {
            SimpleTextLog.getIns().log2("currGrass.armature.animation.movementID",currGrass.armature.animation.movementID);
            if(currGrass && currGrass.armature.animation.movementID == "idle2")
            {
               toIdle();
               this.armature.animation.gotoAndPlay("effect4_2");
            }
            else if(currentActionState == 74)
            {
               toIdle();
               toAttack(42);
               if(!currGrass)
               {
                  SimpleTextLog.getIns().log2("currGrass====null");
               }
            }
         }
         else if(param1.frameLabel == "effect4_1_end")
         {
            skill4Time = skill4TotalTime;
            this.display.visible = false;
         }
         else if(param1.frameLabel == "effect4_2_end")
         {
            this.show(null);
            this.userVo.canNotAddBuff = false;
         }
      }
      
      private function toHide() : void
      {
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         this.toIdle();
         this.display.visible = false;
         this._isHide = true;
         this.Enabled = false;
         this.isReadyCanAI = false;
         this.isCloseAI = true;
      }
      
      private function show(param1:Vec2) : void
      {
         if(this.isDie)
         {
            return;
         }
         this.isReadyCanAI = true;
         this.isCloseAI = false;
         this.active = true;
         this.Enabled = true;
         this._isHide = false;
         if(param1 && this.body)
         {
            this.body.position = param1;
         }
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         var _loc4_:int = super.onCalDamage(param1,param2,param3);
         if(_attackUserVo && _attackUserVo.type == "role")
         {
            _loc4_ *= this.roleDmgRatio;
         }
         else if(_attackUserVo && _attackUserVo.type == ManType.HORSE)
         {
            _loc4_ *= this.horseRatio;
         }
         return _loc4_;
      }
   }
}

