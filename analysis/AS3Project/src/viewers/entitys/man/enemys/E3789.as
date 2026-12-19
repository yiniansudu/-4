package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.events.FrameEvent;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3789 extends MonsterEntity
   {
      
      private var devLocal_addBuffs:Array = [];
      
      private var randBuff:Array;
      
      private var needCheckBuff:int;
      
      private var removeSkill3BuffIds:Array;
      
      private var removeSkill5BuffIds:Array;
      
      private var roleDmgRatio:Number;
      
      private var horseRatio:Number;
      
      private var _treeMonster:E3794;
      
      private var isInEff51:Boolean;
      
      private var beginCheckBuff:Boolean;
      
      private var birthAddBuffId:int;
      
      public function E3789()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.devLocal_addBuffs = [];
         this.randBuff = [];
         this.needCheckBuff = -1;
         this.removeSkill3BuffIds = [];
         this.removeSkill5BuffIds = [];
         this.roleDmgRatio = 1;
         this.horseRatio = 1;
         if(this.userVo.configVo.param2)
         {
            this.devLocal_addBuffs = this.userVo.configVo.param2.skill3.addBuff || [];
            this.randBuff = this.userVo.configVo.param2.skill3.randBuff || [];
            this.needCheckBuff = this.userVo.configVo.param2.skill3.checkBuff;
            this.removeSkill3BuffIds = this.userVo.configVo.param2.skill3.removeBuffIds;
            this.removeSkill5BuffIds = this.userVo.configVo.param2.skill5.removeBuffIds;
            this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
            this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
            this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
         this.userVo.buff_reduce_hpPer = 1;
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         SimpleTextLog.getIns().log2("onFrameEvent=" + param1.frameLabel);
         super.onFrameEvent(param1);
         if(param1.frameLabel == "addBuff")
         {
            BuffModelManager.getIns().createBuff(this.devLocal_addBuffs,[],1,this.userVo);
            this.beginCheckBuff = true;
         }
         else if(param1.frameLabel == "randBuff")
         {
            _loc2_ = BattleModelManager.getIns().getRandom() * this.randBuff.length;
            _loc3_ = [this.randBuff[_loc2_]];
            BuffModelManager.getIns().createBuff(_loc3_,[],1,this.userVo);
         }
         else if(param1.frameLabel == "checkBuff")
         {
            this.beginCheckBuff = false;
         }
         else if(param1.frameLabel == "endEffect3_1")
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = true;
         }
         else if(param1.frameLabel == "gotoTree")
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            isReadyCanAI = false;
            this.isInEff51 = false;
            if(this._treeMonster)
            {
               this._treeMonster.bossComIn(true);
            }
         }
         else if(param1.frameLabel == "endEffect5")
         {
            if(this._treeMonster)
            {
               this._treeMonster.bossComIn(false);
            }
            this.effect5_1();
         }
         else if(param1.frameLabel == "endEffect5_1")
         {
            clearStiff();
            toIdle();
            isReadyCanAI = true;
         }
      }
      
      private function checkBuff() : void
      {
         var _loc3_:int = 0;
         var _loc1_:BuffVO = null;
         var _loc2_:BuffVO = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.needCheckBuff);
         if(!_loc2_)
         {
            this.beginCheckBuff = false;
            clearStiff();
            isReadyCanAI = false;
            this.toIdle();
            this.armature.animation.gotoAndPlay("effect3_1");
            _loc3_ = 0;
            while(_loc3_ < this.removeSkill3BuffIds.length)
            {
               _loc1_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.removeSkill3BuffIds[_loc3_]);
               if(_loc1_)
               {
                  BuffModelManager.getIns().del(_loc1_);
               }
               _loc3_++;
            }
         }
         else
         {
            isReadyCanAI = true;
         }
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
      
      override protected function CollideBeforeCan() : Boolean
      {
         if(currentActionState == 75 || _armature.animation.movementID == "effect5_1" || _armature.animation.movementID == "effect3_1")
         {
            return false;
         }
         return super.CollideBeforeCan();
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc2_:Vector.<ICollide> = undefined;
         var _loc5_:int = 0;
         var _loc4_:MonsterEntity = null;
         var _loc3_:int = 0;
         if(param1 == 75)
         {
            if(!_treeMonster)
            {
               _loc2_ = BattleModelManager.getIns().getCamp2();
               if(!_loc2_)
               {
                  _loc2_ = new Vector.<ICollide>();
               }
               _loc5_ = 0;
               while(_loc5_ < _loc2_.length)
               {
                  _loc4_ = _loc2_[_loc5_] as MonsterEntity;
                  if(_loc4_ && _loc4_.manConfigVo.id == 3794)
                  {
                     _treeMonster = _loc4_ as E3794;
                     break;
                  }
                  _loc5_++;
               }
            }
            if(_treeMonster)
            {
               _loc3_ = _treeMonster.currentActionState;
               SimpleTextLog.getIns().log2("treeState=" + _loc3_);
               if(_loc3_ != 1)
               {
                  return;
               }
            }
         }
         super.toAttack(param1);
         if(currentActionState == 75)
         {
         }
      }
      
      private function effect5_1() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BuffVO = null;
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         isReadyCanAI = false;
         toIdle();
         this.armature.animation.gotoAndPlay("effect5_1");
         if(this._treeMonster)
         {
            this._treeMonster.bossComIn(false);
         }
         _loc2_ = 0;
         while(_loc2_ < this.removeSkill5BuffIds.length)
         {
            _loc1_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.removeSkill5BuffIds[_loc2_]);
            if(_loc1_)
            {
               BuffModelManager.getIns().del(_loc1_);
            }
            _loc2_++;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this._treeMonster)
         {
            if(this._treeMonster.currentActionState == 0 && !this.isInEff51)
            {
               this.effect5_1();
               this.isInEff51 = true;
            }
         }
         if(this.beginCheckBuff)
         {
            this.checkBuff();
         }
         if(this.currentActionState == 1 && !isReadyCanAI)
         {
            SimpleTextLog.getIns().log2("aaaaaaaaaaaaaaaaaaa");
            this.isReadyCanAI = true;
         }
      }
   }
}

