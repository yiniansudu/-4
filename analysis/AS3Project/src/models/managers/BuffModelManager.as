package models.managers
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Singleton;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.PropertyName;
   import models.configs.CommonConfig;
   import models.proxys.BuffProxy;
   import models.vo.BuffConfigVO;
   import models.vo.BuffSceneVo;
   import models.vo.BuffVO;
   import models.vo.PetUserVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.pet.PetSkillVo;
   import modules.ApplicationFacade;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class BuffModelManager extends Singleton implements IAnimatable
   {
      
      public static const USE_LOCAL:Boolean = true;
      
      private var _buffs:Vector.<BuffConfigVO>;
      
      private var _instBuffs:Dictionary = new Dictionary();
      
      private var _inheritBuffs:Array = [];
      
      public function BuffModelManager()
      {
         super();
         _buffs = new Vector.<BuffConfigVO>();
      }
      
      public static function getIns() : BuffModelManager
      {
         return Singleton.getIns(BuffModelManager);
      }
      
      public function addBuff(param1:BuffConfigVO) : void
      {
         _buffs.push(param1);
      }
      
      public function getBuffById(param1:int) : BuffConfigVO
      {
         var _loc4_:int = 0;
         var _loc3_:BuffConfigVO = null;
         if(param1 == 0)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _buffs.length)
         {
            _loc3_ = _buffs[_loc4_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         var _loc2_:BuffConfigVO = BuffProxy(ApplicationFacade.getInstance().retrieveProxy("BuffProxy")).getConfigVoById(param1);
         if(_loc2_)
         {
            addBuff(_loc2_);
            return _loc2_;
         }
         throw new Error("找不到buff=" + param1);
      }
      
      public function getBuffByType(param1:int) : Vector.<BuffConfigVO>
      {
         var _loc4_:int = 0;
         var _loc3_:BuffConfigVO = null;
         var _loc2_:Vector.<BuffConfigVO> = new Vector.<BuffConfigVO>();
         _loc4_ = 0;
         while(_loc4_ < _buffs.length)
         {
            _loc3_ = _buffs[_loc4_];
            if(_loc3_.type == param1)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function clearAllBuff() : void
      {
         for(var _loc1_:String in _instBuffs)
         {
            removeEntityBuffs(Number(_loc1_));
         }
         _instBuffs = new Dictionary();
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:BuffVO = null;
         var _loc4_:int = 0;
         for each(var _loc3_:Array in _instBuffs)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc4_];
               updateBuff(_loc2_,param1);
               _loc4_++;
            }
         }
      }
      
      public function updateBuffNow(param1:BuffVO, param2:Number) : void
      {
         this.updateBuff(param1,param2);
      }
      
      private function updateBuff(param1:BuffVO, param2:Number) : void
      {
         var _loc15_:UserVO = null;
         var _loc12_:UserVO = null;
         var _loc14_:* = NaN;
         var _loc5_:Object = null;
         var _loc10_:Number = NaN;
         var _loc17_:int = 0;
         var _loc13_:int = 0;
         var _loc16_:Array = null;
         var _loc6_:Number = NaN;
         _loc13_ = 0;
         var _loc9_:int = 0;
         _loc14_ = undefined;
         var _loc3_:Number = NaN;
         _loc3_ = NaN;
         var _loc21_:int = 0;
         var _loc20_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Array = null;
         _loc6_ = NaN;
         var _loc19_:SkillConfigVO = null;
         var _loc4_:Number = NaN;
         param1.time += param2;
         param1.currTime += param2;
         var _loc18_:int = 0;
         var _loc22_:Entity = BattleModelManager.getIns().getPlayerByEntityId(param1.attackId);
         var _loc11_:Entity = BattleModelManager.getIns().getPlayerByEntityId(param1.targetId);
         _loc12_ = param1.attUserVo;
         _loc15_ = param1.userVo;
         if(!_loc15_)
         {
            return;
         }
         if(param1.time >= param1.interval)
         {
            param1.time -= param1.config.interval;
            param1.totalTime -= param1.config.interval;
            if(param1.config.interval == 0 && param1.config.time > 0)
            {
               param1.interval = param1.totalTime * 2;
            }
            if(param1.config.type == 8)
            {
               if(param1.config.id == 8013901)
               {
                  _loc5_ = _loc15_.suitAttribute;
                  param1.oldData = {};
                  for(var _loc23_:String in _loc5_)
                  {
                     _loc14_ = Number(_loc5_[_loc23_]);
                     param1.oldData[_loc23_] = _loc14_;
                     _loc15_[_loc23_] += _loc14_;
                     _loc15_.protectedData.updateV(_loc23_,_loc14_);
                  }
               }
               if(param1.config.attributeT == "hp")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.atk + param1.config.attributeV2;
                  if(_loc15_.isPk || _loc15_.isQc)
                  {
                     _loc14_ *= CommonConfig.pkReHpRate;
                  }
                  _loc14_ = checkCanNotUpdateHp(_loc15_,_loc14_);
                  _loc14_ = _loc15_.getHpValue(_loc14_);
                  if(_loc14_ < 0)
                  {
                     if(_loc11_ && _loc11_ is PlayerEntity)
                     {
                        _loc14_ *= PlayerEntity(_loc11_).getBuff89V1();
                     }
                  }
                  _loc15_.updateHP(_loc14_,false);
                  if(isNaN(_loc15_.buff_reduce_hpPer))
                  {
                     _loc15_.buff_reduce_hpPer = 1;
                  }
                  if(_loc18_ < 0)
                  {
                     _loc18_ *= _loc15_.buff_reduce_hpPer;
                     _loc18_ = this.reduce_debuff_per(_loc18_,_loc15_);
                     _loc15_.buff_reduce_hpTotal += _loc18_;
                  }
                  ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
                     "userVo":_loc15_,
                     "hp":_loc14_,
                     "from":"t4"
                  });
               }
               else if(param1.config.attributeT == "mp")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.mpMax + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  if(param1.config.type == 8)
                  {
                     _loc15_.updateMp(_loc14_,true);
                  }
                  else
                  {
                     _loc15_.updateMp(_loc14_,false);
                  }
               }
               else if(param1.config.attributeT == "hpMax")
               {
                  _loc14_ = param1.config.attributeV1 + param1.config.attributeV2;
                  if(_loc15_.isPk || _loc15_.isQc)
                  {
                  }
                  _loc10_ = _loc15_.hpMax + _loc14_;
                  if(_loc10_ < 1)
                  {
                     _loc10_ = -_loc15_.hpMax + 1;
                  }
                  else
                  {
                     _loc10_ = _loc14_;
                  }
                  param1.oldData = _loc10_;
                  _loc15_.hpMax += _loc10_;
                  _loc15_.protectedData.updateV("hpMax",_loc10_);
                  _loc14_ = checkCanNotUpdateHp(_loc15_,_loc10_);
                  _loc14_ = _loc15_.getHpValue(_loc14_);
                  _loc15_.updateHP(_loc14_,false);
                  ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
                     "userVo":_loc15_,
                     "hp":_loc14_,
                     "from":"t5"
                  });
               }
               else if(param1.config.attributeT == "mpMax")
               {
                  _loc14_ = param1.config.attributeV1 + param1.config.attributeV2;
                  _loc17_ = _loc15_.mpMax + _loc14_;
                  if(_loc17_ < 1)
                  {
                     _loc17_ = -_loc15_.mpMax + 1;
                  }
                  else
                  {
                     _loc17_ = _loc14_;
                  }
                  param1.oldData = _loc17_;
                  _loc15_.mpMax += _loc17_;
                  _loc15_.protectedData.updateV("mpMax",_loc17_);
                  _loc14_ = _loc17_;
                  if(param1.config.type == 8)
                  {
                     _loc15_.updateMp(_loc14_,true);
                  }
                  else
                  {
                     _loc15_.updateMp(_loc14_,false);
                  }
               }
               else if(param1.config.attributeT == "reHP")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.reHP + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  _loc14_ = int(_loc14_);
                  param1.oldData = _loc14_;
                  _loc15_.reHP += _loc14_;
                  _loc15_.protectedData.updateV("reHP",_loc14_);
               }
               else if(param1.config.attributeT == "reMP")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.reMP + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  _loc14_ = int(_loc14_);
                  param1.oldData = _loc14_;
                  _loc15_.reMP += _loc14_;
                  _loc15_.protectedData.updateV("reMP",_loc14_);
               }
               else if(param1.config.attributeT == "critical")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.critical + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  _loc15_.critical += _loc14_;
                  _loc15_.protectedData.updateV("critical",_loc14_);
               }
               else if(param1.config.attributeT == "dodge")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.dodge + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  SimpleTextLog.getIns().log2("buffvo.dodge=" + _loc14_,_loc15_.dodge);
                  _loc15_.dodge += _loc14_;
                  SimpleTextLog.getIns().log2("u.dodge=" + _loc15_.dodge);
                  _loc15_.protectedData.updateV("dodge",_loc14_);
                  if(_loc15_ is PetUserVO)
                  {
                     PetUserVO(_loc15_).petInfo.petConfigVo.dodge = PetUserVO(_loc15_).petInfo.petConfigVo.dodge + _loc14_;
                  }
               }
               else if(param1.config.attributeT == "lucky")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.lucky + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  _loc15_.lucky += _loc14_;
                  _loc15_.protectedData.updateV("lucky",_loc14_);
               }
               else if(param1.config.attributeT == "phyDef")
               {
                  if(_loc15_.phyDef < 0)
                  {
                     _loc14_ = param1.config.attributeV2;
                  }
                  else
                  {
                     _loc14_ = param1.config.attributeV1 * _loc15_.phyDef + param1.config.attributeV2;
                  }
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  SimpleTextLog.getIns().log2("add v.phyDef",_loc14_);
                  _loc15_.phyDef += _loc14_;
                  SimpleTextLog.getIns().log2("add u.phyDef",_loc15_.phyDef);
                  _loc15_.protectedData.updateV("phyDef",_loc14_);
               }
               else if(param1.config.attributeT == "magRes")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.magRes + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  _loc15_.magRes += _loc14_;
                  _loc15_.protectedData.updateV("magRes",_loc14_);
                  SimpleTextLog.getIns().log2("add u.magRes",_loc15_.magRes);
               }
               else if(param1.config.attributeT == "atk")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.atk + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  _loc15_.atk += _loc14_;
                  _loc15_.protectedData.updateV("atk",_loc14_);
               }
               else if(param1.config.attributeT == "hit")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.hit + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  _loc15_.hit += _loc14_;
                  _loc15_.protectedData.updateV("hit",_loc14_);
                  if(_loc15_ is PetUserVO)
                  {
                     PetUserVO(_loc15_).petInfo.petConfigVo.hit = PetUserVO(_loc15_).petInfo.petConfigVo.hit + _loc14_;
                  }
               }
               else if(param1.config.attributeT == "reduceMagDef")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.reduceMagDef + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  _loc15_.reduceMagDef += _loc14_;
                  _loc15_.protectedData.updateV("reduceMagDef",_loc14_);
                  if(_loc15_ is PetUserVO)
                  {
                     PetUserVO(_loc15_).petInfo.petConfigVo.reduceMagDef = PetUserVO(_loc15_).petInfo.petConfigVo.reduceMagDef + _loc14_;
                  }
               }
               else if(param1.config.attributeT == "toughness")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.toughness + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  _loc15_.toughness += _loc14_;
                  _loc15_.protectedData.updateV("toughness",_loc14_);
               }
               else if(param1.config.attributeT == "guardian")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.guardian + param1.config.attributeV2;
                  _loc14_ = this.reduce_debuff_per(_loc14_,_loc15_);
                  param1.oldData = _loc14_;
                  _loc15_.guardian += _loc14_;
                  _loc15_.protectedData.updateV("guardian",_loc14_);
               }
               else if(param1.config.attributeT == "suckBlood" || param1.config.attributeT == "backLash")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.suckBlood + param1.config.attributeV2;
                  param1.value = _loc14_;
                  _loc15_.updatePropertyByBuff(_loc14_,param1.config.attributeT);
               }
               else if(param1.config.attributeT == "sprint")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.allSprint + param1.config.attributeV2;
                  param1.value = _loc14_;
                  _loc15_.updatePropertyByBuff(_loc14_,param1.config.attributeT);
                  if(_loc11_ && _loc11_ is RoleEntity)
                  {
                     RoleEntity(_loc11_).updateWalk_Run_Jump();
                  }
               }
               ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc15_);
            }
            else if(param1.config.type == 5)
            {
               if(param1.config.attributeT == "hp")
               {
                  _loc14_ = -(param1.config.attributeV1 * _loc15_.hpMax * _loc15_.getCalDamageHpper() + param1.config.attributeV2);
                  if(isNaN(param1.config.attributeV3) == false)
                  {
                     _loc14_ = -(_loc12_.atk * param1.config.attributeV3);
                  }
                  _loc18_ += _loc14_;
                  if(param1.config.stackMax > 0)
                  {
                     _loc13_ = 0;
                     while(_loc13_ < param1.children.length)
                     {
                        _loc14_ = -(param1.config.attributeV1 * _loc15_.hpMax * _loc15_.getCalDamageHpper() + param1.config.attributeV2);
                        if(isNaN(param1.config.attributeV3) == false)
                        {
                           _loc14_ = -(_loc12_.atk * param1.config.attributeV3);
                        }
                        _loc18_ += _loc14_;
                        _loc13_++;
                     }
                  }
                  if(_loc18_ < 0 && _loc15_.reduceChiXiShangHaiBuff)
                  {
                     _loc18_ = _loc18_ * _loc15_.reduceChiXiShangHaiBuff.config.attributeV1 + _loc15_.reduceChiXiShangHaiBuff.config.attributeV2;
                  }
                  else if(_loc18_ > 0)
                  {
                     _loc18_ = _loc15_.getHpValue(_loc18_);
                  }
                  if(isNaN(_loc15_.buff_reduce_hpPer))
                  {
                     _loc15_.buff_reduce_hpPer = 1;
                  }
                  if(_loc18_ < 0)
                  {
                     _loc18_ *= _loc15_.buff_reduce_hpPer;
                     if(_loc15_.propertyVo && param1.config.attributeV1 > 0)
                     {
                        _loc18_ *= _loc15_.propertyVo.reduce_hp_damge_per;
                     }
                     if(_loc11_ && _loc11_ is PlayerEntity)
                     {
                        _loc18_ *= PlayerEntity(_loc11_).getBuff89V1();
                     }
                     else if(_loc15_.propertyVo && param1.config.attributeV1 == 0 && param1.config.attributeV2 > 0 && _loc12_ && _loc12_.type == "pet")
                     {
                        SimpleTextLog.getIns().log2("受到宠物的伤害提高==","u.propertyVo.reduce_hp_damge_petsBuff_per=" + _loc15_.propertyVo.reduce_hp_damge_petsBuff_per,"tv=" + _loc18_);
                        _loc18_ *= _loc15_.propertyVo.reduce_hp_damge_petsBuff_per;
                     }
                     if(_loc11_ && _loc18_ < 0)
                     {
                        _loc16_ = _loc11_.reduceHuDunHp(Math.abs(_loc18_));
                        _loc6_ = Number(_loc16_[1]);
                        if(_loc6_ > 0)
                        {
                           BattleModelManager.showDiDanHp(_loc6_,_loc11_);
                        }
                        _loc18_ = -_loc16_[0];
                     }
                     _loc15_.buff_reduce_hpTotal += _loc18_;
                  }
                  if(_loc18_ < 0)
                  {
                     _loc15_.loseHP += Math.abs(_loc18_);
                  }
                  _loc15_.updateHP(_loc18_,false);
                  if(_loc18_ != 0)
                  {
                     ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
                        "userVo":_loc15_,
                        "hp":_loc18_,
                        "from":"t6"
                     });
                  }
               }
               else if(param1.config.attributeT == "mp")
               {
                  _loc14_ = -(param1.config.attributeV1 * _loc15_.mpMax + param1.config.attributeV2);
                  _loc18_ += _loc14_;
                  if(param1.config.stackMax > 0)
                  {
                     _loc13_ = 0;
                     while(_loc13_ < param1.children.length)
                     {
                        _loc14_ = -(param1.config.attributeV1 * _loc15_.mpMax + param1.config.attributeV2);
                        _loc18_ += _loc14_;
                        _loc13_++;
                     }
                  }
                  _loc15_.updateMp(_loc18_,true);
               }
               ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc15_);
            }
            else if(param1.config.type == 16)
            {
               if(_loc12_)
               {
                  if(param1.config.attributeT == "hp")
                  {
                     _loc14_ = -(param1.config.attributeV1 * _loc12_.atk + param1.config.attributeV2);
                     _loc18_ += _loc14_;
                     _loc9_ = 0;
                     while(_loc9_ < param1.children.length)
                     {
                        _loc14_ = -(param1.config.attributeV1 * _loc12_.atk + param1.config.attributeV2);
                        _loc18_ += _loc14_;
                        _loc9_++;
                     }
                  }
                  if(isNaN(_loc15_.buff_reduce_hpPer))
                  {
                     _loc15_.buff_reduce_hpPer = 1;
                  }
                  if(_loc18_ < 0)
                  {
                     _loc18_ *= _loc15_.buff_reduce_hpPer;
                     if(_loc11_ && _loc11_ is PlayerEntity)
                     {
                        _loc18_ *= PlayerEntity(_loc11_).getBuff89V1();
                     }
                     _loc15_.buff_reduce_hpTotal += _loc18_;
                  }
                  _loc15_.updateHP(_loc18_,false);
                  if(_loc18_ < 0)
                  {
                     _loc15_.loseHP += Math.abs(_loc18_);
                  }
                  ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc15_);
                  ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
                     "userVo":_loc15_,
                     "hp":_loc18_,
                     "from":"t7"
                  });
               }
            }
            else if(param1.config.type == 98)
            {
               _loc18_ = 0;
               if(param1.config.attributeT == "hp")
               {
                  _loc14_ = -(param1.config.attributeV1 * _loc15_.allhpMax * _loc15_.getCalDamageHpper() + param1.config.attributeV2);
                  _loc18_ += _loc14_;
               }
               if(isNaN(_loc15_.buff_reduce_hpPer))
               {
                  _loc15_.buff_reduce_hpPer = 1;
               }
               if(_loc15_.hp / _loc15_.allhpMax < param1.config.attributeV3)
               {
                  _loc18_ = 0;
                  del(param1);
               }
               if(_loc18_ < 0)
               {
                  _loc18_ *= _loc15_.buff_reduce_hpPer;
                  if(_loc11_ && _loc11_ is PlayerEntity)
                  {
                     _loc18_ *= PlayerEntity(_loc11_).getBuff89V1();
                  }
                  _loc15_.buff_reduce_hpTotal += _loc18_;
               }
               SimpleTextLog.getIns().log2("buff98","tv=" + _loc18_);
               _loc15_.updateHP(_loc18_,false);
               if(_loc18_ < 0)
               {
                  _loc15_.loseHP += Math.abs(_loc18_);
               }
               ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc15_);
               ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
                  "userVo":_loc15_,
                  "hp":_loc18_,
                  "from":"t7"
               });
            }
            else if(param1.config.type == 21)
            {
               if(param1.config.attributeT == "speed")
               {
                  _loc14_ = param1.config.attributeV1 * _loc15_.walkSpeed;
                  if(_loc15_ is PetUserVO)
                  {
                     PetUserVO(_loc15_).petInfo.petConfigVo.xMove = PetUserVO(_loc15_).petInfo.petConfigVo.xMove + int(_loc14_);
                  }
               }
            }
            else if(param1.config.type == 47)
            {
               if(param1.config.attributeT == "hpMax")
               {
                  _loc14_ = param1.config.attributeV1;
                  _loc15_.hpMax2 = _loc14_;
                  _loc15_.updateHP(_loc14_,false);
                  _loc15_.reHpMx = 0;
                  ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
                     "userVo":_loc15_,
                     "hp":_loc14_,
                     "from":"b47"
                  });
               }
               _loc15_.canNotEnterHore = true;
            }
            else if(param1.config.type == 73)
            {
               if(isNaN(param1.value))
               {
                  param1.value = 0;
               }
               _loc15_.updatePropertyBySoul(-param1.value,"atk");
               _loc3_ = _loc15_.hp / _loc15_.allhpMax;
               _loc3_ = Math.max(_loc3_,0.3);
               param1.value = (1 - _loc3_) * param1.config.attributeV1 + param1.config.attributeV2;
               param1.value *= _loc15_.atk;
               _loc15_.updatePropertyBySoul(param1.value,"atk");
            }
            else if(param1.config.type == 62)
            {
               if(isNaN(param1.value))
               {
                  param1.value = 0;
               }
               _loc15_.updatePropertyBySoul(-param1.value,"lastDamageRate");
               _loc3_ = _loc15_.hp / _loc15_.allhpMax;
               _loc3_ = Math.max(_loc3_,0.3);
               param1.value = (1 - _loc3_) * param1.config.attributeV1;
               _loc15_.updatePropertyBySoul(param1.value,"lastDamageRate");
            }
            else if(param1.config.type == 69)
            {
               SimpleTextLog.getIns().log2("BuffType.SOUL_ADD_SOAR id=",param1.config.id,"value=");
               param1.value = param1.config.attributeV1;
               if(isNaN(param1.value))
               {
                  param1.value = 0;
               }
               _loc15_.updatePropertyBySoul(param1.value,"soar");
               if(_loc11_ && _loc11_ is RoleEntity)
               {
                  RoleEntity(_loc11_).updateWalk_Run_Jump();
               }
            }
            else if(param1.config.type == 68)
            {
               SimpleTextLog.getIns().log2("BuffType.SOUL_ADD_SPRINT id=",param1.config.id);
               param1.value = param1.config.attributeV1;
               if(isNaN(param1.value))
               {
                  param1.value = 0;
               }
               _loc15_.updatePropertyBySoul(param1.value,"sprint");
               if(_loc11_ && _loc11_ is RoleEntity)
               {
                  RoleEntity(_loc11_).updateWalk_Run_Jump();
               }
            }
            else if(param1.config.type == 70)
            {
               SimpleTextLog.getIns().log2("BuffType.SOUL_ADD_HORSE_Fatigue id=",param1.config.id);
               param1.value = param1.config.attributeV1;
               if(isNaN(param1.value))
               {
                  param1.value = 0;
               }
               _loc15_.updatePropertyBySoul(param1.value,PropertyName.horseFatigue);
            }
            else if(param1.config.type == 51 || param1.config.type == 52 || param1.config.type == 53 || param1.config.type == 54)
            {
               _loc21_ = param1.children.length + 1;
               _loc20_ = BattleModelManager.getIns().getRandom();
               _loc20_ = BattleModelManager.calDamageLuck(_loc20_,param1.attUserVo.alllucky);
               _loc7_ = 1 - Math.max(0,param1.userVo.allmagRes - param1.attUserVo.reduceMagDef);
               _loc18_ = param1.config.attributeV1 * _loc20_ * _loc7_ * _loc21_;
               if(PlayerEntity(_loc11_))
               {
                  78;
                  _loc18_ *= PlayerEntity(_loc11_).getBuff78sV1();
                  _loc18_ = int(PlayerEntity(_loc11_).OnCalDamage(_loc18_,_loc12_,null));
               }
               _loc18_ *= -1;
               _loc18_ = _loc18_ * param1.userVo.xingMoRatio;
               _loc18_ = Math.ceil(_loc18_);
               SimpleTextLog.getIns().log2("stackNum=",_loc21_,"pomo=" + _loc7_,"tv=",_loc18_,param1.userVo.allmagRes);
               param1.value = _loc18_;
               if(isNaN(_loc15_.buff_reduce_hpPer))
               {
                  _loc15_.buff_reduce_hpPer = 1;
               }
               if(_loc18_ < 0)
               {
                  if(_loc11_ && _loc11_ is PlayerEntity)
                  {
                     _loc18_ *= PlayerEntity(_loc11_).getBuff89V1();
                  }
               }
               if(_loc11_)
               {
                  _loc8_ = _loc11_.reduceHuDunHp(_loc18_);
                  _loc18_ = int(_loc8_[0]);
                  _loc6_ = Number(_loc8_[1]);
                  if(_loc6_ > 0)
                  {
                     BattleModelManager.showDiDanHp(_loc6_,_loc11_);
                  }
               }
               if(_loc18_ < 0)
               {
                  _loc15_.loseHP += Math.abs(_loc18_);
               }
               _loc15_.updateHP(_loc18_,false);
               ApplicationFacade.getInstance().sendNotification("nfEntityHurtAuto",{
                  "userVo":_loc15_,
                  "hp":_loc18_,
                  "from":"51"
               });
               if(_loc18_ < 0)
               {
                  _loc19_ = new SkillConfigVO();
                  _loc19_.id = param1.config.id;
                  _loc19_.name = param1.config.name;
                  BattleModelManager.getIns().addBuffAttackInfo(-_loc18_,_loc19_,param1.attUserVo,param1.userVo);
               }
            }
            else if(param1.config.type == 86)
            {
               if(_loc11_ && _loc11_ is RoleEntity)
               {
                  _loc4_ = RoleEntity(_loc11_).userVo[param1.config.attributeT] * param1.config.attributeV1 + param1.attUserVo[param1.config.attributeT] * param1.config.attributeV2;
                  _loc4_ = this.reduce_debuff_per(_loc4_,RoleEntity(_loc11_).userVo);
                  RoleEntity(_loc11_).userVo[param1.config.attributeT] += _loc4_;
                  RoleEntity(_loc11_).userVo.protectedData.updateV(param1.config.attributeT,_loc4_);
                  SimpleTextLog.getIns().log2("buff" + param1.config.id,param1.config.attributeT + "=" + _loc4_);
                  param1.value = _loc4_;
               }
            }
         }
         if(param1.children && param1.children.length > 0)
         {
            param1.advanceTime(param2);
            if(param1.config.changeType == 32 || param1.config.changeType == 33)
            {
               param1.advanceTimeChildren(param2);
            }
            if(param1.config.changeType == 32)
            {
               if(param1.config.type == 91)
               {
                  if(param1.children && param1.children.length + 1 >= param1.config.attributeV1)
                  {
                     BuffModelManager.getIns().createBuff([param1.config.attributeV2],null,1,param1.userVo);
                     del(param1);
                  }
               }
            }
         }
         if(param1.time >= param1.totalTime && param1.forever == false)
         {
            del(param1);
         }
      }
      
      private function reduce_debuff_per(param1:Number, param2:UserVO) : Number
      {
         if(param1 < 0 && param2.propertyVo)
         {
            param1 *= param2.propertyVo.reduce_debuff_per;
         }
         return param1;
      }
      
      private function checkCanNotUpdateHp(param1:UserVO, param2:int) : int
      {
         if(param1.isDie)
         {
            return 0;
         }
         if(param2 < 0)
         {
            return param2;
         }
         if(param1.canAddHp == false)
         {
            return 0;
         }
         return param2;
      }
      
      private function getHpMax(param1:UserVO, param2:int) : Number
      {
         if(param1.isDie)
         {
            return 0;
         }
         var _loc3_:Number = param1.hpMax + param2;
         if(_loc3_ < 1)
         {
            _loc3_ = 1;
         }
         return _loc3_;
      }
      
      private function getMpMax(param1:UserVO, param2:int) : int
      {
         if(param1.isDie)
         {
            return 0;
         }
         var _loc3_:int = param1.mpMax + param2;
         if(_loc3_ < 1)
         {
            _loc3_ = 1;
         }
         return _loc3_;
      }
      
      public function del(param1:BuffVO) : void
      {
         var _loc9_:int = 0;
         var _loc3_:UserVO = null;
         var _loc2_:Number = NaN;
         var _loc4_:Object = null;
         var _loc5_:String = param1.name;
         var _loc7_:Array = _instBuffs[_loc5_];
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            if(BuffVO(_loc7_[_loc9_]).id == param1.id)
            {
               _loc7_.splice(_loc9_,1);
               break;
            }
            _loc9_++;
         }
         param1.Destroy();
         ApplicationFacade.getInstance().sendNotification("cmdBuffDel",param1);
         var _loc6_:Entity = BattleModelManager.getIns().getPlayerByEntityId(param1.targetId);
         _loc3_ = param1.userVo;
         if(param1.config.id == 8013901)
         {
            _loc4_ = param1.oldData;
            for(var _loc8_:String in _loc4_)
            {
               _loc2_ = Number(_loc4_[_loc8_]);
               _loc3_[_loc8_] -= _loc2_;
               _loc3_.protectedData.updateV(_loc8_,-_loc2_);
               trace("删除",_loc8_,_loc2_);
            }
            trace("删除");
         }
         if(param1.config.type == 86)
         {
            var _loc11_:String = param1.config.attributeT;
            var _loc10_:Number = _loc3_[_loc11_] + -param1.value;
            _loc3_[_loc11_] = _loc10_;
            _loc3_.protectedData.updateV(param1.config.attributeT,-param1.value);
         }
         else if(param1.config.attributeT == "phyDef")
         {
            _loc2_ = Number(param1.oldData);
            SimpleTextLog.getIns().log2("del v.phyDef",_loc2_);
            _loc3_.phyDef -= _loc2_;
            SimpleTextLog.getIns().log2("del u.phyDef",_loc3_.phyDef);
            _loc3_.protectedData.updateV("phyDef",-_loc2_);
         }
         else if(param1.config.attributeT == "magRes")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.magRes -= _loc2_;
            _loc3_.protectedData.updateV("magRes",-_loc2_);
            SimpleTextLog.getIns().log2("del u.magRes",_loc3_.magRes);
         }
         else if(param1.config.attributeT == "atk")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.atk -= _loc2_;
            _loc3_.protectedData.updateV("atk",-_loc2_);
         }
         else if(param1.config.attributeT == "reMP")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.reMP -= _loc2_;
            _loc3_.protectedData.updateV("reMP",-_loc2_);
         }
         else if(param1.config.attributeT == "reHP")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.reHP -= _loc2_;
            _loc3_.protectedData.updateV("reHP",-_loc2_);
         }
         else if(param1.config.attributeT == "hpMax")
         {
            _loc2_ = Number(param1.oldData);
            _loc2_ = -_loc2_;
            _loc3_.hpMax += _loc2_;
            _loc3_.protectedData.updateV("hpMax",_loc2_);
         }
         else if(param1.config.attributeT == "mpMax")
         {
            _loc2_ = Number(param1.oldData);
            _loc2_ = -_loc2_;
            _loc3_.mpMax += _loc2_;
            _loc3_.protectedData.updateV("mpMax",_loc2_);
         }
         else if(param1.config.attributeT == "critical")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.critical -= _loc2_;
            _loc3_.protectedData.updateV("critical",-_loc2_);
         }
         else if(param1.config.attributeT == "dodge")
         {
            _loc2_ = Number(param1.oldData);
            SimpleTextLog.getIns().log2("buffvo.dodge=" + _loc2_,_loc3_.dodge);
            _loc3_.dodge -= _loc2_;
            SimpleTextLog.getIns().log2("u.dodge=" + _loc3_.dodge);
            _loc3_.protectedData.updateV("dodge",-_loc2_);
            if(_loc3_ is PetUserVO)
            {
               PetUserVO(_loc3_).petInfo.petConfigVo.dodge = PetUserVO(_loc3_).petInfo.petConfigVo.dodge - _loc2_;
            }
         }
         else if(param1.config.attributeT == "lucky")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.lucky -= _loc2_;
            _loc3_.protectedData.updateV("lucky",-_loc2_);
         }
         else if(param1.config.attributeT == "hit")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.hit -= _loc2_;
            _loc3_.protectedData.updateV("hit",-_loc2_);
            if(_loc3_ is PetUserVO)
            {
               PetUserVO(_loc3_).petInfo.petConfigVo.hit = PetUserVO(_loc3_).petInfo.petConfigVo.hit - _loc2_;
            }
         }
         else if(param1.config.attributeT == "reduceMagDef")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.reduceMagDef -= _loc2_;
            _loc3_.protectedData.updateV("reduceMagDef",-_loc2_);
            if(_loc3_ is PetUserVO)
            {
               PetUserVO(_loc3_).petInfo.petConfigVo.reduceMagDef = PetUserVO(_loc3_).petInfo.petConfigVo.reduceMagDef - _loc2_;
            }
         }
         else if(param1.config.attributeT == "toughness")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.toughness -= _loc2_;
            _loc3_.protectedData.updateV("toughness",-_loc2_);
         }
         else if(param1.config.attributeT == "guardian")
         {
            _loc2_ = Number(param1.oldData);
            _loc3_.guardian -= _loc2_;
            _loc3_.protectedData.updateV("guardian",-_loc2_);
         }
         else if(param1.config.type == 21 && param1.config.attributeT == "speed")
         {
            _loc2_ = param1.config.attributeV1 * _loc3_.walkSpeed;
            if(_loc3_ is PetUserVO)
            {
               PetUserVO(_loc3_).petInfo.petConfigVo.xMove = PetUserVO(_loc3_).petInfo.petConfigVo.xMove - int(_loc2_);
            }
         }
         else if(param1.config.type == 73)
         {
            _loc3_.updatePropertyBySoul(-param1.value,"atk");
         }
         else if(param1.config.type == 62)
         {
            SimpleTextLog.getIns().log2("BuffType.SOUL_Hp_ADD_DAMAGE id=",param1.config.id,"value=" + param1.value);
            if(isNaN(param1.value))
            {
               param1.value = 0;
            }
            _loc3_.updatePropertyBySoul(-param1.value,"lastDamageRate");
         }
         else if(param1.config.type == 64)
         {
            _loc3_.updatePropertyBySoul(-param1.value,"dmgRate");
         }
         else if(param1.config.type == 69)
         {
            SimpleTextLog.getIns().log2("BuffType.SOUL_ADD_SOAR id=",param1.config.id,"value=" + param1.value);
            if(isNaN(param1.value))
            {
               param1.value = 0;
            }
            _loc3_.updatePropertyBySoul(-param1.value,"soar");
         }
         else if(param1.config.type == 68)
         {
            SimpleTextLog.getIns().log2("BuffType.SOUL_ADD_SPRINT id=",param1.config.id,"value=" + param1.value);
            if(isNaN(param1.value))
            {
               param1.value = 0;
            }
            _loc3_.updatePropertyBySoul(-param1.value,"sprint");
            if(_loc6_ && _loc6_ is RoleEntity)
            {
               RoleEntity(_loc6_).updateWalk_Run_Jump();
            }
         }
         else if(param1.config.type == 70)
         {
            SimpleTextLog.getIns().log2("BuffType.SOUL_ADD_HORSE_Fatigue id=",param1.config.id,"value=" + param1.value);
            _loc3_.updatePropertyBySoul(-param1.value,PropertyName.horseFatigue);
         }
         else if(param1.config.attributeT == "suckBlood" || param1.config.attributeT == "backLash")
         {
            _loc3_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
         }
         else if(param1.config.attributeT == "sprint")
         {
            _loc3_.updatePropertyByBuff(-param1.value,param1.config.attributeT);
            if(_loc6_ && _loc6_ is RoleEntity)
            {
               RoleEntity(_loc6_).updateWalk_Run_Jump();
            }
         }
         param1.Destroy();
      }
      
      public function removeEntityBuffs(param1:int, param2:Boolean = true) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = _instBuffs[param1];
         if(!_loc3_)
         {
            _loc3_ = [];
            _instBuffs[param1] = _loc3_;
         }
         _loc3_ = _loc3_.concat();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(param2 == false)
            {
               if(BuffVO(_loc3_[_loc4_]).sceBuff == null)
               {
                  del(BuffVO(_loc3_[_loc4_]));
               }
            }
            else
            {
               del(BuffVO(_loc3_[_loc4_]));
            }
            _loc4_++;
         }
         _loc3_.length = 0;
      }
      
      public function removeEntityBuffsByJinHua(param1:int) : void
      {
         var _loc3_:BuffVO = null;
         var _loc4_:int = 0;
         var _loc2_:Array = _instBuffs[param1];
         _loc2_ = _loc2_.concat();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = BuffVO(_loc2_[_loc4_]);
            if(_loc3_.config.isDebuff == 1)
            {
               del(_loc3_);
            }
            _loc4_++;
         }
         _loc2_ = null;
      }
      
      public function removeEntityBuffsByJinHua2_(param1:int, param2:BuffVO, param3:BuffConfigVO) : Boolean
      {
         var _loc7_:int = 0;
         var _loc6_:Array = _instBuffs[param1];
         _loc6_ = _loc6_.concat();
         var _loc4_:Array = param2.config.attributeT.split(",");
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc4_[_loc7_] = int(_loc4_[_loc7_]);
            _loc7_++;
         }
         var _loc5_:Boolean = false;
         if(_loc4_.indexOf(param3.type) > -1)
         {
            _loc5_ = true;
         }
         if(_loc5_)
         {
            SimpleTextLog.getIns().log2("oldBuff=" + param2.config.id,"buffconfig.id=" + param3.id,param3.name);
            if(param2.children)
            {
               SimpleTextLog.getIns().log2("oldBuff=" + param2.children.length,"userVo.name=" + param2.userVo.name);
            }
            else
            {
               SimpleTextLog.getIns().log2("oldBuff=-1","userVo.name=" + param2.userVo.name);
            }
            if(param2.children && param2.children.length > 0)
            {
               param2.children.pop();
               ApplicationFacade.getInstance().sendNotification("cmdBuffStackDel",param2);
            }
            else
            {
               del(param2);
            }
            createBuff([6067001,27005201],[],1,param2.userVo);
            if(param2.config.id != 27002601)
            {
            }
            delByconfigId(param2.userVo.entitieId,6067101);
         }
         _loc6_ = null;
         return _loc5_;
      }
      
      public function removeEntityBuffsByJinHua2(param1:int, param2:BuffVO) : Boolean
      {
         var _loc6_:BuffVO = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:Array = _instBuffs[param1];
         _loc5_ = _loc5_.concat();
         var _loc3_:Array = param2.config.attributeT.split(",");
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc3_[_loc7_] = int(_loc3_[_loc7_]);
            _loc7_++;
         }
         var _loc4_:Boolean = false;
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            _loc6_ = BuffVO(_loc5_[_loc8_]);
            if(_loc6_.config.isDebuff == 1 && _loc3_.indexOf(_loc6_.config.type) > -1)
            {
               _loc4_ = true;
               del(_loc6_);
               break;
            }
            _loc8_++;
         }
         if(_loc4_)
         {
            if(param2.children && param2.children.length > 0)
            {
               param2.children.pop();
               ApplicationFacade.getInstance().sendNotification("cmdBuffStackDel",param2);
            }
            else
            {
               del(param2);
            }
            createBuff([6067001,27005201],[],1,param2.userVo);
            if(param2.config.id != 27002601)
            {
            }
            delByconfigId(param2.userVo.entitieId,6067101);
         }
         _loc5_ = null;
         return _loc4_;
      }
      
      public function removeEntityBuffsByDeleteGainBuff(param1:int) : void
      {
         var _loc3_:BuffVO = null;
         var _loc4_:int = 0;
         var _loc2_:Array = _instBuffs[param1];
         _loc2_ = _loc2_.concat();
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = BuffVO(_loc2_[_loc4_]);
            if(_loc3_.config.isDebuff == 0 && _loc3_.config.type != 6)
            {
               del(_loc3_);
            }
            _loc4_++;
         }
         _loc2_ = null;
      }
      
      public function createBuff(param1:Array, param2:Array, param3:int, param4:UserVO, param5:UserVO = null, param6:BuffSceneVo = null, param7:int = -1, param8:BuffConfigVO = null) : void
      {
         var _loc18_:int = 0;
         var _loc15_:BuffConfigVO = null;
         var _loc11_:int = 0;
         var _loc16_:BuffVO = null;
         var _loc14_:int = 0;
         var _loc9_:Vector.<ICollide> = undefined;
         var _loc13_:RoleEntity = null;
         var _loc10_:int = 0;
         var _loc17_:PlayerEntity = null;
         var _loc12_:Rectangle = null;
         if(param4 && param4.charID == 3373)
         {
            return;
         }
         if(param4.canNotAddBuff == true)
         {
            return;
         }
         _loc11_ = 0;
         for(; _loc11_ < param1.length; _loc11_++)
         {
            _loc18_ = int(param1[_loc11_]);
            if(!(isNaN(_loc18_) || _loc18_ == 0))
            {
               if(param4.getNotAddBuffs().indexOf(_loc18_) <= -1)
               {
                  _loc15_ = getBuffById(_loc18_);
                  if(param8 != null)
                  {
                     _loc15_ = param8;
                  }
                  if(_loc15_ && _loc15_.id == 8013901)
                  {
                     _loc15_.time = 2147483647;
                  }
                  _loc16_ = getManBuffByType(param4.entitieId,_loc15_.type,_loc15_.attributeT,_loc15_.group);
                  if(_loc15_.stackMax > 0)
                  {
                     _loc16_ = getManBuffById(param4.entitieId,_loc15_.id);
                  }
                  if(_loc16_)
                  {
                     if(_loc15_.cd > 0)
                     {
                        _loc14_ = GameFrame.time - _loc16_.currCd;
                        if(_loc14_ < _loc15_.cd)
                        {
                           SimpleTextLog.getIns().log2("cd未到=",_loc14_);
                           continue;
                        }
                     }
                     if(_loc16_.config.stackMax <= 0)
                     {
                        if(_loc15_.changeType == 0)
                        {
                           continue;
                        }
                        if(_loc15_.changeType == 1)
                        {
                           del(_loc16_);
                        }
                        else if(_loc15_.changeType == 2)
                        {
                           if(_loc16_.totalTime - _loc16_.time >= _loc15_.time)
                           {
                              continue;
                           }
                           del(_loc16_);
                        }
                        else if(_loc15_.changeType == 3)
                        {
                        }
                     }
                  }
                  if(_loc15_.target != 14)
                  {
                     createSingBuff(param4,_loc15_,_loc16_,param5,param3,param6,param7);
                  }
                  if(_loc15_.target == 12 || _loc15_.target == 22 || _loc15_.target == 13 || _loc15_.target == 14)
                  {
                     if(param4.campId == 1)
                     {
                        if(_loc15_.target == 12)
                        {
                           _loc9_ = BattleModelManager.getIns().getCamp1();
                        }
                        else if(_loc15_.target == 13)
                        {
                           _loc9_ = this.getts(param4,BattleModelManager.getIns().getCamp1());
                        }
                        else if(_loc15_.target == 22)
                        {
                           _loc9_ = BattleModelManager.getIns().getCamp2();
                        }
                        else if(_loc15_.target == 14)
                        {
                           _loc9_ = BattleModelManager.getIns().getCamp1();
                        }
                     }
                     else if(param4.campId == 2)
                     {
                        if(_loc15_.target == 12)
                        {
                           _loc9_ = BattleModelManager.getIns().getCamp2();
                        }
                        else if(_loc15_.target == 13)
                        {
                           _loc9_ = this.getts(param4,BattleModelManager.getIns().getCamp2());
                        }
                        else if(_loc15_.target == 22)
                        {
                           _loc9_ = BattleModelManager.getIns().getCamp1();
                        }
                        else if(_loc15_.target == 14)
                        {
                           _loc9_ = BattleModelManager.getIns().getCamp2();
                        }
                     }
                     else if(param4.campId == 3)
                     {
                        if(_loc15_.target == 12)
                        {
                           _loc9_ = BattleModelManager.getIns().getCamp3();
                        }
                        else if(_loc15_.target == 13)
                        {
                           _loc9_ = this.getts(param4,BattleModelManager.getIns().getCamp3());
                        }
                        else if(_loc15_.target == 22)
                        {
                           _loc9_ = BattleModelManager.getIns().getCamp1();
                           _loc9_ = _loc9_.concat(BattleModelManager.getIns().getCamp2());
                        }
                        else if(_loc15_.target == 14)
                        {
                           _loc9_ = BattleModelManager.getIns().getCamp3();
                        }
                     }
                     if(!_loc9_)
                     {
                        _loc9_ = new Vector.<ICollide>();
                     }
                     _loc10_ = 0;
                     for(; _loc10_ < _loc9_.length; _loc10_++)
                     {
                        _loc13_ = _loc9_[_loc10_] as RoleEntity;
                        if(_loc13_ && _loc13_.userVo.entitieId != param4.entitieId)
                        {
                           if(_loc13_.userVo.enabled != false)
                           {
                              if(_loc15_.range)
                              {
                                 _loc17_ = BattleModelManager.getIns().getPlayerByEntityId(param4.entitieId) as PlayerEntity;
                                 _loc12_ = new Rectangle(_loc17_.position.x - _loc15_.range.x / 2,_loc17_.position.y - _loc15_.range.y / 2);
                                 _loc12_.width = _loc15_.range.x;
                                 _loc12_.height = _loc15_.range.y;
                                 if(_loc12_.contains(_loc13_.position.x,_loc13_.position.y) == false)
                                 {
                                    continue;
                                 }
                              }
                              _loc16_ = getManBuffByType(_loc13_.userVo.entitieId,_loc15_.type,_loc15_.attributeT,_loc15_.group);
                              if(_loc16_)
                              {
                                 if(_loc15_.changeType == 2)
                                 {
                                    if(_loc16_.totalTime - _loc16_.time < _loc15_.time)
                                    {
                                       del(_loc16_);
                                    }
                                 }
                                 else if(_loc15_.changeType == 1)
                                 {
                                    del(_loc16_);
                                 }
                              }
                              createSingBuff(_loc13_.userVo,_loc15_,_loc16_,param5);
                           }
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function getts(param1:UserVO, param2:Vector.<ICollide>) : Vector.<ICollide>
      {
         var _loc6_:PlayerEntity = null;
         var _loc11_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:PlayerEntity = null;
         var _loc12_:int = 0;
         var _loc7_:Number = NaN;
         var _loc5_:Vector.<ICollide> = new Vector.<ICollide>();
         var _loc10_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(param1.entitieId) as PlayerEntity;
         var _loc3_:PlayerEntity = null;
         var _loc9_:Vector.<ICollide> = new Vector.<ICollide>();
         _loc11_ = 0;
         while(_loc11_ < param2.length)
         {
            _loc6_ = param2[_loc11_] as RoleEntity;
            if(_loc6_ && _loc6_.userVo.entitieId != param1.entitieId)
            {
               if(_loc6_.userVo.enabled != false)
               {
                  if(_loc10_ && _loc10_.getParent() == _loc6_)
                  {
                     _loc3_ = _loc6_;
                  }
                  else if(_loc10_ && _loc10_.userVo is PetUserVO && _loc6_.userVo is PetUserVO)
                  {
                     _loc9_.push(_loc6_);
                  }
               }
            }
            _loc11_++;
         }
         if(_loc3_)
         {
            _loc5_.push(_loc3_);
         }
         else
         {
            _loc4_ = 9999;
            _loc8_ = null;
            _loc12_ = 0;
            while(_loc12_ < _loc9_.length)
            {
               _loc6_ = PlayerEntity(_loc9_[_loc12_]);
               if(_loc10_)
               {
                  _loc7_ = _loc6_.position.subtract(_loc10_.position).length;
                  if(_loc7_ < _loc4_)
                  {
                     _loc8_ = _loc6_;
                     _loc4_ = _loc7_;
                  }
               }
               _loc12_++;
            }
            if(_loc8_)
            {
               _loc5_.push(_loc8_);
            }
         }
         return _loc5_;
      }
      
      private function createSingBuff(param1:UserVO, param2:BuffConfigVO, param3:BuffVO, param4:UserVO = null, param5:int = 1, param6:BuffSceneVo = null, param7:int = -1) : void
      {
         var _loc8_:BuffVO = null;
         var _loc9_:Boolean = false;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc12_:Number = NaN;
         if(param1)
         {
            if(param1.noAddBuff)
            {
               SimpleTextLog.getIns().log2("不能上buff");
               return;
            }
            if(param1.buff_mian_yi || param1.isWuDi)
            {
               if(param2.isDebuff == 1)
               {
                  SimpleTextLog.getIns().log2("有免疫buff");
                  return;
               }
            }
            _loc8_ = BuffModelManager.getIns().getManBuffByType2(param1.entitieId,272);
            SimpleTextLog.getIns().log2("buff272=" + (_loc8_ != null));
            if(_loc8_)
            {
               if(removeEntityBuffsByJinHua2_(param1.entitieId,_loc8_,param2))
               {
                  return;
               }
            }
            if(param1.buff_mian_yi1s.length > 0)
            {
               _loc9_ = param2.type == 51 || param2.type == 52 || param2.type == 53 || param2.type == 54;
               if(param2.isDebuff == 1 && !_loc9_)
               {
                  return;
               }
            }
            if(param2.type == 4 || param2.type == 2)
            {
               if(param1.propertyVo)
               {
                  if(!param1.propertyVo.canAddControlBuff())
                  {
                     SimpleTextLog.getIns().log2("每60秒内最多受到4次控制");
                     return;
                  }
               }
            }
            if(param2.target == 31 && param1.type != "role")
            {
               return;
            }
            if(param2.target == 32 && param1.type != "pet")
            {
               return;
            }
            if(param3 && !param3.deleted && param6 && param3.sceBuff && param3.sceBuff.configId == param6.configId)
            {
               return;
            }
         }
         var _loc13_:BuffVO = new BuffVO();
         _loc13_.name = param1.entitieId.toString();
         _loc13_.config = param2;
         _loc13_.level = param5;
         _loc13_.targetId = param1.entitieId;
         _loc13_.skillId = param7;
         _loc13_.userVo = param1;
         if(param4)
         {
            _loc13_.attackId = param4.entitieId;
            _loc13_.attUserVo = param4;
         }
         if(_loc13_.config.target == 12)
         {
         }
         _loc13_.totalTime = _loc13_.config.time;
         _loc13_.interval = _loc13_.config.interval;
         _loc13_.sceBuff = param6;
         if(param6 && param6.consumeType == 0)
         {
            _loc13_.totalTime = param6.time;
            _loc13_.forever = param6.forever;
         }
         if(param2 && (param2.type == 47 || param2.type == 69 || param2.type == 68 || param2.type == 70) && param6 && param6.forever)
         {
            param2.time = 2147483647;
            _loc13_.totalTime = _loc13_.config.time;
            _loc13_.forever = param6.forever;
         }
         _loc13_.children = [];
         if(param2.cd > 0)
         {
            _loc13_.currCd = GameFrame.time;
            if(param2.startNoCd == 1)
            {
               _loc13_.currCd = -param2.cd;
            }
         }
         if(_loc13_.config.stackMax > 0)
         {
            if(param3)
            {
               if(param2.cd > 0)
               {
                  param3.currCd = GameFrame.time;
               }
               if(_loc13_.config.changeType == 31)
               {
                  param3.children.length = 0;
                  if(_loc13_.config.type == 82)
                  {
                     param3.children = [_loc13_];
                  }
                  _loc10_ = _instBuffs[param1.entitieId];
                  _loc11_ = 0;
                  while(_loc11_ < _loc10_.length)
                  {
                     if(BuffVO(_loc10_[_loc11_]).config.id == _loc13_.config.id && BuffVO(_loc10_[_loc11_]).id != param3.id)
                     {
                        param3.children.push(BuffVO(_loc10_[_loc11_]));
                     }
                     _loc11_++;
                  }
               }
               if(param3.children.length >= _loc13_.config.stackMax)
               {
                  if(_loc13_.config.type == 272)
                  {
                     this.removeEntityBuffsByJinHua2(param1.entitieId,param3);
                  }
                  return;
               }
               if(_loc13_.config.changeType == 31)
               {
                  _instBuffs[param1.entitieId].push(_loc13_);
               }
               else
               {
                  param3.children.push(_loc13_);
               }
               if(_loc13_.config.changeType == 32 || _loc13_.config.changeType == 33)
               {
                  param3.reUpdateTime();
                  _loc13_.parent = param3;
               }
               ApplicationFacade.getInstance().sendNotification("cmdBuffStackAdd",param3);
               if(_loc13_.config.interval == 0 && _loc13_.config.time > 0)
               {
                  _loc12_ = 0;
                  if(_loc13_.config.attributeT == "phyDef")
                  {
                     if(_loc13_.config.changeType != 31)
                     {
                        _loc12_ = _loc13_.config.attributeV1 * param1.phyDef + _loc13_.config.attributeV2;
                        param3.oldData += _loc12_;
                        param1.phyDef += _loc12_;
                        SimpleTextLog.getIns().log2("addStack uservo.phyDef",param1.phyDef);
                        param1.protectedData.updateV("phyDef",_loc12_);
                     }
                  }
                  else if(_loc13_.config.attributeT == "magRes")
                  {
                     if(_loc13_.config.changeType != 31)
                     {
                        _loc12_ = _loc13_.config.attributeV1 * param1.magRes + _loc13_.config.attributeV2;
                        param3.oldData += _loc12_;
                        param1.magRes += _loc12_;
                        param1.protectedData.updateV("magRes",_loc12_);
                     }
                  }
                  else if(_loc13_.config.attributeT == "atk")
                  {
                     if(_loc13_.config.changeType != 31)
                     {
                        _loc12_ = _loc13_.config.attributeV1 * param1.atk + _loc13_.config.attributeV2;
                        param3.oldData += _loc12_;
                        param1.atk += _loc12_;
                        param1.protectedData.updateV("atk",_loc12_);
                        SimpleTextLog.getIns().log2("oldBuff.children.length,buff.config.stackMax",param3.children.length,_loc13_.config.stackMax);
                     }
                  }
               }
               if(_loc13_.config.type == 272)
               {
                  this.removeEntityBuffsByJinHua2(param1.entitieId,param3);
               }
            }
            else
            {
               _instBuffs[param1.entitieId].push(_loc13_);
               _loc13_.children = [];
               ApplicationFacade.getInstance().sendNotification("cmdBuffAdd",_loc13_);
               if(_loc13_.config.type == 272)
               {
                  this.removeEntityBuffsByJinHua2(param1.entitieId,_loc13_);
               }
            }
         }
         else
         {
            _instBuffs[param1.entitieId].push(_loc13_);
            if(param2.type == 20)
            {
               removeEntityBuffsByJinHua(param1.entitieId);
            }
            ApplicationFacade.getInstance().sendNotification("cmdBuffAdd",_loc13_);
            if(_loc13_.config.type == 272)
            {
               this.removeEntityBuffsByJinHua2(param1.entitieId,_loc13_);
            }
         }
      }
      
      public function getManBuffByType(param1:Number, param2:int, param3:String, param4:int) : BuffVO
      {
         var _loc5_:Boolean = false;
         var _loc7_:int = 0;
         if(!_instBuffs[param1])
         {
            _instBuffs[param1] = [];
         }
         var _loc6_:Array = _instBuffs[param1];
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            if(BuffVO(_loc6_[_loc7_]).config.group == param4)
            {
               if(BuffVO(_loc6_[_loc7_]).config.type == param2 && BuffVO(_loc6_[_loc7_]).config.attributeT == param3)
               {
                  return BuffVO(_loc6_[_loc7_]);
               }
            }
            _loc7_++;
         }
         return null;
      }
      
      public function getManBuffByType2(param1:Number, param2:int) : BuffVO
      {
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         if(!_instBuffs[param1])
         {
            _instBuffs[param1] = [];
         }
         var _loc4_:Array = _instBuffs[param1];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(BuffVO(_loc4_[_loc5_]).config.type == param2)
            {
               return BuffVO(_loc4_[_loc5_]);
            }
            _loc5_++;
         }
         return null;
      }
      
      public function getManBuffsByType(param1:Number, param2:int) : Array
      {
         var _loc4_:Boolean = false;
         var _loc6_:int = 0;
         if(!_instBuffs[param1])
         {
            _instBuffs[param1] = [];
         }
         var _loc5_:Array = _instBuffs[param1];
         var _loc3_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            if(BuffVO(_loc5_[_loc6_]).config.type == param2)
            {
               _loc3_.push(_loc5_[_loc6_]);
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function getManBuffById(param1:Number, param2:int) : BuffVO
      {
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         if(!_instBuffs[param1])
         {
            _instBuffs[param1] = [];
         }
         var _loc4_:Array = _instBuffs[param1];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(BuffVO(_loc4_[_loc5_]).config.id == param2)
            {
               return BuffVO(_loc4_[_loc5_]);
            }
            _loc5_++;
         }
         return null;
      }
      
      public function createMyBuf(param1:UserVO, param2:SkillConfigVO = null) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc3_:BuffConfigVO = null;
         var _loc6_:int = 0;
         var _loc5_:PetSkillVo = null;
         _loc4_ = param2;
         if(param1.type == "pet")
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.buffId.length)
            {
               _loc7_ = int(_loc4_.buffId[_loc6_]);
               _loc3_ = getBuffById(_loc7_);
               _loc5_ = PetUserVO(param1).petInfo.getSkillvo(_loc4_.id);
               if(_loc5_)
               {
                  if(isNaN(_loc5_.commonValue) == false)
                  {
                     _loc3_.attributeV2 = _loc5_.commonValue;
                  }
                  if(isNaN(_loc5_.commonTime) == false)
                  {
                     _loc3_.time = _loc5_.commonTime * 1000;
                  }
               }
               _loc6_++;
            }
         }
         createBuff(_loc4_.myBuff,_loc4_.MyBuff_Old,_loc4_.getRealLevel,param1,null,null,param2.id);
      }
      
      public function createOtherBuf(param1:UserVO, param2:UserVO, param3:SkillConfigVO = null) : void
      {
         var _loc5_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc4_:BuffConfigVO = null;
         var _loc6_:int = 0;
         _loc5_ = param3;
         if(param1.type == "pet")
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_.buffId.length)
            {
               _loc7_ = int(_loc5_.buffId[_loc6_]);
               _loc4_ = getBuffById(_loc7_);
               _loc6_++;
            }
         }
         createBuff(_loc5_.buffId,_loc5_.BuffID_Old,_loc5_.getRealLevel,param2,param1);
      }
      
      public function createSummonBuf(param1:UserVO, param2:Array) : void
      {
         createBuff(param2,null,0,param1,null);
      }
      
      public function changeBuff(param1:BuffVO, param2:int) : void
      {
         var _loc3_:BuffConfigVO = getBuffById(param2);
         param1.config = _loc3_;
         ApplicationFacade.getInstance().sendNotification("cmdBuffChange",param1);
      }
      
      public function getHasBuff81(param1:Number) : BuffVO
      {
         for each(var _loc2_:BuffVO in _instBuffs[param1])
         {
            if(_loc2_.targetId == param1 && _loc2_.config.type == 81)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function calDelBuff(param1:UserVO) : Object
      {
         var _loc5_:BuffVO = null;
         var _loc7_:int = 0;
         var _loc4_:String = null;
         var _loc2_:Number = NaN;
         var _loc3_:Object = {};
         _loc3_.magRes = param1.magRes;
         _loc3_.reduceMagDef = param1.reduceMagDef;
         _loc3_.hit = param1.hit;
         _loc3_.dodge = param1.dodge;
         _loc3_.critical = param1.critical;
         _loc3_.toughness = param1.toughness;
         _loc3_.hpMax = param1.hpMax;
         _loc3_.mpMax = param1.mpMax;
         _loc3_.atk = param1.atk;
         _loc3_.phyDef = param1.phyDef;
         _loc3_.reHP = param1.reHP;
         _loc3_.reMP = param1.reMP;
         _loc3_.lucky = param1.lucky;
         _loc3_.guardian = param1.guardian;
         _loc3_.level = param1.level;
         var _loc6_:Array = _instBuffs[param1.entitieId];
         if(_loc6_)
         {
            _loc6_ = _loc6_.concat();
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               _loc5_ = _loc6_[_loc7_];
               _loc4_ = _loc5_.name;
               if(_loc5_.config.attributeT == "phyDef")
               {
                  _loc2_ = Number(_loc5_.oldData);
                  _loc3_.phyDef = param1.phyDef - _loc2_;
               }
               else if(_loc5_.config.attributeT == "magRes")
               {
                  _loc2_ = Number(_loc5_.oldData);
                  _loc3_.magRes = param1.magRes - _loc2_;
               }
               else if(_loc5_.config.attributeT == "atk")
               {
                  _loc2_ = Number(_loc5_.oldData);
                  _loc3_.atk = param1.atk - _loc2_;
               }
               else if(_loc5_.config.attributeT == "reHP")
               {
                  _loc2_ = Number(_loc5_.oldData);
                  _loc3_.reHP = param1.reHP - _loc2_;
               }
               else if(_loc5_.config.attributeT == "reMP")
               {
                  _loc2_ = Number(_loc5_.oldData);
                  _loc3_.reMP = param1.reMP - _loc2_;
               }
               else if(_loc5_.config.attributeT == "critical")
               {
                  _loc2_ = Number(_loc5_.oldData);
                  _loc3_.critical = MathUtil.decimal(param1.critical - _loc2_,4,true);
               }
               else if(_loc5_.config.attributeT == "dodge")
               {
                  _loc2_ = Number(_loc5_.oldData);
                  _loc3_.dodge = param1.dodge - _loc2_;
               }
               else if(_loc5_.config.attributeT == "lucky")
               {
                  _loc2_ = Number(_loc5_.oldData);
                  _loc3_.luck = param1.lucky - _loc2_;
               }
               else if(_loc5_.config.attributeT == "hit")
               {
                  _loc2_ = Number(_loc5_.oldData);
                  _loc3_.hit = param1.hit - _loc2_;
               }
               _loc7_++;
            }
         }
         return _loc3_;
      }
      
      public function removeBySkill(param1:Number, param2:SkillConfigVO) : void
      {
         var _loc3_:BuffVO = null;
         var _loc5_:int = 0;
         var _loc4_:Array = _instBuffs[param1];
         if(!_loc4_)
         {
            _loc4_ = [];
            _instBuffs[param1] = _loc4_;
         }
         _loc4_ = _loc4_.concat();
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = BuffVO(_loc4_[_loc5_]);
            if(_loc3_.skillId == param2.id)
            {
               del(_loc3_);
            }
            _loc5_++;
         }
         _loc4_.length = 0;
      }
      
      public function delByconfigId(param1:Number, param2:Number, param3:Number = 0) : void
      {
         var _loc4_:BuffVO = null;
         var _loc6_:int = 0;
         var _loc5_:Array = _instBuffs[param1];
         if(!_loc5_)
         {
            _loc5_ = [];
            _instBuffs[param1] = _loc5_;
         }
         _loc5_ = _loc5_.concat();
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc4_ = BuffVO(_loc5_[_loc6_]);
            if(!(param3 > 0 && _loc4_.attackId != param3))
            {
               if(_loc4_.config.id == param2)
               {
                  del(_loc4_);
               }
            }
            _loc6_++;
         }
         _loc5_.length = 0;
      }
      
      public function delByconfigId2(param1:Number) : void
      {
         var _loc2_:BuffVO = null;
         var _loc4_:int = 0;
         for each(var _loc3_:Array in _instBuffs)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc4_];
               if(_loc2_ && _loc2_.config.id == param1)
               {
                  del(_loc2_);
               }
               _loc4_++;
            }
         }
      }
      
      public function delByAttackId(param1:Number) : void
      {
         var _loc2_:BuffVO = null;
         var _loc4_:int = 0;
         for each(var _loc3_:Array in _instBuffs)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc4_];
               if(_loc2_ && _loc2_.attackId == param1)
               {
                  del(_loc2_);
               }
               _loc4_++;
            }
         }
      }
      
      public function typeIsPercent(param1:Number) : Boolean
      {
         if(param1 == 1)
         {
            return true;
         }
         return false;
      }
      
      public function getManAllBuffsByEid(param1:Number) : Array
      {
         return _instBuffs[param1];
      }
      
      public function addInheritBuff(param1:BuffVO) : void
      {
         _inheritBuffs.push(param1);
      }
      
      public function clearInheritBuff() : void
      {
         _inheritBuffs.length = 0;
      }
      
      public function addInherit(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = _instBuffs[param1];
         if(!_loc2_)
         {
            _loc2_ = [];
            _instBuffs[param1] = _loc2_;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(BuffVO(_loc2_[_loc3_]).isInheritBuff())
            {
               this.addInheritBuff(_loc2_[_loc3_]);
            }
            _loc3_++;
         }
      }
      
      public function startInheirt(param1:Number, param2:UserVO) : void
      {
         var _loc6_:int = 0;
         var _loc4_:BuffVO = null;
         var _loc3_:Number = NaN;
         var _loc5_:BuffConfigVO = null;
         _loc6_ = 0;
         while(_loc6_ < _inheritBuffs.length)
         {
            _loc4_ = _inheritBuffs[_loc6_];
            if(_loc4_.userVo && _loc4_.userVo.entitieId == param1)
            {
               _loc3_ = _loc4_.totalTime - _loc4_.time;
               if(_loc3_ > 0)
               {
                  _loc5_ = _loc4_.config.clone();
                  _loc5_.time = _loc3_;
                  this.createSingBuff(param2,_loc5_,null);
               }
            }
            _loc6_++;
         }
         _inheritBuffs.length = 0;
      }
   }
}

