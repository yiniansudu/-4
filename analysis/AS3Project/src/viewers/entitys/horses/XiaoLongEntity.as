package viewers.entitys.horses
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.ManModelManager;
   import models.managers.SkillModelManager;
   import models.vo.BuffVO;
   import models.vo.HorseVO;
   import models.vo.ManConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseInfoVo;
   import modules.ApplicationFacade;
   import viewers.container.BattleMap;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.E3027;
   
   public class XiaoLongEntity extends HorseEntity
   {
      
      private static const skill2CanMoveFrames:Array = [[11,25],[47,61],[82,99]];
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var param:Object;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var skill2s:Array = [];
      
      private var skill_1:SkillConfigVO;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _skill2buffs:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      private var aoyiFrame:int;
      
      private var _attackedBySkill2:Object = {};
      
      public function XiaoLongEntity()
      {
         super();
         _maxAttak = 43;
         this.param = {
            "skill1":{"maxDistance":400},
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
               "nextSkillId":1
            },
            "aoyi":{"horseId":1004800}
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
      }
      
      override protected function devHorseCanAttack2(param1:int = 41) : Boolean
      {
         return true;
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override public function getHurtEffect() : Armature
      {
         var _loc1_:Armature = this.getSkillArmatureAlone("attack1_4");
         _loc1_.animation.stop();
         _loc1_.animation.gotoAndPlay("attack1_4");
         return _loc1_;
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         super.setUserVo(param1,param2);
         this.getSkillConfigVo(41).new_addHurtEffect = true;
         if(this.getSkillConfigVo(42))
         {
            this.getSkillConfigVo(42).new_addHurtEffect = true;
         }
         if(this.getSkillConfigVo(43))
         {
            this.getSkillConfigVo(43).new_addHurtEffect = true;
         }
         if(this.getSkillConfigVo(61))
         {
            this.getSkillConfigVo(61).new_addHurtEffect = true;
         }
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc4_:BuffVO = null;
         var _loc7_:Vector2D = null;
         var _loc6_:int = 0;
         var _loc5_:BuffVO = null;
         super.attacked(param1,param2,param3);
         if(param1 && param1.getBufs() && BattleModelManager.isAttack(param3,this.userVo,false))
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
               this.releaseSkc(skill_1,true,_loc7_);
            }
         }
         if(param1 && param3 && _skillConfigVo2 && param3.id == _skillConfigVo2.id)
         {
            if(param1 is E3027)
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
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         var _loc1_:BuffVO = null;
         super.skill2();
         _skillConfigVo2 = skillConfigVo;
         _attackedBySkill2 = {};
         while(this._skill2buffs.length > 0)
         {
            _loc1_ = this._skill2buffs.shift();
            if(_loc1_)
            {
               _loc1_.Destroy();
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc9_:int = 0;
         var _loc5_:Object = null;
         var _loc11_:SkillEntity = null;
         var _loc3_:Number = NaN;
         var _loc10_:Vector2D = null;
         var _loc8_:RoleConfigVO = null;
         var _loc7_:HorseVO = null;
         var _loc4_:HorseInfoVo = null;
         var _loc2_:SkillConfigVO = null;
         _loc5_ = null;
         super.advanceTime(param1);
         var _loc12_:Number = 360 / param.skill3.speed * 33;
         var _loc6_:Boolean = false;
         _loc9_ = 0;
         while(_loc9_ < this.skill2s.length)
         {
            _loc5_ = this.skill2s[_loc9_];
            _loc11_ = _loc5_.sk;
            if(_loc11_.deleted)
            {
               this.skill2s.length = 0;
               return;
            }
            _loc5_.time -= param1;
            _loc3_ = Number(_loc5_.ang);
            _loc3_ += _loc12_;
            _loc5_.ang = _loc3_;
            _loc10_ = this.position.clone();
            _loc10_.x = _loc10_.x + _loc5_.radiusX * Math.cos(3.141592653589793 / 180 * _loc3_);
            _loc10_.y += _loc5_.radiusY * Math.sin(3.141592653589793 / 180 * _loc3_);
            _loc11_.body.position.setxy(_loc10_.x,_loc10_.y);
            _loc6_ = true;
            if(_loc10_.y < this.body.position.y)
            {
               _loc11_.setLayerIndex(this.layerIndex - (_loc9_ + 1));
            }
            else
            {
               _loc11_.setLayerIndex(this.layerIndex + (_loc9_ + 1));
            }
            if(_loc5_.time <= 0)
            {
               _loc11_.destory();
            }
            _loc9_++;
         }
         if(_loc6_)
         {
            BattleMap.Ins.swapManLayerChild();
         }
         if(aoyiFrame > 0)
         {
            aoyiFrame = aoyiFrame - 1;
            if(aoyiFrame <= 0)
            {
               BattleModelManager.getIns().removeEntityByUid(this.Id,true);
               BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
               _loc8_ = ManModelManager.getIns().getManById(param.aoyi.horseId,ManType.HORSE);
               if(this.horsevo.nextHorse)
               {
                  _loc7_ = this.horsevo.nextHorse;
               }
               else
               {
                  _loc7_ = new HorseVO();
                  _loc7_.buildFromObject(_loc8_);
                  _loc7_.enterState = -1;
                  _loc7_.configVo = _loc8_.clone();
                  _loc7_.type = ManType.HORSE;
                  _loc7_.charID = _loc8_.id;
                  _loc7_.entitieId = this.horsevo.entitieId;
                  _loc7_.userId = this.horsevo.userId;
               }
               _loc7_.fatigue = this.horsevo.fatigue;
               _loc7_.fatigueMax = this.horsevo.fatigueMax;
               _loc7_.hp = this.userVo.hp;
               _loc7_.hpMax = this.userVo.hpMax;
               _loc7_.critical = this.userVo.critical;
               _loc7_.level = this.userVo.level;
               _loc7_.hpMax = this.userVo.hpMax;
               _loc7_.atk = this.userVo.atk;
               _loc7_.walkSpeed = this.userVo.walkSpeed;
               _loc7_.magRes = this.userVo.magRes;
               _loc7_.critical = this.userVo.critical;
               _loc7_.dodge = this.userVo.dodge;
               _loc7_.guardian = this.userVo.guardian;
               _loc7_.lucky = this.userVo.lucky;
               _loc7_.reduceMagDef = this.userVo.reduceMagDef;
               _loc7_.toughness = this.userVo.toughness;
               _loc7_.hit = this.userVo.hit;
               _loc7_.level = this.userVo.level;
               _loc7_.experience = this.userVo.experience;
               _loc7_.protectedData.build(_loc7_.cloneToObject());
               if(!this.horsevo.nextHorse)
               {
                  _loc4_ = this.horsevo.hosrseInfo;
                  _loc7_.hosrseInfo = this.horsevo.hosrseInfo;
                  this.horsevo.nextHorse = _loc7_;
                  _loc7_.nextHorse = this.horsevo;
               }
               for(var _loc13_:String in _loc7_.configVo.skills)
               {
                  _loc2_ = _loc7_.configVo.skills[_loc13_];
                  _loc5_ = this.userVo.configVo.skills[_loc13_];
                  if(_loc5_)
                  {
                     _loc2_.level = _loc5_.level;
                     _loc2_.level2 = _loc5_.level + 10;
                     _loc2_.updateBuff();
                     _loc2_.nowCD = 0;
                  }
               }
               if(_wingEntity)
               {
                  _wingEntity.destroy();
               }
               ApplicationFacade.getInstance().sendNotification("cmdRoleEnterHorse",{
                  "user":this.userVo.parent,
                  "horse":_loc7_,
                  "horsePos":this.position.clone(),
                  "horseDir":this.direction
               },"C");
               BattleMap.Ins.swapManLayerChild();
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
         buildSkill2(this.param.skill3.radiusX,this.param.skill3.radiusY,this.param.skill3.count,this.param.skill3.time);
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         _skillConfigVo4 = skillConfigVo;
      }
      
      private function buildSkill2(param1:int, param2:Number, param3:int, param4:Number) : void
      {
         var _loc12_:Vector2D = null;
         var _loc11_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc5_:SkillEntity = null;
         var _loc9_:SkillConfigVO = _skillConfigVo3;
         var _loc10_:int = 0;
         var _loc7_:Number = 360 / param3;
         var _loc6_:Number = 0;
         while(_loc10_ < param3)
         {
            _loc12_ = this.position.clone();
            _loc11_ = param1 * Math.cos(_loc6_);
            _loc8_ = param2 * Math.sin(_loc6_);
            _loc12_.x += _loc11_;
            _loc12_.y += _loc8_;
            _loc9_.arrow = 0;
            _loc5_ = addSKillEntity("effect3_1",_loc9_,_loc12_,true,this.userVo.campId);
            this.skill2s.push({
               "ang":_loc6_,
               "sk":_loc5_,
               "pos":Vector2D.weak(this.position.x,this.position.y),
               "radiusX":param1,
               "radiusY":param2,
               "time":param4
            });
            _loc10_++;
            _loc6_ += _loc7_;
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
      
      override public function skill(param1:int) : void
      {
         super.skill(param1);
         if(currentActionState == 756)
         {
            aoyiFrame = 21;
         }
      }
      
      override public function onGetLocalPositionBySkillMove(param1:PlayerEntity, param2:Vector2D) : Vector2D
      {
         var _loc3_:Number = NaN;
         if(currentActionState == 71)
         {
            if(!param1)
            {
               return null;
            }
            _loc3_ = this.position.dist(param1.position);
            if(_loc3_ > 400)
            {
               return null;
            }
         }
         return param2;
      }
   }
}

