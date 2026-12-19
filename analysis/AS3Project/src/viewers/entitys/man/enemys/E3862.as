package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import dragonBones.events.FrameEvent;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.skills.SkillParam;
   import models.skills.SkillTeleport;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3862 extends MonsterEntity
   {
      
      private var skill3_addBuffs:Array;
      
      private var skill3_addToAttackerBuffs:Array;
      
      private var wudi:Boolean;
      
      private var skill4_randomPos:Array;
      
      private var skill2_followBoneName:String;
      
      private var skill2_followBone:Bone;
      
      private var skill2_dis:Object = {};
      
      private var skill5_item_triggerID:int;
      
      private var skill2_whoTriggerTag:Array;
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      public function E3862()
      {
         super();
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
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.skill3_addBuffs = this.userVo.configVo.param2.skill3.hurtAddBuffs;
            this.skill3_addToAttackerBuffs = this.userVo.configVo.param2.skill3.hurtAddToAttackerBuffs;
            this.skill2_followBoneName = this.userVo.configVo.param2.skill2.followBoneName;
            this.skill2_whoTriggerTag = this.userVo.configVo.param2.skill2.whoTriggerTag;
            this.skill5_item_triggerID = this.userVo.configVo.param2.skill5.item_triggerID || 1001;
            this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
            this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
            this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
         }
         if(birthAddBuffId > 0)
         {
            GameFrame.juggler.delayCall(addBuff1,33);
         }
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc6_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc5_:PlayerEntity = null;
         var _loc2_:Number = NaN;
         super.advanceTime(param1);
         if(currentActionState == 72)
         {
            _loc6_ = new Vector2D();
            _loc6_.x = this.position.x + this.skill2_followBone.global.x * this.direction;
            _loc6_.y = this.position.y + this.skill2_followBone.global.y;
            for each(var _loc4_:Object in skill2_dis)
            {
               _loc3_ = _loc4_.dis;
               _loc5_ = _loc4_.man;
               if(_loc5_.body)
               {
                  _loc2_ = _loc6_.x + _loc3_.x;
                  if(_loc2_ < 50)
                  {
                     _loc2_ = 50;
                  }
                  else if(_loc2_ - 50 > this.screenRange.x + this.screenRange.width)
                  {
                     _loc2_ = this.screenRange.x + this.screenRange.width - 50;
                  }
                  _loc5_.body.position.x = _loc2_;
               }
            }
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(skill2_followBoneName && !skill2_followBone)
         {
            skill2_followBone = this.armature.getBone(this.skill2_followBoneName);
         }
         skill2_dis = {};
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override protected function onHurt() : void
      {
         var _loc1_:int = currentActionState;
         super.onHurt();
         if(_loc1_ == 73)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            this.toIdle();
            this.toAttack(43);
            if(skill3_addBuffs)
            {
               BuffModelManager.getIns().createBuff(this.skill3_addBuffs,[],1,this.userVo);
               if(_attackUserVo && this.skill3_addToAttackerBuffs)
               {
                  BuffModelManager.getIns().createBuff(this.skill3_addToAttackerBuffs,[],1,this._attackUserVo);
               }
            }
         }
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc5_:Vector2D = null;
         var _loc4_:Vector2D = null;
         super.attacked(param1,param2,param3);
         if(currentActionState == 72)
         {
            if(skill2_whoTriggerTag && skill2_whoTriggerTag.indexOf(param1.getType()) == -1)
            {
               return;
            }
            _loc5_ = new Vector2D();
            _loc5_.x = this.position.x + this.skill2_followBone.global.x * this.direction;
            _loc5_.y = this.position.y + this.skill2_followBone.global.y;
            _loc4_ = param1.position.subtract(_loc5_);
            if(!skill2_dis[param1.Id])
            {
               skill2_dis[param1.Id] = {
                  "dis":_loc4_,
                  "man":param1
               };
               if(skillConfigVo.subs && skillConfigVo.subs.length > 0)
               {
                  releaseSkc(skillConfigVo.subs[0],true,param1.position.clone());
               }
            }
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         var _loc4_:Vec2 = null;
         var _loc9_:int = 0;
         var _loc7_:Array = null;
         var _loc5_:Entity = null;
         var _loc10_:Vector2D = null;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc6_:int = 0;
         var _loc8_:Object = null;
         super.onFrameEvent(param1);
         if(param1.frameLabel == "skill4RandomPos")
         {
            if(this.body)
            {
               _loc4_ = this.body.position;
               _loc9_ = BattleModelManager.getIns().getRandom() * this.skill4_randomPos.length;
               _loc7_ = this.skill4_randomPos[_loc9_];
               _loc4_.x = _loc7_[0];
               _loc4_.y = _loc7_[1];
               this.body.position.set(_loc4_);
            }
         }
         else if(param1.frameLabel == "addWudi")
         {
            this.wudi = true;
         }
         else if(param1.frameLabel == "skill5ItemToAttack")
         {
            _loc5_ = BattleMap.Ins.map.findEntityByTriggerID(this.skill5_item_triggerID);
            if(_loc5_)
            {
               _loc5_.trigger(null);
            }
         }
         else if(param1.frameLabel == "skill4ToTeleport")
         {
            if(this.body)
            {
               _loc10_ = getTargetPos();
               _loc2_ = 300;
               _loc3_ = _loc10_.x + _loc2_;
               if(_loc3_ > this.screenRange.x + this.screenRange.width - 100)
               {
                  _loc3_ = _loc10_.x - _loc2_;
               }
               _loc6_ = 1;
               if(_loc3_ <= _loc10_.x)
               {
                  _loc6_ = 1;
               }
               else
               {
                  _loc6_ = -1;
               }
               this.updateDirection(_loc6_);
               _loc8_ = {
                  "x":_loc3_,
                  "y":220,
                  "shootFrame":0,
                  "type":"teleport",
                  "locateTarget":24
               };
               new SkillTeleport(this,new SkillParam(_loc8_),null);
            }
         }
      }
      
      override public function get isUnbeatable() : Boolean
      {
         if(this.wudi)
         {
            return true;
         }
         return super.isUnbeatable;
      }
   }
}

