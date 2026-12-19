package viewers.entitys.horses
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.vo.BuffVO;
   import models.vo.HorseVO;
   import models.vo.ManConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.container.BattleMap;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class XiaoLongFlyEntity extends HorseEntity
   {
      
      private static const skill2CanMoveFrames:Array = [[11,25],[47,61],[82,99]];
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var param:Object;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var skill2s:Array = [];
      
      private var skill_1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skill2buffs:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      private var newAttackId:Object;
      
      private var aoyiFrame:int;
      
      private var _attackedBySkill2:Object;
      
      private var _shandianBoneTime:int;
      
      private var userNewAttack1:Boolean;
      
      private var _skill41Target:PlayerEntity;
      
      private var _effect4_2:SkillEntity;
      
      private var _effect4_1:SkillEntity;
      
      private var effect4_1Interval:int;
      
      private var _aoyiKeyCd:int;
      
      private var effect4_1SeekTotal:int;
      
      private var _startFrame:int;
      
      public function XiaoLongFlyEntity()
      {
         super();
         this.param = {
            "buffs":[],
            "skill1":{
               "maxDistance":400,
               "shootSpeedY":400
            },
            "skill2":{"buffId":[11]},
            "skill3":{
               "shootFrame":14,
               "radiusX":200,
               "radiusY":100,
               "count":3,
               "time":4000,
               "speed":2000
            },
            "skill4":{
               "buffId":9903101,
               "showBoneTime":10000,
               "effect4_1Interval":776
            },
            "aoyi":{
               "horseId":1004700,
               "keyCd":500
            }
         };
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            for(var _loc1_:String in this.userVo.configVo.param2)
            {
               this.param[_loc1_] = this.userVo.configVo.param2[_loc1_];
            }
         }
         _aoyiKeyCd = param.aoyi.keyCd || 500;
         _startFrame = 3;
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         if(_armature)
         {
            _armature.getBone("shandian1").visible = false;
            _armature.getBone("shandian2").visible = false;
         }
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         super.setUserVo(param1,param2);
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc4_:BuffVO = null;
         var _loc7_:Vector2D = null;
         var _loc6_:int = 0;
         var _loc5_:BuffVO = null;
         super.attacked(param1,param2,param3);
         if(param1 && BattleModelManager.isAttack(param3,this.userVo,false) && userNewAttack1)
         {
            _loc4_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.param.skill4.buffId);
            if(_loc4_)
            {
               if(!skill_1)
               {
                  skill_1 = SkillModelManager.getIns().getSkillConfigVOByID(this.param.skill4.nextSkillId).clone();
               }
               skill_1.level = getSkillConfigVo(74).level;
               skill_1.level2 = getSkillConfigVo(74).level2;
               BattleModelManager.getIns().setAttackedTotalNum(this.userVo.entitieId,skill_1.id,0,this.userVo.type,this.userVo.campId);
               _loc7_ = param1.position.clone();
               if(RoleConfigVO(param1.manConfigVo).locateCenter)
               {
                  _loc7_.x += param1.direction * RoleConfigVO(param1.manConfigVo).locateCenter.x;
                  _loc7_.y += RoleConfigVO(param1.manConfigVo).locateCenter.y;
               }
               _skill41Target = param1;
               this.releaseSkc(skill_1,true,_loc7_);
               userNewAttack1 = false;
            }
         }
         if(param1 && param3 && _skillConfigVo2 && param3.id == _skillConfigVo2.id)
         {
            if(param1.manConfigVo.id == 3027)
            {
               return;
            }
            if(!_attackedBySkill2.hasOwnProperty(param1.Id))
            {
               _attackedBySkill2[param1.Id] = 1;
               _loc6_ = 0;
               while(_loc6_ < this.param.skill2.buffId.length)
               {
                  BuffModelManager.getIns().createBuff([this.param.skill2.buffId[_loc6_] * 100 + _skillConfigVo2.level],null,1,this.userVo);
                  _loc5_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.param.skill2.buffId[_loc6_] * 100 + _skillConfigVo2.level);
                  this._skill2buffs.push(_loc5_);
                  _loc6_++;
               }
            }
         }
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc5_:String = null;
         var _loc3_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc4_:Object = null;
         var _loc1_:Object = null;
         if(skillConfigVo && currentActionState == 71)
         {
            _loc5_ = skillConfigVo.param;
            _loc3_ = getKeydirs(22);
            _loc2_ = getKeydirs(21);
            _loc4_ = JSON.parse(_loc5_);
            _loc1_ = _loc4_[0];
            _loc1_.shootSpeedY = 0;
            if(_loc3_ || _loc2_)
            {
               _loc1_.shootSpeedY = _loc2_ ? param.skill1.shootSpeedY : -param.skill1.shootSpeedY;
            }
            skillConfigVo.param = JSON.stringify(_loc4_);
         }
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         var _loc1_:BuffVO = null;
         super.skill2();
         _skillConfigVo2 = skillConfigVo;
         while(this._skill2buffs.length > 0)
         {
            _loc1_ = this._skill2buffs.shift();
            if(_loc1_)
            {
               _loc1_.Destroy();
            }
         }
         _attackedBySkill2 = {};
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:SkillEntity = null;
         var _loc3_:Number = NaN;
         var _loc9_:Vector2D = null;
         var _loc8_:HorseVO = null;
         super.advanceTime(param1);
         if(_startFrame > 0)
         {
            _startFrame = _startFrame - 1;
            if(_startFrame <= 0)
            {
               _loc6_ = int(this.userVo.configVo.skills["aoyiSkill"].level);
               _loc11_ = 0;
               while(_loc11_ < this.param.buffs.length)
               {
                  BuffModelManager.getIns().createBuff([this.param.buffs[_loc11_] * 100 + _loc6_],null,1,this.userVo);
                  _loc11_++;
               }
            }
         }
         if(_aoyiKeyCd > 0)
         {
            _aoyiKeyCd -= param1;
         }
         var _loc4_:Number = 360 / param.skill3.speed * 33;
         var _loc7_:Boolean = false;
         _loc10_ = 0;
         while(_loc10_ < this.skill2s.length)
         {
            _loc5_ = this.skill2s[_loc10_];
            _loc2_ = _loc5_.sk;
            if(_loc2_.deleted)
            {
               this.skill2s.length = 0;
               return;
            }
            _loc5_.time -= param1;
            _loc3_ = Number(_loc5_.ang);
            _loc3_ += _loc4_;
            _loc5_.ang = _loc3_;
            _loc9_ = _loc5_.pos.clone();
            _loc9_.x = _loc9_.x + _loc5_.radiusX * Math.cos(3.141592653589793 / 180 * _loc3_);
            _loc9_.y += _loc5_.radiusY * Math.sin(3.141592653589793 / 180 * _loc3_);
            _loc2_.body.position.setxy(_loc9_.x,_loc9_.y);
            _loc7_ = true;
            if(_loc9_.y < _loc5_.pos.y)
            {
               _loc2_.setLayerIndex(9);
            }
            else
            {
               _loc2_.setLayerIndex(111);
            }
            if(_loc5_.time <= 0)
            {
               _loc2_.destory();
            }
            _loc10_++;
         }
         if(_shandianBoneTime > 0)
         {
            _shandianBoneTime -= param1;
            if(_shandianBoneTime <= 0)
            {
               _armature.getBone("shandian1").visible = false;
               _armature.getBone("shandian2").visible = false;
            }
         }
         if(_loc7_)
         {
            BattleMap.Ins.swapManLayerChild();
         }
         if(this.effect4_1SeekTotal > 0 && effect4_1Interval > 0 && _skill41Target)
         {
            effect4_1Interval -= param1;
            if(effect4_1Interval <= 0)
            {
               this.effect4_1Interval = this.param.skill4.effect4_1Interval || 776;
               this.effect4_1SeekTotal--;
               if(_effect4_1 && !_effect4_1.deleted && _effect4_1.body)
               {
                  _effect4_1.body.position.setxy(_skill41Target.position.x,_skill41Target.position.y);
               }
               if(_effect4_2 && !_effect4_2.deleted && _effect4_2.body)
               {
                  _effect4_2.body.position.setxy(_skill41Target.position.x,_skill41Target.position.y);
               }
            }
         }
         if(aoyiFrame > 0)
         {
            aoyiFrame = aoyiFrame - 1;
            if(aoyiFrame <= 0)
            {
               if(currentActionState == 756)
               {
                  _loc8_ = this.horsevo.nextHorse;
                  _loc8_.fatigue = this.horsevo.fatigue;
                  _loc8_.fatigueMax = this.horsevo.fatigueMax;
                  _loc8_.hp = this.userVo.hp;
                  _loc8_.hpMax = this.userVo.hpMax;
                  _loc8_.isWuShuan = false;
                  _loc8_.protectedData.build(_loc8_.cloneToObject());
                  if(_wingEntity)
                  {
                     _wingEntity.destroy();
                  }
                  BattleModelManager.getIns().removeEntityByUid(this.Id,true);
                  BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
                  ApplicationFacade.getInstance().sendNotification("cmdRoleEnterHorse",{
                     "user":this.userVo.parent,
                     "horse":_loc8_,
                     "horsePos":this.position.clone(),
                     "horseDir":this.direction
                  },"C");
                  BattleMap.Ins.swapManLayerChild();
               }
            }
         }
      }
      
      private function skill2CanMove() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < skill2CanMoveFrames.length)
         {
            _loc2_ = skill2CanMoveFrames[_loc3_][0] - 1;
            _loc1_ = skill2CanMoveFrames[_loc3_][1] - 1;
            if(_nowAnimation)
            {
               if(_nowAnimation.currentFrame >= _loc2_ && _nowAnimation.currentFrame <= _loc1_)
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         _skillConfigVo3 = skillConfigVo;
         var _loc1_:int = int(this.param.skill3.shootFrame || 14);
         GameFrame.juggler.delayCall(this._createSkill3,_loc1_ * 33);
      }
      
      private function _createSkill3() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         buildSkill3(this.param.skill3.radiusX,this.param.skill3.radiusY,this.param.skill3.count,this.param.skill3.time);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         _skillConfigVo4 = skillConfigVo;
         _armature.getBone("shandian1").visible = true;
         _armature.getBone("shandian2").visible = true;
         _shandianBoneTime = param.skill4.showBoneTime || 10000;
         userNewAttack1 = true;
      }
      
      override public function getSkillConfigVo(param1:int) : SkillConfigVO
      {
         var _loc4_:Boolean = false;
         var _loc3_:Vector.<BuffVO> = undefined;
         var _loc5_:int = 0;
         var _loc2_:BuffVO = null;
         if(param1 == 41 && userNewAttack1)
         {
            _loc3_ = this.getBufs();
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc5_];
               if(_loc2_.config.id == this.param.skill4.buffId)
               {
                  _loc4_ = true;
                  break;
               }
               _loc5_++;
            }
            if(_loc4_)
            {
               newAttackId = super.getSkillConfigVo(param1).subs[0].id;
               super.getSkillConfigVo(param1).subs[0].isAttack = true;
               return super.getSkillConfigVo(param1).subs[0];
            }
         }
         return super.getSkillConfigVo(param1);
      }
      
      private function buildSkill3(param1:int, param2:Number, param3:int, param4:Number) : void
      {
         var _loc14_:PlayerEntity = null;
         var _loc9_:Vector2D = null;
         var _loc11_:Vector2D = null;
         var _loc12_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc5_:SkillEntity = null;
         var _loc7_:Array = BattleModelManager.getIns().getManByBleed(this,[]);
         if(_loc7_.length > 0)
         {
            _loc14_ = _loc7_[_loc7_.length - 1];
            _loc9_ = _loc14_.position.clone();
         }
         if(!_loc9_)
         {
            _loc9_ = this.position.clone();
         }
         var _loc15_:SkillConfigVO = _skillConfigVo3;
         var _loc10_:int = 0;
         var _loc13_:Number = 360 / param3;
         var _loc6_:Number = 0;
         while(_loc10_ < param3)
         {
            _loc11_ = _loc9_.clone();
            _loc12_ = param1 * Math.cos(_loc6_);
            _loc8_ = param2 * Math.sin(_loc6_);
            _loc11_.x += _loc12_;
            _loc11_.y += _loc8_;
            _loc15_.arrow = 0;
            _loc5_ = addSKillEntity("effect3_1",_loc15_,_loc11_,true,this.userVo.campId);
            this.skill2s.push({
               "ang":_loc6_,
               "sk":_loc5_,
               "pos":Vector2D.weak(_loc9_.x,_loc9_.y),
               "radiusX":param1,
               "radiusY":param2,
               "time":param4
            });
            _loc10_++;
            _loc6_ += _loc13_;
         }
      }
      
      private function skill4_1() : void
      {
         var _loc1_:SkillConfigVO = null;
         var _loc2_:Number = NaN;
         for(var _loc3_:String in _manConfigVo.skills)
         {
            _loc1_ = _manConfigVo.skills[_loc3_];
            if(_loc1_ && _loc3_ != "effect4")
            {
               _loc2_ = _loc1_.cd * (this._skillConfigVo4.skillDefault + this._skillConfigVo4.horseSkillAdd * this._skillConfigVo4.getRealLevel);
               SimpleTextLog.getIns().log2("减cd=" + _loc2_);
               _loc1_.nowCD -= _loc2_;
               if(_loc1_.nowCD <= 0)
               {
                  _loc1_.nowCD = 0;
               }
            }
         }
      }
      
      override public function destory() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:SkillEntity = null;
         super.destory();
         _loc3_ = 0;
         while(_loc3_ < this.skill2s.length)
         {
            _loc2_ = this.skill2s[_loc3_];
            _loc1_ = _loc2_.sk;
            if(_loc1_.deleted)
            {
               this.skill2s.length = 0;
               return;
            }
            _loc1_.destory();
            _loc3_++;
         }
         this.skill2s.length = 0;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect4_1")
         {
            _effect4_1 = _loc14_;
            this.effect4_1Interval = this.param.skill4.effect4_1Interval || 776;
            this.effect4_1SeekTotal = 8;
         }
         else if(param1 == "effect4_2")
         {
            _effect4_2 = _loc14_;
         }
         return _loc14_;
      }
      
      override protected function getCdOk(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc5_:int = 0;
         var _loc3_:String = ActionState.getName(param1);
         var _loc4_:SkillConfigVO = _manConfigVo.skills[_loc3_];
         if(_loc4_)
         {
            _loc5_ = _loc4_.nowCD;
            _loc2_ = _loc5_ <= 0;
            if(_loc2_ && param1 == 756)
            {
               if(_aoyiKeyCd > 0)
               {
                  _loc2_ = false;
               }
            }
         }
         return _loc2_;
      }
      
      override public function skill(param1:int) : void
      {
         super.skill(param1);
         if(currentActionState == 756)
         {
            aoyiFrame = 21;
         }
      }
      
      private function getKeydirs(param1:uint) : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:int = userVo.keyBoard.getKeyCodeByAction(param1);
         if(_loc3_ > 0)
         {
            _loc2_ = keyboard.getKeyName(_loc3_);
            if(_loc2_ && keyboard.justPressed(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
   }
}

