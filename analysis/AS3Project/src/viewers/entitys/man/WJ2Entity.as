package viewers.entitys.man
{
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BodyUserData;
   import models.vo.BuffConfigVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.skills.wj2.ArrowWJ2Entity;
   
   public class WJ2Entity extends RoleEntity
   {
      
      private var _effect2_2:SkillEntity;
      
      private var _effect2_1:SkillEntity;
      
      private var _effect4_1:Entity;
      
      private var entarget:Entity;
      
      private var _skill5Once:Boolean = false;
      
      private var _eff5CanDodge:Boolean;
      
      private var _eff5JumpCan:Boolean;
      
      private var _eff5:Boolean;
      
      private var _eff5NeedShoots:Vector.<int> = new Vector.<int>();
      
      private var _eff5NextAc:uint;
      
      private var _skill5ArrowNum:uint;
      
      public function WJ2Entity()
      {
         super();
         _maxAttak = 43;
      }
      
      public function get skill5Awake1() : Boolean
      {
         return getSkillConfigVo(75).id == 1108150;
      }
      
      public function get skill5Awake2() : Boolean
      {
         return getSkillConfigVo(75).id == 1108250;
      }
      
      override protected function hurt() : void
      {
         super.hurt();
         if(this._body.gravMass != _gravity && _gravity != 0)
         {
            this._body.gravMass = _gravity;
         }
      }
      
      override protected function onClearShootAfter() : void
      {
      }
      
      override protected function shootEnd() : void
      {
         clearShoot();
         if(currentActionState == 72)
         {
            _isJump = _isJump2 = true;
         }
         else
         {
            toIdle();
         }
      }
      
      override protected function idle() : void
      {
         super.idle();
         if(_body)
         {
            if(this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
            }
         }
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         var _loc2_:int = userVo.keyBoard.getActionByKey(param1);
         if(!(_loc2_ == 71 && getAttacking() == false))
         {
            if(!(_loc2_ == 72 && getAttacking() == false))
            {
               if(_loc2_ != 74)
               {
                  if(_loc2_ == 75)
                  {
                     _loc3_ = false;
                     _loc4_ = 0;
                     while(_loc4_ < arrows.length)
                     {
                        if(!arrows[_loc4_].isDie)
                        {
                           _loc3_ = true;
                           break;
                        }
                        _loc4_++;
                     }
                     if(_loc3_ == false)
                     {
                        return;
                     }
                  }
               }
            }
         }
         super.onKeyDown(param1);
      }
      
      override public function attack(param1:int = 41) : void
      {
         super.attack(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         var _loc5_:int = 0;
         var _loc3_:Entity = null;
         var _loc1_:Boolean = false;
         super.skill4();
         var _loc4_:Array = BattleModelManager.getIns().getManInNearViewByX(this,[3013]);
         var _loc2_:int = int(skillConfigVo.buffId[0]);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_];
            _loc1_ = false;
            if(this.direction == 1 && this.position.x <= _loc3_.position.x)
            {
               _loc1_ = true;
            }
            else if(this.direction == -1 && this.position.x >= _loc3_.position.x)
            {
               _loc1_ = true;
            }
            if(_loc3_.hasBuff(_loc2_) == false && _loc1_)
            {
               RoleEntity(_loc3_).createBuff(this.userVo,_loc3_.userVo,skillConfigVo);
            }
            _loc5_++;
         }
      }
      
      override protected function checkMyBuff() : void
      {
         var _loc3_:int = 0;
         var _loc1_:BuffConfigVO = null;
         var _loc2_:int = 0;
         if(currentActionState == 75)
         {
            if(skillConfigVo.id != 1108150)
            {
               if(skill5Awake2)
               {
                  _loc3_ = 0;
                  while(_loc3_ < skillConfigVo.MyBuff_Old.length)
                  {
                     if(skillConfigVo.MyBuff_Old[_loc3_] == 80087)
                     {
                        _loc1_ = BuffModelManager.getIns().getBuffById(skillConfigVo.myBuff[_loc3_]);
                        _loc1_.attributeV2 = _loc1_.attributeV2Old;
                        _loc2_ = int(arrows.length);
                        if(_loc2_ > 6)
                        {
                           _loc2_ = 6;
                        }
                        _loc1_.attributeV2 *= _loc2_;
                     }
                     _loc3_++;
                  }
               }
            }
         }
         super.checkMyBuff();
      }
      
      private function resetSkill5Mybuff() : void
      {
         var _loc1_:int = 0;
         if(!_skillConfigVo5)
         {
            _skillConfigVo5 = getSkillConfigVo(75);
         }
         _loc1_ = 0;
         while(_loc1_ < _skillConfigVo5.MyBuff_Old.length)
         {
            if(_skillConfigVo5.MyBuff_Old[_loc1_] == 80087)
            {
               BuffModelManager.getIns().getBuffById(_skillConfigVo5.myBuff[_loc1_]).attributeV2 = BuffModelManager.getIns().getBuffById(_skillConfigVo5.myBuff[_loc1_]).attributeV2Old;
               break;
            }
            _loc1_++;
         }
      }
      
      override protected function skill5() : void
      {
         var _loc2_:Vector2D = null;
         var _loc7_:int = 0;
         var _loc3_:Vector2D = null;
         var _loc1_:SkillEntity = null;
         var _loc6_:int = 0;
         _body.gravMass = 0;
         _body.velocity.setxy(0,0);
         super.skill5();
         var _loc8_:Vector2D = this.position.clone();
         _loc8_.y = _loc8_.y - 50;
         var _loc5_:SkillConfigVO = skillConfigVo.clone();
         if(_loc5_.id != 1108150)
         {
            if(skill5Awake2)
            {
            }
         }
         _loc5_.shootTime = 500;
         _loc5_.arrow = 1;
         _loc5_.shootSpeedY = 0;
         _loc5_.myBuff = [];
         var _loc4_:int = int(arrows.length);
         _eff5NeedShoots.length = 0;
         _skill5ArrowNum = _loc4_;
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            if(!arrows[_loc7_].isDie)
            {
               _loc5_ = _loc5_.clone();
               _loc3_ = arrows[_loc7_].getArrowStayPos();
               _loc2_ = _loc8_.subtract(_loc3_);
               _loc5_.shootSpeedX = _loc2_.x / (_loc5_.shootTime / 1000) / 3;
               _loc5_.shootSpeedY = _loc2_.y / (_loc5_.shootTime / 1000) / 3;
               _loc5_.x = _loc5_.y = 0;
               _loc1_ = addSKillEntity("effect5_1",_loc5_,_loc3_,true,0);
               _loc1_.updateDirection(1);
               _eff5NeedShoots.push(_loc7_ % 3);
               if(_eff5NeedShoots.length >= 6)
               {
                  break;
               }
            }
            _loc7_++;
         }
         if(_loc4_ < 6)
         {
            _loc4_ = 6 - _loc4_;
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _eff5NeedShoots.push(-1);
               _loc6_++;
            }
         }
         removeAllArrow();
      }
      
      override protected function toSkill(param1:int) : void
      {
         var _loc3_:Vector.<int> = undefined;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         _loc3_ = undefined;
         _loc2_ = 0;
         _loc4_ = 0;
         _loc3_ = undefined;
         _loc2_ = 0;
         _loc4_ = 0;
         resetSkill5Mybuff();
         if(param1 == 71)
         {
            _loc3_ = new Vector.<int>();
            getKeydirs(22,_loc3_,1);
            getKeydirs(24,_loc3_,2);
            getKeydirs(21,_loc3_,4);
            getKeydirs(23,_loc3_,2);
            if(_loc3_.length > 2)
            {
               param1 = 713;
            }
            else
            {
               _loc2_ = 0;
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  _loc2_ += _loc3_[_loc4_];
                  _loc4_++;
               }
               switch(_loc2_ - 1)
               {
                  case 0:
                     param1 = 711;
                     break;
                  case 1:
                     param1 = 713;
                     break;
                  case 2:
                     param1 = 712;
                     break;
                  case 3:
                     param1 = 715;
                     break;
                  case 5:
                     param1 = 714;
                     break;
                  default:
                     param1 = 713;
               }
            }
         }
         else if(param1 == 73)
         {
            _loc3_ = new Vector.<int>();
            getKeydirs(22,_loc3_,1);
            getKeydirs(24,_loc3_,2);
            getKeydirs(21,_loc3_,4);
            getKeydirs(23,_loc3_,2);
            if(_loc3_.length > 2)
            {
               param1 = 733;
            }
            else
            {
               _loc2_ = 0;
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  _loc2_ += _loc3_[_loc4_];
                  _loc4_++;
               }
               switch(_loc2_ - 1)
               {
                  case 0:
                     param1 = 731;
                     break;
                  case 1:
                     param1 = 733;
                     break;
                  case 2:
                     param1 = 732;
                     break;
                  case 3:
                     param1 = 735;
                     break;
                  case 5:
                     param1 = 734;
                     break;
                  default:
                     param1 = 733;
               }
            }
         }
         else if(param1 == 75)
         {
            _loc3_ = new Vector.<int>();
            getKeydirs(22,_loc3_,1);
            getKeydirs(24,_loc3_,2);
            getKeydirs(21,_loc3_,4);
            getKeydirs(23,_loc3_,2);
            if(_loc3_.length > 2)
            {
               param1 = 753;
            }
            else
            {
               _loc2_ = 0;
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  _loc2_ += _loc3_[_loc4_];
                  _loc4_++;
               }
               switch(_loc2_ - 1)
               {
                  case 0:
                     _eff5NextAc = 751;
                     break;
                  case 1:
                     _eff5NextAc = 753;
                     break;
                  case 2:
                     _eff5NextAc = 752;
                     break;
                  case 3:
                     _eff5NextAc = 755;
                     break;
                  case 5:
                     _eff5NextAc = 754;
                     break;
                  default:
                     _eff5NextAc = 753;
               }
            }
         }
         super.toSkill(param1);
      }
      
      override public function getIsAttacking() : Boolean
      {
         if(_actionState == 751 || _actionState == 752 || _actionState == 753 || _actionState == 754 || _actionState == 755)
         {
            return true;
         }
         return super.getIsAttacking();
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(_actionState == 751 || _actionState == 752 || _actionState == 753 || _actionState == 754 || _actionState == 755 || _actionState == 711 || _actionState == 712 || _actionState == 713 || _actionState == 714 || _actionState == 715 || _actionState == 731 || _actionState == 732 || _actionState == 733 || _actionState == 734 || _actionState == 735)
         {
            return false;
         }
         return super.canUpdateKeyVelocity();
      }
      
      private function getKeydirs(param1:uint, param2:Vector.<int>, param3:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:int = userVo.keyBoard.getKeyCodeByAction(param1);
         if(_loc5_ > 0)
         {
            _loc4_ = keyboard.getKeyName(_loc5_);
            if(_loc4_ && keyboard.justPressed(_loc4_))
            {
               param2.push(param3);
            }
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc15_:int = 0;
         if(!param10)
         {
            if(currentActionState == 41 || currentActionState == 42 || currentActionState == 43 || currentActionState == 61 || currentActionState == 46)
            {
               param10 = ArrowWJ2Entity;
            }
         }
         if(param10 == ArrowWJ2Entity)
         {
            param2 = param2.clone();
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(skill5Awake2 && param10 == ArrowWJ2Entity && param2.buffId.length == 0)
         {
            param2.buffId = [50048];
            param2.BuffID_Old = [50048];
            _loc15_ = getSkillConfigVo(75).getRealLevel;
            if(this.userVo.isLuoHan_ChenShi)
            {
               _loc15_ = 1;
            }
            param2.buffId[0] = param2.BuffID_Old[0] * 100 + (int(_loc15_ - 1)) / 1 + 1;
         }
         return _loc14_;
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc1_:uint = uint(_actionState);
         if(_actionState == 711 || _actionState == 712 || _actionState == 713 || _actionState == 714 || _actionState == 715)
         {
            _loc1_ = 71;
         }
         else if(_actionState == 731 || _actionState == 732 || _actionState == 733 || _actionState == 734 || _actionState == 735)
         {
            _loc1_ = 73;
         }
         else if(_actionState == 751 || _actionState == 752 || _actionState == 753 || _actionState == 754 || _actionState == 755)
         {
            _loc1_ = 75;
         }
         _skillConfigVo = getSkillConfigVo(_loc1_);
         return _skillConfigVo;
      }
      
      override protected function getMp(param1:int) : int
      {
         if(param1 == 711 || param1 == 712 || param1 == 713 || param1 == 714 || param1 == 715)
         {
            param1 = 71;
         }
         else if(param1 == 731 || param1 == 732 || param1 == 733 || param1 == 734 || param1 == 735)
         {
            param1 = 73;
         }
         else if(param1 == 751 || param1 == 752 || param1 == 753 || param1 == 754 || param1 == 755)
         {
            param1 = 75;
         }
         return super.getMp(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(!(_actionState == 75 || currentActionState == 751 || currentActionState == 752 || currentActionState == 753 || currentActionState == 754 || currentActionState == 755))
         {
            if(this._body && this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
            }
         }
         if(_actionState != 73)
         {
         }
         if(_actionState != 72)
         {
            if(_actionState != 74)
            {
               if(_actionState == 751 || _actionState == 752 || _actionState == 753 || _actionState == 754 || _actionState == 755)
               {
                  if(nowAnimation && nowAnimation.currentFrame >= 8)
                  {
                     addEffect5_1();
                  }
               }
            }
         }
      }
      
      private function addEffect4_1() : void
      {
      }
      
      private function addEffect2_1() : void
      {
         var _loc2_:Vector2D = new Vector2D(0,0);
         _loc2_ = this.position.clone();
         var _loc1_:SkillConfigVO = this.skillConfigVo.clone();
         _loc1_.shootTime = 0;
         _loc1_.x = _loc1_.y = 0;
         _effect2_1 = addSKillEntity("effect2_1",_loc1_,_loc2_,false,this.userVo.campId,2);
         maxVelocity.setxy(_loc1_.shootSpeedX,Math.abs(_loc1_.shootSpeedY));
         if(onGround == false)
         {
            resetFloor();
         }
      }
      
      private function addEffect2_2() : void
      {
         var _loc1_:Vector2D = new Vector2D(0,0);
         _loc1_ = this.position.clone();
         _effect2_2 = addSKillEntity("effect2_2",this.skillConfigVo,_loc1_,true,this.userVo.campId,2);
      }
      
      private function addEffect5_1() : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc1_:Number = NaN;
         if(_eff5NeedShoots.length == 0)
         {
            return;
         }
         var _loc2_:int = _eff5NeedShoots.shift();
         if(_loc2_ >= 0)
         {
            _loc4_ = this.position.clone();
            _loc3_ = getSkillConfigVo(75).clone();
            if(!skill5Awake1)
            {
               if(skill5Awake2)
               {
                  _loc3_.myBuff = [];
               }
            }
            _loc1_ = 0;
            _loc1_ = 0.005555555555555556 * 3.141592653589793;
            if(currentActionState == 753)
            {
               _loc1_ *= 0;
               _loc3_.x = 27;
               if(_loc2_ == 0)
               {
                  _loc3_.y = -45;
               }
               else if(_loc2_ == 1)
               {
                  _loc3_.y = -59;
               }
               else if(_loc2_ == 2)
               {
                  _loc3_.y = -31;
               }
            }
            else if(currentActionState == 751)
            {
               _loc1_ *= -90;
               _loc3_.y = -74;
               if(_loc2_ == 0)
               {
                  _loc3_.x = -19;
               }
               else if(_loc2_ == 1)
               {
                  _loc3_.x = -33;
               }
               else if(_loc2_ == 2)
               {
                  _loc3_.x = -5;
               }
            }
            else if(currentActionState == 752)
            {
               _loc1_ *= -45;
               _loc3_.x = 9;
               if(_loc2_ == 0)
               {
                  _loc3_.x = 9;
                  _loc3_.y = -55;
               }
               else if(_loc2_ == 1)
               {
                  _loc3_.x = 0;
                  _loc3_.y = -55;
               }
               else if(_loc2_ == 2)
               {
                  _loc3_.x = 18;
                  _loc3_.y = -55;
               }
            }
            else if(currentActionState == 754)
            {
               _loc1_ *= 45;
               _loc3_.x = 29;
               if(_loc2_ == 0)
               {
                  _loc3_.x = 29;
                  _loc3_.y = -25;
               }
               else if(_loc2_ == 1)
               {
                  _loc3_.x = 20;
                  _loc3_.y = -25;
               }
               else if(_loc2_ == 2)
               {
                  _loc3_.x = 38;
                  _loc3_.y = -25;
               }
            }
            else if(currentActionState == 755)
            {
               _loc1_ *= 90;
               _loc3_.y = 2;
               if(_loc2_ == 0)
               {
                  _loc3_.x = 20;
               }
               else if(_loc2_ == 1)
               {
                  _loc3_.x = 34;
               }
               else if(_loc2_ == 2)
               {
                  _loc3_.x = 6;
               }
            }
            addEff1(_loc1_,_loc3_,null);
         }
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _effect2_1 = null;
         _effect2_2 = null;
         addEffect2_1();
      }
      
      override protected function onStartShoot() : void
      {
         var _loc2_:SkillConfigVO = null;
         var _loc3_:SkillConfigVO = skillConfigVo.clone();
         var _loc1_:Number = 0;
         _loc1_ = 0.005555555555555556 * 3.141592653589793;
         if(currentActionState == 713)
         {
            _loc3_.x = 26;
            _loc3_.y = -39;
            addEff1(_loc1_ * -30,_loc3_,ArrowWJ2Entity);
            addEff1(0,_loc3_,ArrowWJ2Entity);
            addEff1(_loc1_ * 30,_loc3_,ArrowWJ2Entity);
         }
         else if(currentActionState == 711)
         {
            _loc3_.x = -17;
            _loc3_.y = -80;
            addEff1(_loc1_ * -120,_loc3_,ArrowWJ2Entity);
            addEff1(_loc1_ * -90,_loc3_,ArrowWJ2Entity);
            addEff1(_loc1_ * -60,_loc3_,ArrowWJ2Entity);
         }
         else if(currentActionState == 712)
         {
            _loc3_.x = 19;
            _loc3_.y = -54;
            addEff1(_loc1_ * -75,_loc3_,ArrowWJ2Entity);
            addEff1(_loc1_ * -45,_loc3_,ArrowWJ2Entity);
            addEff1(_loc1_ * -15,_loc3_,ArrowWJ2Entity);
         }
         else if(currentActionState == 714)
         {
            _loc3_.x = 32;
            _loc3_.y = -24;
            addEff1(_loc1_ * 15,_loc3_,ArrowWJ2Entity);
            addEff1(_loc1_ * 45,_loc3_,ArrowWJ2Entity);
            addEff1(_loc1_ * 75,_loc3_,ArrowWJ2Entity);
         }
         else if(currentActionState == 715)
         {
            _loc3_.x = 18;
            _loc3_.y = 8;
            addEff1(_loc1_ * 60,_loc3_,ArrowWJ2Entity);
            addEff1(_loc1_ * 90,_loc3_,ArrowWJ2Entity);
            addEff1(_loc1_ * 120,_loc3_,ArrowWJ2Entity);
         }
         else if(currentActionState == 733)
         {
            addEff1(0,_loc3_,null);
         }
         else if(currentActionState == 731)
         {
            _loc3_.x = 10;
            _loc3_.y = -54;
            addEff1(_loc1_ * -90,_loc3_,null);
         }
         else if(currentActionState == 732)
         {
            addEff1(_loc1_ * -45,_loc3_,null);
         }
         else if(currentActionState == 734)
         {
            _loc3_.y = -24;
            addEff1(_loc1_ * 45,_loc3_,null);
         }
         else if(currentActionState == 735)
         {
            _loc3_.x = 10;
            _loc3_.y = 0;
            addEff1(_loc1_ * 90,_loc3_,null);
         }
         else if(currentActionState == 43)
         {
            _loc2_ = _loc3_.clone();
            _loc2_.y -= 20;
            addEff1(_loc1_ * 0,_loc2_,ArrowWJ2Entity);
            _loc2_ = _loc3_.clone();
            _loc2_.y += 20;
            addEff1(_loc1_ * 0,_loc2_,ArrowWJ2Entity);
            super.onStartShoot();
         }
         else if(currentActionState == 61)
         {
            _loc2_ = _loc3_.clone();
            _loc2_.y -= 20;
            addEff1(_loc1_ * 0,_loc2_,ArrowWJ2Entity);
            _loc2_ = _loc3_.clone();
            _loc2_.y += 20;
            addEff1(_loc1_ * 0,_loc2_,ArrowWJ2Entity);
            super.onStartShoot();
         }
         else
         {
            super.onStartShoot();
         }
      }
      
      private function addEff1(param1:Number, param2:SkillConfigVO, param3:Class) : void
      {
         var _loc6_:SkillConfigVO = null;
         var _loc4_:int = 0;
         var _loc10_:Boolean = false;
         var _loc8_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         _loc6_ = param2.clone();
         _loc6_.shootSpeedY = _loc6_.shootSpeedX * Math.sin(param1);
         _loc6_.shootSpeedX *= Math.cos(param1);
         if(skill5Awake2 && param3)
         {
            if(_loc6_.buffId.length == 0)
            {
               _loc6_.buffId = [50048];
               _loc6_.BuffID_Old = [50048];
               _loc4_ = getSkillConfigVo(75).getRealLevel;
               if(this.userVo.isLuoHan_ChenShi)
               {
                  _loc4_ = 1;
               }
               _loc6_.buffId[0] = _loc6_.BuffID_Old[0] * 100 + (int(_loc4_ - 1)) / 1 + 1;
            }
         }
         if(_skillConfigVo5 && param2.id == getSkillConfigVo(75).id)
         {
            _loc10_ = true;
            for each(_loc9_ in _eff5NeedShoots)
            {
               if(_loc9_ < 0)
               {
                  _loc10_ = false;
                  break;
               }
            }
            if(skill5Awake1 && _loc10_)
            {
               _loc8_ = _loc6_.shootSpeedX;
               _loc7_ = _loc6_.shootSpeedY;
               _loc6_ = _loc6_.subs[0];
               _loc6_.shootSpeedX = _loc8_;
               _loc6_.shootSpeedY = _loc7_;
               _loc9_ = 0;
               while(_loc9_ < _loc6_.skillCountAdd.length)
               {
                  _loc5_ = _skill5ArrowNum - 6;
                  if(_loc5_ > 20)
                  {
                     _loc5_ = 12;
                  }
                  _loc6_.skillCountAdd[_loc9_] = Number(_loc6_.skillCountAdd[_loc9_]) + Number(_loc6_.skillCountAdd[_loc9_]) * 0.05 * _loc5_;
                  _loc9_++;
               }
               if(_loc6_.shootSpeedY < 0 && _loc6_.shootSpeedX == 0)
               {
                  _loc6_.targetMove = new Point(0,210);
               }
               else if(_loc6_.shootSpeedY > 0 && _loc6_.shootSpeedX == 0)
               {
                  _loc6_.targetMove = new Point(0,-210);
               }
               addSKillEntity("effect5_2",_loc6_,this.position.clone(),true,this.userVo.campId,1,2,2,-1,param3);
               _eff5NeedShoots.length = 0;
            }
            else
            {
               addSKillEntity(_loc6_.assetLink[0],_loc6_,this.position,true,this.userVo.campId,1,2,2,-1,param3);
            }
         }
         else
         {
            addSKillEntity(_loc6_.assetLink[0],_loc6_,this.position,true,this.userVo.campId,1,2,2,-1,param3);
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 75)
         {
            _eff5 = false;
            _actionState = _eff5NextAc;
            updateAnimation();
            _nowAnimation.loop = false;
            _isAttack = true;
            return;
         }
         if(currentActionState == 721)
         {
            if(_body)
            {
               updateBodyVelocity(new Vec2(0,_body.velocity.y));
            }
            else
            {
               updateBodyVelocity(new Vec2(0,0));
            }
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(_actionState == 74)
         {
            if(skillConfigVo.id == 1107240)
            {
               param1 = 60;
            }
         }
         else if(_actionState == 72)
         {
            if(skillConfigVo.id == 1107220)
            {
               param1 = 60;
            }
         }
         super.updateAnimation(param1);
      }
      
      override public function handCollide(param1:BodyUserData) : void
      {
         super.handCollide(param1);
      }
      
      override public function destory() : void
      {
         resetSkill5Mybuff();
         removeAllArrow();
         super.destory();
      }
   }
}

