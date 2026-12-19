package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4126 extends MonsterEntity
   {
      
      private var ef_hurtStandBones:Vector.<Bone> = new Vector.<Bone>();
      
      private var _delay:DelayedCall;
      
      private var skill1_ranges:Array;
      
      private var skill1_delay:int;
      
      private var _effectl_1:SkillEntity;
      
      private var currSkill1Time:int;
      
      private var skill3_subPropertys:Array;
      
      private var skill3_damage:int;
      
      private var currSkill3_damage:int;
      
      private var subIds:Object;
      
      private var bossId:int;
      
      private var bossUserVo:UserVO;
      
      private var skill3_addRoleBuff:int;
      
      private var skill5Ac:int;
      
      private var isSkill5:Boolean;
      
      public function E4126()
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
               this.skill1_delay = this.userVo.configVo.param2.skill1.delay;
               this.skill1_ranges = this.userVo.configVo.param2.skill1.ranges;
               this.skill3_subPropertys = this.userVo.configVo.param2.skill3.subPropertys;
               this.skill3_damage = this.userVo.configVo.param2.skill3.damage;
               this.skill3_addRoleBuff = this.userVo.configVo.param2.skill3.addRoleBuff;
               this.bossId = this.userVo.configVo.param2.bossId;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!skill1_ranges)
         {
            skill1_ranges = [[-100,"attack2"],[0,"attack3"],[100,"attack4"]];
            skill1_delay = 500;
         }
         if(!skill3_subPropertys)
         {
            skill3_subPropertys = ["atk",-0.3];
         }
         if(skill3_damage < 1)
         {
            skill3_damage = 100000;
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         super.onNormalTextureReady();
         if(this._armature)
         {
            _loc1_ = ["ef_hurtStand"];
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = this._armature.getBone(_loc1_[_loc3_]);
               if(_loc2_)
               {
                  _loc2_.visible = false;
                  ef_hurtStandBones.push(_loc2_);
               }
               _loc3_++;
            }
            _armature.getBone("steal1").visible = false;
            _armature.getBone("steal2").visible = false;
         }
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         super.addHurtEffect(param1);
         if(_delay)
         {
            GameFrame.juggler.remove(_delay);
         }
         _loc3_ = 0;
         while(_loc3_ < ef_hurtStandBones.length)
         {
            _loc2_ = ef_hurtStandBones[_loc3_];
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
         this._delay = GameFrame.juggler.delayCall(hideef_hurtStandBone,99);
      }
      
      private function hideef_hurtStandBone() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Bone = null;
         _loc2_ = 0;
         while(_loc2_ < ef_hurtStandBones.length)
         {
            _loc1_ = ef_hurtStandBones[_loc2_];
            if(_loc1_)
            {
               _loc1_.visible = false;
            }
            _loc2_++;
         }
         this.getIsAttacking();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Entity = null;
         if(this.bossId > 0 && !bossUserVo)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(bossId);
            if(_loc2_)
            {
               bossUserVo = _loc2_.userVo;
               this.userVo.shareUvo = bossUserVo;
            }
         }
         super.advanceTime(param1);
         if(currSkill1Time > 0)
         {
            currSkill1Time -= param1;
            if(currSkill1Time <= 0)
            {
               checkSkill1();
            }
         }
         if(isSkill5 && currentActionState != skill5Ac)
         {
            toResumeAI();
            this.isCloseAI = false;
            isSkill5 = false;
         }
      }
      
      private function checkSkill1() : void
      {
         var _loc4_:Vector2D = null;
         var _loc5_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc6_:Array = null;
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         if(_effectl_1)
         {
            _loc4_ = _effectl_1.position;
            _loc5_ = getPlayer();
            if(_loc5_)
            {
               _loc3_ = _loc5_.position;
               _loc6_ = skill1_ranges[0];
               _loc1_ = skill1_ranges[1];
               _loc2_ = skill1_ranges[2];
               toPauseAI();
               isCloseAI = true;
               isSkill5 = true;
               if(_loc4_.x - _loc3_.x < _loc6_[0])
               {
                  toAttack(ActionState.getStateByName(_loc6_[1]));
                  skill5Ac = ActionState.getStateByName(_loc6_[1]);
               }
               else if(_loc4_.x - _loc3_.x > _loc2_[0])
               {
                  toAttack(ActionState.getStateByName(_loc2_[1]));
                  skill5Ac = ActionState.getStateByName(_loc2_[1]);
               }
               else
               {
                  toAttack(ActionState.getStateByName(_loc1_[1]));
                  skill5Ac = ActionState.getStateByName(_loc1_[1]);
               }
            }
         }
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect1_1")
         {
            _effectl_1 = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         this.currSkill1Time = this.skill1_delay;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         back();
         _armature.getBone("steal1").visible = true;
         _armature.getBone("steal2").visible = true;
         currSkill3_damage = this.skill3_damage;
         var _loc2_:PlayerEntity = getPlayer1();
         if(_loc2_)
         {
            BuffModelManager.getIns().createBuff([skill3_addRoleBuff],null,1,_loc2_.userVo,this.userVo);
         }
         var _loc1_:PlayerEntity = getPlayer2();
         if(_loc1_)
         {
            BuffModelManager.getIns().createBuff([skill3_addRoleBuff],null,1,_loc1_.userVo,this.userVo);
         }
      }
      
      private function back() : void
      {
         trace("==============back");
         for each(var _loc1_:UserVO in subIds)
         {
            _loc1_.removeBattleProperty();
         }
         subIds = {};
         _armature.getBone("steal1").visible = false;
         _armature.getBone("steal2").visible = false;
         var _loc3_:PlayerEntity = getPlayer1();
         if(_loc3_)
         {
            BuffModelManager.getIns().delByconfigId(_loc3_.userVo.entitieId,skill3_addRoleBuff);
         }
         var _loc2_:PlayerEntity = getPlayer2();
         if(_loc2_)
         {
            BuffModelManager.getIns().delByconfigId(_loc2_.userVo.entitieId,skill3_addRoleBuff);
         }
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         var _loc6_:int = 0;
         var _loc4_:Number = NaN;
         if(currSkill3_damage > 0 && _attackUserVo && (_attackUserVo.type == "role" || _attackUserVo.type == ManType.HORSE))
         {
            if(!subIds[_attackUserVo.entityId] || _attackUserVo.getBattleProperty("atk") == 0)
            {
               subIds[_attackUserVo.entityId] = _attackUserVo;
               _loc6_ = 0;
               while(_loc6_ < skill3_subPropertys.length)
               {
                  _loc4_ = skill3_subPropertys[_loc6_][1] * _attackUserVo["all" + skill3_subPropertys[_loc6_][0]];
                  _attackUserVo.updatePropertyByBattle(_loc4_,skill3_subPropertys[_loc6_][0]);
                  SimpleTextLog.getIns().log2("扣属性" + skill3_subPropertys[_loc6_][0] + "=" + _loc4_);
                  _loc6_++;
               }
            }
         }
         return int(super.onCalDamage(param1,param2,param3));
      }
      
      override protected function onDamage(param1:Number) : void
      {
         super.onDamage(param1);
         if(currSkill3_damage > 0)
         {
            currSkill3_damage += param1;
            if(currSkill3_damage <= 0)
            {
               back();
            }
         }
      }
   }
}

