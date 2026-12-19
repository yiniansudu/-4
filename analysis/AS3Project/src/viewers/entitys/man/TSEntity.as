package viewers.entitys.man
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.enemys.E3013;
   import viewers.entitys.man.skills.TsSkill4;
   
   public class TSEntity extends RoleEntity
   {
      
      private var _effect2:E3013;
      
      private var _effect3_1:BitmapSprite;
      
      private var _effect4:TsSkill4;
      
      private var _effect5_1:SkillEntity;
      
      private var _effect5_3:SkillEntity;
      
      private var _effect5_2:SkillEntity;
      
      private var _effect52:BitmapSprite;
      
      private var _effect53:BitmapSprite;
      
      private var _effect21:BitmapSprite;
      
      private var skill3Ratio:Number = 0.01;
      
      private var _hasEffect5_1:Boolean;
      
      public function TSEntity()
      {
         super();
      }
      
      override public function canCollide() : Boolean
      {
         if(_effect21)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.skill3Ratio = this.userVo.configVo.param2.skill3Ratio;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc3_:Vector.<Texture> = undefined;
         var _loc6_:int = userVo.keyBoard.getActionByKey(param1);
         var _loc5_:Boolean = false;
         var _loc7_:SkillConfigVO = this.getSkillConfigVo(_loc6_);
         if(_loc7_ && _loc7_.closed)
         {
            return;
         }
         if(_loc6_ == 71 && getAttacking() == false)
         {
            if(BattleModelManager.getIns().levelInfo.isLuoHan_JB())
            {
               return;
            }
            _loc2_ = getMpEnough(_loc6_);
            _loc4_ = getSillOpen(_loc6_);
            _loc8_ = getCdOk(_loc6_);
            if(_loc2_ && _loc4_ && _loc8_)
            {
               _loc5_ = true;
            }
            if(_effect2 && _effect2.used == false)
            {
               if(manConfigVo.skills["effect1"].level == 0)
               {
                  return;
               }
               if(_loc5_ == false)
               {
                  return;
               }
               _effect2.used = true;
               _effect2.toAttack(_loc6_);
               _effect2 = null;
               skill(_loc6_);
               return;
            }
         }
         else if(_loc6_ == 72)
         {
            if(getAttacking() == false)
            {
               if(_effect2)
               {
                  _loc2_ = getMpEnough(_loc6_);
                  _loc2_ = true;
                  _loc4_ = getSillOpen(_loc6_);
                  _loc8_ = getCdOk(_loc6_);
                  if(_loc2_ && _loc4_ && _loc8_)
                  {
                     _loc5_ = true;
                  }
                  if(_loc5_ == false)
                  {
                     return;
                  }
                  if(_effect2.used)
                  {
                     return;
                  }
                  _effect2.used = true;
                  if(!_effect21)
                  {
                     _loc3_ = _assetDict["ac"]["effect21"];
                     _effect21 = new BitmapSprite(_loc3_);
                     _effect21.loop = false;
                     _effect21.x = this.position.x;
                     _effect21.y = this.position.y;
                     BattleMap.Ins.addChild(_effect21);
                     GameFrame.juggler.add(_effect21);
                     _effect21.scaleX = _direction;
                     _nowAnimation.destroy();
                  }
                  return;
               }
            }
            else if(_effect2)
            {
               return;
            }
         }
         else if(_loc6_ == 74 && getAttacking() == false)
         {
            if(BattleModelManager.getIns().levelInfo.isLuoHan_HuanXI() || BattleModelManager.getIns().levelInfo.isLuoHan_BuDai() || BattleModelManager.getIns().levelInfo.isLuoHan_KanMeng() || BattleModelManager.getIns().levelInfo.isLuoHan_XianLong() || BattleModelManager.getIns().levelInfo.isLuoHan_HuFu() || BattleModelManager.getIns().levelInfo.isLuoHan_DaXian() || BattleModelManager.getIns().levelInfo.isLuoHan_BaJiao() || BattleModelManager.getIns().levelInfo.isLuoHan_TanShou() || BattleModelManager.getIns().levelInfo.isLuoHan_CanMei())
            {
               return;
            }
            if(_effect2 && _effect2.used == false)
            {
               if(manConfigVo.skills["effect4"].level == 0)
               {
                  return;
               }
               _loc2_ = getMpEnough(_loc6_);
               _loc4_ = getSillOpen(_loc6_);
               _loc8_ = getCdOk(_loc6_);
               if(_loc2_ && _loc4_ && _loc8_)
               {
                  _loc5_ = true;
               }
               if(_loc5_ == false)
               {
                  return;
               }
               _effect2.used = true;
               _effect2.toAttack(_loc6_);
               _effect2 = null;
               skill(_loc6_);
               return;
            }
         }
         else if(_loc6_ == 75)
         {
            if(_onGround == false && !_effect5_2)
            {
               return;
            }
            addEff5_3();
         }
         if(_effect2 && _effect2.used)
         {
            return;
         }
         super.onKeyDown(param1);
      }
      
      override protected function onHurt() : void
      {
         super.onHurt();
         if(_effect21)
         {
            _effect21.destroy();
            _effect21 = null;
         }
      }
      
      override protected function hurt() : void
      {
         super.hurt();
         if(_effect5_1)
         {
            BattleModelManager.getIns().removeEntityByUid(_effect5_1.Id,true);
         }
         if(this._body.gravMass != _gravity && _gravity != 0)
         {
            this._body.gravMass = _gravity;
         }
         _effect5_1 = null;
         if(_effect52)
         {
            _effect52.destroy();
         }
         _effect52 = null;
         if(_effect5_2)
         {
            BattleModelManager.getIns().removeEntityByUid(_effect5_2.Id,true);
         }
         _effect5_2 = null;
         if(_effect4)
         {
            _effect4.destroy();
         }
         _effect4 = null;
         if(_effect3_1)
         {
            _effect3_1.destroy();
            _effect3_1 = null;
            if(currentActionState != 5)
            {
               toIdle();
            }
         }
         if(_effect21)
         {
            _effect21.destroy();
            _effect21 = null;
         }
      }
      
      override public function attack(param1:int = 41) : void
      {
         param1 = 41;
         super.attack(param1);
      }
      
      override protected function toRunAttack() : void
      {
         _attackIndex = 0;
         _actionState = 1;
         attack();
      }
      
      override protected function idle() : void
      {
         super.idle();
         if(_body)
         {
            if(this._body.gravMass != _gravity && _gravity != 0 && !canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
            }
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         _body.gravMass = 0;
         _body.velocity.setxy(0,0);
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override public function addSon(param1:Entity) : void
      {
         var _loc2_:RoleConfigVO = null;
         super.addSon(param1);
         if(param1 is E3013)
         {
            param1.bodyPosition.y -= 20;
            _loc2_ = param1.userVo.configVo;
            param1.userVo.level = this.userVo.level;
            param1.userVo.atk = this.userVo.atk;
            param1.userVo.hit = this.userVo.hit;
            param1.userVo.critical = this.userVo.critical;
            param1.userVo.toughness = this.userVo.toughness;
            param1.userVo.lucky = this.userVo.lucky;
            param1.userVo.guardian = this.userVo.guardian;
            param1.userVo.magRes = this.userVo.magRes;
            param1.userVo.reduceMagDef = this.userVo.reduceMagDef;
            param1.userVo.protectedData.build(param1.userVo.cloneToObject());
            param1.userVo.isLuoHan_ChenShi = this.userVo.isLuoHan_ChenShi;
            param1.userVo.oldAtk = param1.userVo.atk;
            param1.userVo.noAddBuff = true;
            _effect2 = param1 as E3013;
            _effect2.oldLev = this.userVo.level;
            _effect2.setSkill14(manConfigVo.skills["effect1"].level,manConfigVo.skills["effect4"].level,skillConfigVo);
         }
      }
      
      override protected function skill3() : void
      {
         if(_effect3_1)
         {
            _effect3_1.destroy();
            _effect3_1 = null;
         }
         var _loc1_:Vector.<Texture> = _assetDict["ac"]["effect3_1"];
         _effect3_1 = new BitmapSprite(_loc1_);
         _effect3_1.x = 20 * _direction;
         _effect3_1.y = -42;
         Sprite(_display.getChildAt(0)).addChild(_effect3_1);
         GameFrame.juggler.add(_effect3_1);
         super.skill3();
         _body.gravMass = 0;
         _body.velocity.setxy(0,0);
      }
      
      override protected function skill4() : void
      {
         if(_effect4)
         {
            _effect4.destroy();
            _effect4 = null;
         }
         super.skill4();
         if(_onGround == false)
         {
            _body.gravMass = 0;
            _body.velocity.setxy(0,0);
         }
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         if(!_effect5_3)
         {
         }
         _effect5_3 = null;
         if(!_effect5_1)
         {
         }
         _effect5_1 = null;
         _hasEffect5_1 = false;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc8_:Point = null;
         var _loc7_:Vector2D = null;
         var _loc4_:PlayerEntity = null;
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc6_:PlayerEntity = null;
         var _loc5_:Vector2D = null;
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(_effect2 && _effect2.deleted)
         {
            _effect2 = null;
         }
         if(!_effect2)
         {
         }
         if(_actionState != 71 && _actionState != 74 && _actionState != 75 && _actionState != 73)
         {
            if(this._body && this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
            }
         }
         if(_effect21 && _effect21.isComplete)
         {
            if(_effect2)
            {
               _loc8_ = new Point(_effect2.bodyPosition.x,_effect2.bodyPosition.y);
               if(isNaN(_loc8_.x))
               {
                  _loc8_.x = this._body.position.x;
               }
               if(isNaN(_loc8_.y))
               {
                  _loc8_.y = this._body.position.y;
               }
               if(_loc8_.x < 40)
               {
                  _loc8_.x = 48;
               }
               if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
               {
                  try
                  {
                     _loc7_ = new Vector2D(_loc8_.x,_loc8_.y);
                     _loc4_ = getPlayer1();
                     _loc2_ = getPlayer2();
                     if(_loc4_.Id != this.Id)
                     {
                        _loc3_ = _loc4_.position.subtract(_loc7_);
                     }
                     else if(_loc2_.Id != this.Id)
                     {
                        _loc3_ = _loc2_.position.subtract(_loc7_);
                     }
                     if(_loc3_.length >= 940 - 60)
                     {
                        if(_loc3_.x < 0)
                        {
                           _loc7_.x -= _loc3_.length - (940 - 60);
                        }
                        else
                        {
                           _loc7_.x += _loc3_.length - (940 - 60);
                        }
                     }
                     this._body.position.setxy(_loc7_.x,_loc7_.y);
                  }
                  catch(error:Error)
                  {
                     SimpleTextLog.getIns().log2("ts.error");
                     this._body.position.setxy(_loc8_.x,_loc8_.y);
                  }
               }
               else
               {
                  this._body.position.setxy(_loc8_.x,_loc8_.y);
               }
               _effect2.destory();
               _effect2 = null;
            }
            _effect21.destroy();
            _effect21 = null;
            _actionState = 0;
            toIdle();
         }
         if(_actionState == 73)
         {
            if(_nowAnimation.currentFrame >= 60)
            {
               toEffect31();
            }
         }
         else if(_actionState == 74)
         {
            if(_nowAnimation.currentFrame >= 5)
            {
               addEff4_1();
            }
         }
         else if(_actionState == 75)
         {
            if(_nowAnimation.currentFrame >= 8)
            {
               addEff5_1();
               if(userVo.isPk && userVo.campId != 1)
               {
                  _loc6_ = this.userVo.getHatredEntity();
                  if(_loc6_)
                  {
                     if(_effect5_2)
                     {
                        _loc5_ = new Vector2D(_effect5_2.position.x,0);
                        _loc5_ = _loc5_.subtract(new Vector2D(_loc6_.position.x,0));
                        if(_loc5_.length < 130 || _effect5_2.position.x < _effect5_2.screenRange.x + 130 || _effect5_2.position.x >= _effect5_2.screenRange.width - 130)
                        {
                           handKey(userVo.keyBoard.getKeyCodeByAction(75),1);
                           handKey(userVo.keyBoard.getKeyCodeByAction(75),0);
                        }
                     }
                  }
               }
            }
            if(_hasEffect5_1 && !_effect52)
            {
            }
            if(_effect5_2 && _effect5_2.deleted && !_effect5_3 || _hasEffect5_1 && !_effect52 && !_effect5_3)
            {
               if(_effect5_1)
               {
                  _effect5_1.destory();
               }
               if(_effect52)
               {
                  _effect52.destroy();
               }
               body.gravMass = _gravity;
               maxVelocity.y = 0;
               toIdle();
               _effect5_1 = null;
               _effect5_2 = null;
               _effect52 = null;
            }
            if(_effect53 && _effect53.isComplete)
            {
               toIdle();
               _effect53.destroy();
               _effect53 = null;
            }
         }
      }
      
      private function addEff5_3() : void
      {
         if(!_effect5_2)
         {
            return;
         }
         if(_effect5_1)
         {
            _effect5_1.destory();
         }
         if(_effect52)
         {
            _effect52.destroy();
         }
         _effect52 = null;
         var _loc2_:SkillConfigVO = skillConfigVo;
         _loc2_ = _loc2_.subs[0];
         _effect5_3 = addSKillEntity("effect5_3",_loc2_,_effect5_2.position.clone(),false,this.userVo.campId);
         _effect5_3.createMyBuff();
         _effect5_2.destory();
         _effect5_2 = null;
         var _loc1_:Vector.<Texture> = _assetDict["ac"]["effect53"];
         _effect53 = new BitmapSprite(_loc1_);
         _effect53.loop = false;
         Sprite(this._display.getChildAt(0)).addChild(_effect53);
         GameFrame.juggler.add(_effect53);
         _effect53.scaleX = _direction;
         this.getWingTexture(753,_effect53);
         body.gravMass = _gravity;
         maxVelocity.y = 0;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect5_2")
         {
            _effect5_2 = _loc14_;
         }
         return _loc14_;
      }
      
      private function addEff5_1() : void
      {
         if(_effect5_1)
         {
            if(_effect5_1.deleted == false && this.body)
            {
               _effect5_1.bodyPosition.setxy(this.bodyPosition.x,this.bodyPosition.y + 30);
            }
            return;
         }
         if(_hasEffect5_1)
         {
            return;
         }
         var _loc2_:SkillConfigVO = this.skillConfigVo.clone();
         _loc2_.shootFrame = 0;
         _loc2_.shootSpeedX = 0;
         _loc2_.x = _loc2_.y = 0;
         _effect5_1 = addSKillEntity("effect5_1",_loc2_,this.position.clone(),true,-1);
         var _loc1_:Vector.<Texture> = _assetDict["ac"]["effect52"];
         _effect52 = new BitmapSprite(_loc1_);
         Sprite(this._display.getChildAt(0)).addChild(_effect52);
         GameFrame.juggler.add(_effect52);
         _effect52.scaleX = _direction;
         this.getWingTexture(752,_effect52);
         body.gravMass = 0.2;
         maxVelocity.y = 40;
         body.velocity.y = -40;
         _hasEffect5_1 = true;
      }
      
      private function addEff4_1() : void
      {
         if(_effect4)
         {
            return;
         }
         var _loc2_:Vector.<Texture> = _assetDict["ac"]["effect4_1"];
         var _loc1_:Vector.<Texture> = _assetDict["ac"]["effect4_2"];
         _effect4 = new TsSkill4(_loc2_,_loc1_,skillConfigVo);
         Sprite(_display.getChildAt(0)).addChild(_effect4.effect4_2);
         Sprite(_display.getChildAt(0)).addChildAt(_effect4.effect4_1,0);
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_effect2)
         {
            _effect2.destory();
            _effect2 = null;
         }
         if(_effect21)
         {
            _effect21.destroy();
            _effect21 = null;
         }
      }
      
      override public function setYun(param1:Boolean) : void
      {
         super.setYun(param1);
         if(param1)
         {
            if(_effect52)
            {
               _effect52.destroy();
            }
            _effect52 = null;
            if(_effect5_2)
            {
               BattleModelManager.getIns().removeEntityByUid(_effect5_2.Id,true);
            }
            _effect5_2 = null;
            if(_effect53)
            {
               _effect53.destroy();
               _effect53 = null;
            }
         }
      }
      
      public function getPlayer1() : PlayerEntity
      {
         var _loc2_:PlayerEntity = null;
         var _loc1_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p1.entitieId) as PlayerEntity;
         if(_loc1_ && _loc1_.isDie == false)
         {
            _loc2_ = _loc1_;
         }
         return _loc2_;
      }
      
      public function getPlayer2() : PlayerEntity
      {
         var _loc2_:PlayerEntity = null;
         var _loc1_:PlayerEntity = null;
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p2.entitieId) as PlayerEntity;
            if(_loc1_ && _loc1_.isDie == false)
            {
               _loc2_ = _loc1_;
            }
         }
         return _loc2_;
      }
      
      override protected function onKeyUp(param1:uint) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         super.onKeyUp(param1);
         if(currentActionState == 73)
         {
            if(userVo)
            {
               _loc3_ = userVo.keyBoard.getKeyCodeByAction(73);
            }
            if(_loc3_ > 0)
            {
               _loc2_ = keyboard.getKeyName(_loc3_);
               if(keyboard.justReleased(_loc2_))
               {
                  toEffect31();
               }
            }
         }
      }
      
      private function toEffect31() : void
      {
         if(!_effect3_1)
         {
            return;
         }
         if(_effect3_1)
         {
            _effect3_1.destroy();
         }
         _effect3_1 = null;
         var _loc2_:SkillConfigVO = skillConfigVo.clone();
         var _loc1_:int = _nowAnimation.currentFrame;
         _loc1_ = Math.min(60,_loc1_);
         _loc2_.skillDefault += _loc1_ * this.skill3Ratio;
         addSKillEntity(_loc2_.assetLink[0],_loc2_,this.position,true,this.userVo.campId);
         this.nowAnimation.gotoFrame(91);
      }
   }
}

