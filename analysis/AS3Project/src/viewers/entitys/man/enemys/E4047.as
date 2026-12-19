package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.events.FrameEvent;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4047 extends MonsterEntity
   {
      
      private var _checkHurt:Boolean;
      
      private var buffId:int = 9902201;
      
      private var isAddBuffOrRemove:Boolean = false;
      
      private var addBuffStack:Object;
      
      private var currAddBuffMax:int;
      
      private var currAddBuffNum:Array;
      
      private var currSkillId:int;
      
      public function E4047()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         isAddBuffOrRemove = !isAddBuffOrRemove;
         this._checkHurt = false;
         this.currAddBuffNum = this.addBuffStack[ActionState.getName(param1)].concat();
         this.currAddBuffNum.unshift(0);
         if(skillConfigVo)
         {
            this.currSkillId = skillConfigVo.id;
         }
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.buffId = this.userVo.configVo.param2.buffId;
               this.addBuffStack = this.userVo.configVo.param2.addBuffStack;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!addBuffStack)
         {
            this.addBuffStack = {
               "attack1":[1,2],
               "effect1":[2,4],
               "effect2":[3,6],
               "effect3":[4,8],
               "effect4":[5,10]
            };
         }
         if(this.buffId < 1)
         {
            this.buffId = 9902201;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "effect5_checkHurt")
         {
            this._checkHurt = true;
         }
         else if(param1.frameLabel == "effect5_checkHurtEnd")
         {
            this._checkHurt = false;
         }
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         var _loc3_:SkillConfigVO = null;
         super.onHurtCalDamageAfter(param1,param2);
         if(this._checkHurt)
         {
            this._armature.animation.gotoAndPlay("effect6");
            _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(2189613).clone();
            releaseSkc(_loc3_,true);
            this._checkHurt = false;
         }
         return param1;
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc5_:BuffVO = null;
         var _loc4_:Number = NaN;
         var _loc6_:int = 0;
         super.attacked2(param1,param2,param3);
         if(isAddBuffOrRemove && isAddSkill(param3))
         {
            if(this.currAddBuffNum[2] > 0)
            {
               while(this.currAddBuffNum[0] < this.currAddBuffNum[1])
               {
                  this.currAddBuffNum[0]++;
                  BuffModelManager.getIns().createBuff([this.buffId],null,1,param1.userVo,this.userVo);
                  this.currAddBuffNum[2]--;
               }
            }
            this.currAddBuffNum[0] = 0;
         }
         else if(!isAddBuffOrRemove && isRemoveSkill(param3))
         {
            _loc5_ = BuffModelManager.getIns().getManBuffById(param1.userVo.entitieId,this.buffId);
            if(_loc5_)
            {
               _loc4_ = 0;
               _loc6_ = _loc5_.children.length + 1;
               _loc4_ += _loc5_.config.attributeV1 * (this.userVo.allatk - param1.userVo.allphyDef) * _loc6_;
               SimpleTextLog.getIns().log2("引爆伤害=" + _loc4_);
               SimpleTextLog.getIns().log2("stackNum=" + _loc6_);
               param1.userVo.updateHP(-_loc4_,true,false);
               BattleModelManager.getIns().addBuffAttackInfo(_loc4_,param3,this.userVo,param1.userVo);
               BuffModelManager.getIns().del(_loc5_);
            }
         }
      }
      
      private function isRemoveSkill(param1:SkillConfigVO) : Boolean
      {
         return isAddSkill(param1);
      }
      
      private function isAddSkill(param1:SkillConfigVO) : Boolean
      {
         var _loc2_:SkillConfigVO = null;
         if(param1)
         {
            if(param1.id == this.currSkillId)
            {
               return true;
            }
            _loc2_ = param1.parent;
            while(_loc2_)
            {
               if(_loc2_.id == this.currSkillId)
               {
                  return true;
               }
               _loc2_ = _loc2_.parent;
            }
         }
         return false;
      }
   }
}

