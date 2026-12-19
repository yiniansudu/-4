package viewers.entitys.man
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffConfigVO;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.component.WearComponent;
   
   public class YtuEntity extends RoleEntity
   {
      
      private var wData:Object;
      
      private var _effect3SkyNum:int;
      
      public function YtuEntity()
      {
         super();
         _maxAttak = 42;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:int = userVo.keyBoard.getActionByKey(param1);
         if(_loc2_ == 73)
         {
            if(_effect3SkyNum > 1)
            {
               SimpleTextLog.getIns().log2("空放次数上限");
               return;
            }
         }
         super.onKeyDown(param1);
      }
      
      override protected function toSkill(param1:int) : void
      {
         if(param1 == 74)
         {
            if(this.userVo.getLuoBoPercent() >= 1)
            {
               param1 = 741;
            }
         }
         super.toSkill(param1);
         if(currentActionState == 74 || currentActionState == 741)
         {
            if(this.userVo.getLuoBoPercent() >= 1)
            {
               ApplicationFacade.getInstance().sendNotification("NF_RELEASE_LUOBO",this.userVo);
               this.userVo.removeLuoboValue();
            }
         }
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc2_:Boolean = false;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc1_:uint = uint(_actionState);
         if(_actionState == 741)
         {
            _loc1_ = 74;
            return getSkillConfigVo(_loc1_).subs[0];
         }
         if(_loc1_ == 75)
         {
            _loc2_ = getKeydirs(22);
            if(_loc2_)
            {
               return getSkillConfigVo(_loc1_).subs[0];
            }
            return super.skillConfigVo;
         }
         return super.skillConfigVo;
      }
      
      override protected function getMp(param1:int) : int
      {
         if(param1 == 741)
         {
            param1 = 74;
         }
         return super.getMp(param1);
      }
      
      override public function getIsAttacking() : Boolean
      {
         if(_actionState == 741)
         {
            return true;
         }
         return super.getIsAttacking();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(currentActionState != 73)
         {
            if(_onGround)
            {
               _effect3SkyNum = 0;
            }
         }
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!onGround)
         {
            _effect3SkyNum = _effect3SkyNum + 1;
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override protected function toRunAttack() : void
      {
         _attackIndex = 0;
         _actionState = 1;
         attack();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc22_:Vector.<Armature> = undefined;
         var _loc21_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc16_:Armature = null;
         var _loc17_:Vector.<Bone> = undefined;
         var _loc18_:int = 0;
         var _loc15_:Bone = null;
         var _loc19_:WearComponent = null;
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "res_attack1_1")
         {
            _loc22_ = _loc14_.nowAnimation.getArmatures();
            _loc21_ = Number(this.userVo.currFashions[0]);
            _loc20_ = Number(this.userVo.currFashions[1]);
            if(_loc22_ && _loc22_.length > 0)
            {
               _loc16_ = _loc22_[0];
               _loc17_ = _loc16_.getBones();
               _loc18_ = 0;
               while(_loc18_ < _loc17_.length)
               {
                  _loc15_ = _loc17_[_loc18_];
                  if(_loc15_.childArmature)
                  {
                     if(_loc15_.name.indexOf("wq") > -1)
                     {
                        if(_loc15_.childArmature.animation.hasAnimation(_loc21_ + ""))
                        {
                           _loc15_.childArmature.animation.gotoAndStop(_loc21_ + "",0);
                           _loc15_.childArmature.advanceTime(0);
                        }
                     }
                     else if(_loc15_.childArmature.animation.hasAnimation(_loc20_ + ""))
                     {
                        _loc15_.childArmature.animation.gotoAndStop(_loc20_ + "",0);
                        _loc15_.childArmature.advanceTime(0);
                     }
                  }
                  _loc18_++;
               }
               if(false && GameData.uid == 100 && 1)
               {
                  _loc19_ = _loc14_.wearComponent;
                  if(!_loc19_)
                  {
                     _loc19_ = WearComponent.getComponent();
                     _loc14_.wearComponent = _loc19_;
                  }
                  _loc19_.reSetAr(_loc16_,this.wearComponent);
               }
            }
         }
         return _loc14_;
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         hasTrigger(param3,param1);
      }
      
      private function hasTrigger(param1:SkillConfigVO, param2:PlayerEntity) : void
      {
         var _loc14_:BuffConfigVO = null;
         var _loc12_:int = 0;
         var _loc24_:BuffConfigVO = null;
         var _loc4_:Number = NaN;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc5_:* = null;
         var _loc16_:BuffVO = null;
         var _loc15_:BuffVO = null;
         _loc17_ = 0;
         _loc18_ = 0;
         _loc17_ = 0;
         _loc18_ = 0;
         var _loc13_:Array = null;
         var _loc3_:Number = NaN;
         var _loc10_:int = 0;
         var _loc20_:BuffVO = null;
         var _loc19_:Number = NaN;
         var _loc22_:int = 0;
         var _loc21_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Array = null;
         var _loc7_:Number = NaN;
         var _loc11_:Array = param1.buffId;
         var _loc23_:Number = 0;
         _loc12_ = 0;
         while(_loc12_ < _loc11_.length)
         {
            _loc24_ = BuffModelManager.getIns().getBuffById(_loc11_[_loc12_]);
            if(_loc24_.type == 51 || _loc24_.type == 52)
            {
               _loc23_ = Number(_loc11_[_loc12_]);
               _loc14_ = _loc24_;
               break;
            }
            _loc12_++;
         }
         if(_loc14_)
         {
            if(param1.id == getSkillConfigVo(71).id)
            {
               _loc4_ = this.additionalCrateBuff(this.userVo,param2.userVo,0,12,6);
            }
            else if(param1.id == getSkillConfigVo(73).id)
            {
               _loc4_ = this.additionalCrateBuff(this.userVo,param2.userVo,0,6,3);
            }
            else if(getSkillConfigVo(73).subs.length > 0 && param1.id == getSkillConfigVo(73).subs[0].id)
            {
               _loc4_ = this.additionalCrateBuff(this.userVo,param2.userVo,0,6,3);
            }
            SimpleTextLog.getIns().log2("addNum" + _loc4_);
            if(_loc4_ > 0)
            {
               _loc17_ = _loc14_.id % 100;
               _loc18_ = int(_loc14_.id / 100) * 100 + _loc17_;
               while(_loc4_ > 0)
               {
                  BuffModelManager.getIns().createBuff([_loc18_],[],1,param2.userVo,this.userVo);
                  _loc4_--;
               }
            }
         }
         var _loc6_:SkillConfigVO = this.getSkillConfigVo(75);
         if(param1.id == _loc6_.id || _loc6_.subs && param1.id == _loc6_.subs[0].id || _loc6_.subs && param1.id == 1111052 || _loc6_.subs && param1.id == 1111053 || _loc6_.subs && param1.id == 1111152 || _loc6_.subs && param1.id == 1111153 || _loc6_.subs && param1.id == 1111252 || _loc6_.subs && param1.id == 1111253)
         {
            _loc16_ = BuffModelManager.getIns().getManBuffByType2(param2.userVo.entitieId,51);
            _loc15_ = BuffModelManager.getIns().getManBuffByType2(param2.userVo.entitieId,52);
            if(_loc16_ && !_loc16_.deleted)
            {
               _loc4_ = 6;
               _loc4_ = _loc4_ + this.additionalCrateBuff(this.userVo,param2.userVo,0,12,6);
               SimpleTextLog.getIns().log2("弱毒c addNum=" + _loc4_);
               _loc17_ = _loc16_.config.id % 100;
               _loc18_ = _loc16_.config.attributeV3 * 100 + _loc17_;
               while(_loc4_ > 0)
               {
                  BuffModelManager.getIns().createBuff([_loc18_],[],1,param2.userVo,this.userVo);
                  _loc4_--;
               }
            }
            if(_loc15_ && !_loc15_.deleted)
            {
               _loc4_ = 6;
               _loc4_ = _loc4_ + this.additionalCrateBuff(this.userVo,param2.userVo,0,12,6);
               SimpleTextLog.getIns().log2("弱毒d addNum=" + _loc4_);
               _loc17_ = _loc15_.config.id % 100;
               _loc18_ = _loc15_.config.attributeV3 * 100 + _loc17_;
               while(_loc4_ > 0)
               {
                  BuffModelManager.getIns().createBuff([_loc18_],[],1,param2.userVo,this.userVo);
                  _loc4_--;
               }
            }
            if(skill5Awake2)
            {
               _loc13_ = [51,52,53,54];
               _loc3_ = 0;
               _loc10_ = 0;
               while(_loc10_ < _loc13_.length)
               {
                  _loc20_ = BuffModelManager.getIns().getManBuffByType2(param2.userVo.entitieId,_loc13_[_loc10_]);
                  if(_loc20_ && _loc20_.attUserVo.entitieId == this.userVo.entitieId)
                  {
                     _loc19_ = 0;
                     _loc22_ = _loc20_.children.length + 1;
                     _loc21_ = BattleModelManager.getIns().getRandom();
                     _loc21_ = BattleModelManager.calDamageLuck(_loc21_,_loc20_.attUserVo.alllucky);
                     _loc8_ = 1 - Math.max(0,_loc20_.userVo.allmagRes - _loc20_.attUserVo.reduceMagDef);
                     _loc19_ += _loc20_.config.attributeV1 * _loc21_ * _loc8_ * _loc22_;
                     SimpleTextLog.getIns().log2("buffvo.id=" + _loc20_.id,_loc20_.config.name,"buffvo.getPerTime()=",_loc20_.getPerTime() / 1000);
                     _loc19_ *= _loc20_.getPerTime() / 1000;
                     if(_loc20_.config.type == 53 || _loc20_.config.type == 54)
                     {
                        _loc19_ *= 2.055;
                     }
                     _loc3_ += _loc19_;
                     SimpleTextLog.getIns().log2("stackNum=" + _loc22_,"rnd=" + _loc21_,"pomo=" + _loc8_,"tv=" + _loc19_);
                     BuffModelManager.getIns().del(_loc20_);
                  }
                  _loc10_++;
               }
               if(_loc3_ > 0)
               {
                  78;
                  _loc3_ *= param2.getBuff78sV1();
                  _loc3_ = param2.OnCalDamage(_loc3_,this.userVo,_loc6_);
                  _loc3_ *= param2.userVo.xingMoRatio;
                  _loc3_ = Math.ceil(_loc3_);
                  _loc9_ = param2.reduceHuDunHp(_loc3_);
                  _loc7_ = Number(_loc9_[1]);
                  if(_loc7_ > 0)
                  {
                     BattleModelManager.showDiDanHp(_loc7_,param2);
                  }
                  _loc3_ = Number(_loc9_[0]);
                  param2.userVo.updateHP(-_loc3_,true,false);
                  BattleModelManager.getIns().addBuffAttackInfo(_loc3_,param1,this.userVo,param2.userVo);
               }
               SimpleTextLog.getIns().log2("4个毒的总伤害=",_loc3_);
            }
         }
      }
      
      private function additionalCrateBuff(param1:UserVO, param2:UserVO, param3:int, param4:int, param5:Number) : int
      {
         var _loc8_:Number = NaN;
         var _loc9_:int = 0;
         var _loc13_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc12_:Number = Math.min(this.userVo.allcritical - param2.alltoughness,0.85);
         var _loc10_:Number = Math.max((this.userVo.allcritical - param2.alltoughness - 0.85) / 10,0);
         var _loc11_:Number = _loc12_ + _loc10_;
         SimpleTextLog.getIns().log2("计算额外要加几层","ra=" + _loc11_,"min=" + param3,"max=" + param4);
         if(isNaN(_loc11_))
         {
            throw new Error("critical_luck=" + this.userVo.allcritical + "_" + param2.alllucky);
         }
         if(_loc11_ > 1)
         {
            _loc11_ = 1;
         }
         if(_loc11_ < 0)
         {
            _loc11_ = 0;
         }
         var _loc14_:Number = BattleModelManager.getIns().getRandom();
         if(_loc11_ >= _loc14_)
         {
            _loc8_ = (param1.alllucky - param2.allguardian) / 100 * param5;
            _loc9_ = Math.floor(_loc8_);
            _loc13_ = _loc8_ % _loc9_;
            _loc13_ = Math.abs(_loc13_);
            _loc7_ = BattleModelManager.getIns().getRandom();
            if(_loc7_ <= _loc13_)
            {
               _loc13_ = 1;
            }
            else
            {
               _loc13_ = 0;
            }
            _loc6_ = param5 + _loc9_ + _loc13_;
            SimpleTextLog.getIns().log2("min=" + param3,"max=" + param4,"w=" + _loc9_,"q=" + _loc13_);
            _loc6_ = Math.round(_loc6_);
            if(_loc6_ < param3)
            {
               _loc6_ = param3;
            }
            if(_loc6_ > param4)
            {
               _loc6_ = param4;
            }
            return _loc6_;
         }
         return 0;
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
      
      public function get skill5Awake2() : Boolean
      {
         return getSkillConfigVo(75).id == 1111250;
      }
   }
}

