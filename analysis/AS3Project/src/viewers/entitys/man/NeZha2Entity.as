package viewers.entitys.man
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.media.SoundChannel;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.skills.SkillParam;
   import models.vo.BodyUserData;
   import models.vo.BuffConfigVO;
   import models.vo.BuffVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.skills.nz2.NZ2Attack1;
   import viewers.entitys.man.skills.nz2.NZ2JumpAttack;
   import viewers.entitys.man.skills.nz2.NZ2Skill5;
   
   public class NeZha2Entity extends RoleEntity
   {
      
      private var attack1_0:SkillEntity;
      
      private var _keyPressFrame:int;
      
      private var skill2Cfg:Object;
      
      private var skill4Cfg:Object;
      
      private var skill5Cfg:Object;
      
      private var skill3Cfg:Object;
      
      private var _currStaySkyTime:int = -1;
      
      private var effect2_0:SkillEntity;
      
      private var currSkill4Time:int = 0;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _skill4subIndex:int;
      
      private var skill5Index:int = 0;
      
      private var attack1Cfg:Object;
      
      private var ying_releaseSkc:SkillConfigVO;
      
      private var ying_releaseSkc1:SkillConfigVO;
      
      private var _attacked_effect4_3:Object;
      
      private var startCd:int;
      
      private var _skill4Open:Boolean;
      
      private var effect51Effect:Array;
      
      private var _hasEffect51Effect:Boolean;
      
      private var _attack1SoundChannel:SoundChannel;
      
      private var _cdSkill4:int;
      
      private var _nextNeedOnGround:Boolean;
      
      public function NeZha2Entity()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Object = null;
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.attack1Cfg = this.userVo.configVo.param2.attack1;
               this.skill2Cfg = this.userVo.configVo.param2.skill2;
               this.skill3Cfg = this.userVo.configVo.param2.skill3;
               this.skill4Cfg = this.userVo.configVo.param2.skill4;
               this.skill5Cfg = this.userVo.configVo.param2.skill5;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(!attack1Cfg)
         {
            attack1Cfg = {"skillDefaultConst":20};
         }
         if(!attack1Cfg.press)
         {
            attack1Cfg.press = {
               "perFrame":3,
               "zoom":0.2,
               "speed":1
            };
         }
         if(!skill2Cfg)
         {
            skill2Cfg = {
               "gravMass":0,
               "time":[3000],
               "delBuff":[80519,80523],
               "moveSpeed":300
            };
         }
         if(!skill3Cfg)
         {
            skill3Cfg = {
               "c":[1,1,1,1,1],
               "d":[1,1,1],
               "minMaxTime":[500,4000]
            };
         }
         if(!skill4Cfg)
         {
            skill4Cfg = {
               "startCd":100,
               "fireCd":200,
               "ying_skillIds":[1014010,1014011],
               "ying_releaseSkillId":1114044,
               "ying_buffId":9903401,
               "awake1":{"ying_releaseSkillId":1114144},
               "delBuffNum":4,
               "yang_buffIds":[[80529,100]]
            };
         }
         if(!skill4Cfg.ying_skillIds)
         {
            skill4Cfg.ying_skillIds = [1014010,1014011];
            skill4Cfg.ying_releaseSkillId = 1114044;
            skill4Cfg.ying_buffId = 9903401;
            skill4Cfg.awake1 = {"ying_releaseSkillId":1114144};
         }
         if(!skill5Cfg)
         {
            skill5Cfg = {
               "shootFrame":8,
               "hand":{
                  "x":0,
                  "y":0,
                  "w":260,
                  "h":180
               }
            };
         }
         this.effect51Effect = [];
         if(skill5Cfg.glow)
         {
            _loc2_ = 0;
            while(_loc2_ < skill5Cfg.glow.length)
            {
               _loc1_ = skill5Cfg.glow[_loc2_];
               this.effect51Effect.push(new GlowFilter(_loc1_.color,1,_loc1_.blurX,_loc1_.blurX,_loc1_.strength));
               _loc2_++;
            }
         }
         _attacked_effect4_3 = {};
      }
      
      override protected function getMp(param1:int) : int
      {
         if(param1 == 751)
         {
            param1 = 75;
         }
         return super.getMp(param1);
      }
      
      public function get skill2Awake1() : Boolean
      {
         return getSkillConfigVo(72).id == 1114120;
      }
      
      public function get skill4Awake1() : Boolean
      {
         return getSkillConfigVo(74).id == 1114140;
      }
      
      public function get skill4Awake2() : Boolean
      {
         return getSkillConfigVo(74).id == 1114240;
      }
      
      public function get isSkill4Open() : Boolean
      {
         return _skill4Open;
      }
      
      public function get skill2Lv() : int
      {
         return getSkillConfigVo(72).getRealLevel;
      }
      
      override protected function hurt() : void
      {
         super.hurt();
      }
      
      override protected function getStayInSky() : Boolean
      {
         if(_currStaySkyTime > 0)
         {
            return true;
         }
         return super.getStayInSky();
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:int = userVo.keyBoard.getActionByKey(param1);
         if(!(_loc2_ == 71 && getAttacking() == false))
         {
            if(_loc2_ == 72 && getAttacking() == false)
            {
               if(_nextNeedOnGround || _currStaySkyTime > 0)
               {
                  return;
               }
            }
            else if(_loc2_ == 74)
            {
               if(_cdSkill4 > 0)
               {
                  return;
               }
               if(_skill4Open)
               {
                  _cdSkill4 = 500;
                  _skill4Open = false;
                  return;
               }
            }
         }
         super.onKeyDown(param1);
      }
      
      override protected function onKeyUp(param1:uint) : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         super.onKeyUp(param1);
         var _loc3_:int = userVo.keyBoard.getActionByKey(param1);
         if(currentActionState == 41)
         {
            if(userVo)
            {
               _loc4_ = userVo.keyBoard.getKeyCodeByAction(41);
            }
            if(_loc4_ > 0)
            {
               _loc2_ = keyboard.getKeyName(_loc4_);
               if(keyboard.justReleased(_loc2_) && _keyPressFrame == 0)
               {
                  toAtt1(_nowAnimation.currentFrame);
               }
            }
         }
      }
      
      override protected function getWingTexture(param1:int, param2:Sprite) : void
      {
         super.getWingTexture(param1,param2);
         if(param2 && _wingEntity)
         {
            param2.addChildAt(_wingEntity.display,0);
            if(BitmapSprite(param2))
            {
               BitmapSprite(param2).addWing(_wingEntity);
               _wingEntity.advanceTime(this.direction,BitmapSprite(param2));
            }
         }
      }
      
      override public function getIsAttacking() : Boolean
      {
         if(_actionState == 751)
         {
            return true;
         }
         return super.getIsAttacking();
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc1_:uint = uint(_actionState);
         if(_actionState == 751)
         {
            _loc1_ = 75;
            return getSkillConfigVo(_loc1_);
         }
         return super.skillConfigVo;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc1_:int = 0;
         if(currentActionState == 72)
         {
            _loc1_ = Math.min(skill2Lv - 1,skill2Cfg.time.length - 1);
            _currStaySkyTime = skill2Cfg.time[_loc1_];
            if(skill2Awake1)
            {
               _currStaySkyTime = skill2Cfg.awake1.time[_loc1_];
            }
            _gravMass0Num = _gravMass0Num + 1;
            setStayInSKy(true);
            _isJump = _isJump2 = _isJump3 = false;
            if(!_onGround)
            {
               _nextNeedOnGround = true;
            }
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function setStayInSKy(param1:Boolean) : void
      {
         super.setStayInSKy(param1);
         if(param1)
         {
            _body.gravMass = 0;
            _body.velocity.setxy(0,0);
         }
         else
         {
            _currStaySkyTime = -1;
            if(this._body && this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
            }
         }
      }
      
      override protected function cancelStayInSKy() : void
      {
         super.cancelStayInSKy();
         if(_currStaySkyTime > 0)
         {
            _gravMass0Num = _gravMass0Num - 1;
            if(_gravMass0Num < 0)
            {
               _gravMass0Num;
            }
            _currStaySkyTime = 0;
            delStaySky();
         }
      }
      
      private function delStaySky() : void
      {
         if(effect2_0)
         {
            effect2_0.destory();
            effect2_0 = null;
         }
         delSkill2Buff();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc2_:int = 0;
         var _loc4_:Number = NaN;
         var _loc6_:int = 0;
         super.advanceTime(param1);
         if(_actionState == 41)
         {
            _loc7_ = 30;
            if(nowAnimation && nowAnimation.currentFrame >= _loc7_)
            {
               if(_keyPressFrame == 0)
               {
                  toAtt1(30);
               }
            }
         }
         else if(_actionState != 72)
         {
            if(_actionState == 74)
            {
            }
         }
         if(_currStaySkyTime > 0)
         {
            _currStaySkyTime -= param1;
            if(_currStaySkyTime <= 0)
            {
               _currStaySkyTime = 0;
               _gravMass0Num = _gravMass0Num - 1;
               delStaySky();
            }
            if(userVo)
            {
               _loc8_ = userVo.keyBoard.getKeyCodeByAction(22);
               if(_loc8_ > 0)
               {
                  _loc5_ = keyboard.getKeyName(_loc8_);
               }
               _loc8_ = userVo.keyBoard.getKeyCodeByAction(21);
               if(_loc8_ > 0)
               {
                  _loc3_ = keyboard.getKeyName(_loc8_);
               }
               _loc2_ = int(this.skill2Cfg.moveSpeed || 300);
               _loc2_ *= GameFrame.getRealBodyVelocityRatio();
               _loc4_ = 0;
               if(keyboard.pressed(_loc5_))
               {
                  _loc4_ = -_loc2_;
               }
               else if(keyboard.pressed(_loc3_))
               {
                  _loc4_ = _loc2_;
               }
               if(_loc4_ != 0)
               {
               }
               _body.velocity.setxy(_body.velocity.x,_loc4_);
            }
         }
         if(_currStaySkyTime == 0)
         {
            if(this._body.gravMass != _gravity && _gravMass0Num == 0)
            {
               setStayInSKy(false);
               if(currentActionState == 2 || currentActionState == 3)
               {
                  updateAnimation();
               }
            }
         }
         if(_cdSkill4 > 0)
         {
            _cdSkill4 -= param1;
         }
         if(_skill4Open && (currentActionState == 1 || currentActionState == 6 || currentActionState == 2 || currentActionState == 7 || currentActionState == 8 || currentActionState == 3 || currentActionState == 5))
         {
            _loc6_ = int(skill4Cfg.fireCd);
            currSkill4Time += param1;
            if(currSkill4Time >= _loc6_)
            {
               currSkill4Time -= _loc6_;
               toSkill41();
            }
         }
         if(currentActionState != 751 && _hasEffect51Effect)
         {
            if(!this.userVo.isWuShuan)
            {
               this.display.filters = [];
            }
         }
         if(_nextNeedOnGround && _onGround)
         {
            _nextNeedOnGround = false;
         }
      }
      
      private function delSkill2Buff() : void
      {
         var _loc7_:int = 0;
         var _loc6_:Number = NaN;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:BuffVO = null;
         var _loc5_:Array = skill2Cfg.delBuff || [];
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_ = Number(_loc5_[_loc7_][0]);
            _loc4_ = int(_loc5_[_loc7_][1]);
            _loc3_ = this.getSkillConfigVo(72).getRealLevel;
            _loc1_ = _loc6_ * _loc4_ + _loc3_;
            if(_loc4_ == 1)
            {
               _loc1_ = _loc6_ * _loc4_;
            }
            _loc2_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,_loc1_);
            if(_loc2_)
            {
               BuffModelManager.getIns().del(_loc2_);
            }
            _loc7_++;
         }
      }
      
      private function toSkill41() : void
      {
         var _loc3_:SkillConfigVO = this._skillConfigVo4.subs[_skill4subIndex];
         var _loc2_:int = _loc3_.level;
         var _loc1_:int = int(_loc3_.consumeMP[_loc2_ - 1]);
         if(this.userVo.mp < _loc1_)
         {
            toIdle();
            return;
         }
         this.userVo.updateMp(-_loc1_,false);
         releaseSkc(_loc3_,true);
         _skill4subIndex = _skill4subIndex + 1;
         if(_skill4subIndex >= 2)
         {
            _skill4subIndex = 0;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         _keyPressFrame = 0;
      }
      
      override protected function toSkill(param1:int) : void
      {
         if(param1 == 75)
         {
            if(skill5Index > 0)
            {
               param1 = 751;
            }
         }
         super.toSkill(param1);
         if(currentActionState == 75 || currentActionState == 751)
         {
            toSkill51_1(this.skill5Index,0);
         }
         if(currentActionState == 751)
         {
            if(!this.display.filters || this.display.filters.length == 0)
            {
               if(this.effect51Effect[skill5Index])
               {
                  this.display.filters = [this.effect51Effect[skill5Index]];
               }
               _hasEffect51Effect = true;
            }
         }
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(skillConfigVo)
         {
            skillConfigVo.createOtherBuffByAttackUservo = true;
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         _skill4Open = !_skill4Open;
         currSkill4Time = 0;
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = skillConfigVo;
         }
         _cdSkill4 = 500;
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function createOtherBuffByAttackUservo(param1:Object, param2:SkillConfigVO) : Boolean
      {
         var _loc9_:Array = null;
         var _loc13_:int = 0;
         var _loc11_:Array = null;
         var _loc8_:int = 0;
         var _loc14_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc10_:int = 0;
         var _loc7_:BuffConfigVO = null;
         if(param2 && param2.id == this.getSkillConfigVo(73).id)
         {
            _loc9_ = param2.buffId;
            _loc13_ = 0;
            _loc11_ = BuffModelManager.getIns().getManAllBuffsByEid(param1.entitieId) || [];
            _loc8_ = 0;
            while(_loc8_ < _loc11_.length)
            {
               if(_loc11_[_loc8_].config.id == 9903501)
               {
                  _loc13_++;
               }
               _loc8_++;
            }
            _loc14_ = 0;
            if(param1.type == "role" || param1.type == ManType.HORSE)
            {
               _loc14_ = 2;
            }
            else if(param1.type == "monster" && param1.boss == 1)
            {
               _loc14_ = 1;
            }
            _loc6_ = _loc13_ + 1;
            if(_loc6_ >= 4)
            {
               _loc4_ = 1 / ((_loc6_ - 2) * (_loc6_ - 2));
            }
            else
            {
               _loc4_ = Number([1,0.95,0.9][_loc6_ - 1]);
            }
            _loc5_ = Number(skill3Cfg.c[param2.getRealLevel - 1]);
            _loc3_ = Number(skill3Cfg.d[_loc14_]);
            _loc12_ = _loc4_ * (this.userVo.allhpMax * _loc5_) / (param1.allatk * _loc3_) * 1000;
            if(_loc12_ < skill3Cfg.minMaxTime[0])
            {
               _loc12_ = Number(skill3Cfg.minMaxTime[0]);
            }
            else if(_loc12_ > skill3Cfg.minMaxTime[1])
            {
               _loc12_ = Number(skill3Cfg.minMaxTime[1]);
            }
            SimpleTextLog.getIns().log2("a=" + _loc6_,"b=" + _loc4_,"c=" + _loc5_,"d=" + _loc3_,"_attackSkillConfigvo.getRealLevel=" + param2.getRealLevel,"userVo.allatk=" + param1.allatk,"time=" + _loc12_,"this.userVo.allhpMax=" + this.userVo.allhpMax);
            _loc10_ = 0;
            while(_loc10_ < _loc9_.length)
            {
               _loc7_ = new BuffConfigVO();
               _loc7_.buildFromObject(BuffModelManager.getIns().getBuffById(_loc9_[_loc10_]));
               _loc7_.time = _loc12_;
               BuffModelManager.getIns().createBuff([_loc9_[_loc10_]],null,1,param1 as UserVO,null,null,-1,_loc7_);
               _loc10_++;
            }
            BuffModelManager.getIns().createBuff([9903501],null,1,param1 as UserVO);
            return true;
         }
         return super.createOtherBuffByAttackUservo(param1,param2);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:Boolean = false;
         if(param1 == "attack1_2")
         {
            param10 = NZ2Attack1;
         }
         else if(param1 == "attack1_3")
         {
            param10 = NZ2JumpAttack;
         }
         else if(param1 == "effect5_1" || param1 == "effect5_2" || param1 == "effect5_3" || param1 == "effect5_4")
         {
            param10 = NZ2Skill5;
            if(SkillParam(param13) && SkillParam(param13).cfg.hasOwnProperty("index"))
            {
               _loc14_ = true;
            }
         }
         var _loc15_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "attack1_0")
         {
            this.attack1_0 = _loc15_;
         }
         else if(param1 == "effect2_0")
         {
            this.effect2_0 = _loc15_;
         }
         else if(param1 == "effect5_1" || param1 == "effect5_2" || param1 == "effect5_3" || param1 == "effect5_4")
         {
            NZ2Skill5(_loc15_).setMan(this);
            if(_loc14_)
            {
               NZ2Skill5(_loc15_).createRigid(SkillParam(param13).cfg.index,skill5Cfg.hand.x,skill5Cfg.hand.y,skill5Cfg.hand.w,skill5Cfg.hand.h);
            }
         }
         else if(param1 == "attack1_3")
         {
            NZ2JumpAttack(_loc15_).setMan(this);
         }
         return _loc15_;
      }
      
      private function c1(param1:BodyUserData) : void
      {
      }
      
      private function c2(param1:BodyUserData) : void
      {
      }
      
      public function OnCatchSkill5(param1:int, param2:Boolean) : void
      {
         if(param2)
         {
            this.skill5Index = param1 + 1;
            if(this.skill5Index > 3)
            {
               this.skill5Index = 3;
            }
         }
         else
         {
            this.skill5Index = 0;
         }
      }
      
      public function OnSensorExit(param1:Object) : void
      {
      }
      
      private function toSkill51_1(param1:int, param2:int) : void
      {
         var _loc5_:SkillConfigVO = null;
         var _loc6_:Object = null;
         var _loc4_:Object = null;
         if(param1 == 0)
         {
            _loc5_ = skillConfigVo.clone();
            _loc5_.shootFrame = skill5Cfg.shootFrame;
         }
         else
         {
            _loc5_ = skillConfigVo.subs[param1 - 1].clone();
            if(_loc5_.param)
            {
               _loc6_ = JSON.parse(_loc5_.param);
            }
         }
         var _loc3_:Number = 0;
         if(this.direction == -1)
         {
            _loc3_ = -180;
         }
         var _loc7_:Array = getparam({
            "x":_loc5_.x * this.direction,
            "y":_loc5_.y,
            "shootTime":_loc5_.shootTime / 2,
            "shootSpeedX":_loc5_.shootSpeedX,
            "shootFrame":_loc5_.shootFrame + param2,
            "assetLink":_loc5_.assetLink,
            "fixedAssetDir":1,
            "assetNoVertical":1,
            "layerIndex":this.layerIndex + 10 - 1 - param1,
            "alone":11,
            "index":this.skill5Index
         },_loc3_,0);
         if(_loc6_ && _loc6_.length > 0)
         {
            while(_loc6_.length > 0)
            {
               _loc4_ = _loc6_.pop();
               _loc4_.layerIndex = _loc4_.layerIndex + (this.layerIndex + 1);
               _loc7_.unshift(_loc4_);
            }
         }
         _loc5_.param = JSON.stringify(_loc7_);
         _loc5_.x = _loc5_.y = 0;
         _loc5_.shootFrame = -1;
         releaseSkc(_loc5_,true);
      }
      
      private function toAtt1(param1:int) : void
      {
         var _loc7_:SkillConfigVO = null;
         var _loc8_:Vector2D = null;
         var _loc6_:Vector2D = null;
         var _loc2_:Number = param1 / attack1Cfg.press.perFrame;
         _keyPressFrame = 30;
         if(attack1_0)
         {
            attack1_0.destory();
            attack1_0 = null;
         }
         if(skillConfigVo.subs && skillConfigVo.subs.length > 0)
         {
            _loc7_ = skillConfigVo.subs[0].clone();
         }
         else
         {
            _loc7_ = skillConfigVo.clone();
         }
         var _loc5_:Array = BattleModelManager.getIns().getManByDirDistY(this,[]);
         var _loc3_:Number = 0;
         if(_loc5_.length > 0)
         {
            _loc8_ = _loc5_[0].position.clone();
            if(RoleConfigVO(_loc5_[0].manConfigVo).locateCenter)
            {
               _loc8_.x += _loc5_[0].direction * RoleConfigVO(_loc5_[0].manConfigVo).locateCenter.x;
               _loc8_.y += RoleConfigVO(_loc5_[0].manConfigVo).locateCenter.y;
            }
            _loc6_ = _loc8_.subtract(this.position);
            _loc3_ = _loc6_.angle2;
         }
         else if(this.direction == -1)
         {
            _loc3_ = -180;
         }
         var _loc4_:Object = getparam({
            "x":_loc7_.x * this.direction,
            "y":_loc7_.y,
            "shootTime":_loc7_.shootTime / 2,
            "shootSpeedX":_loc7_.shootSpeedX * (1 + attack1Cfg.press.speed * _loc2_),
            "shootFrame":_loc7_.shootFrame,
            "assetLink":_loc7_.assetLink,
            "scale":1 + _loc2_ * attack1Cfg.press.zoom
         },_loc3_);
         _loc4_.push({
            "x":0,
            "alone":1,
            "y":0,
            "arrow":0,
            "type":"bulletFollwSelf",
            "followAcState":1,
            "shootFrame":0,
            "shootSpeedX":0,
            "assetLink":["attack1_1"],
            "shootSpeedY":0,
            "layerIndex":this.layerIndex + 1,
            "shootTime":233
         });
         _loc7_.param = JSON.stringify(_loc4_);
         _loc7_.isAttack = true;
         SimpleTextLog.getIns().log2("skc.skillDefault1=" + _loc7_.skillDefault,"frame=" + param1,"this.attack1Cfg.skillDefaultConst=" + this.attack1Cfg.skillDefaultConst);
         _loc7_.skillDefault += param1 / this.attack1Cfg.skillDefaultConst;
         SimpleTextLog.getIns().log2("skc.skillDefault2=" + _loc7_.skillDefault);
         this.nowAnimation.gotoFrame(30);
         if(_attack1SoundChannel)
         {
            _attack1SoundChannel.stop();
            _attack1SoundChannel = null;
         }
         releaseSkc(_loc7_,true);
      }
      
      override public function playSound(param1:String) : void
      {
         super.playSound(param1);
         if(param1 == "attack1" && _curSoundChannel)
         {
            _attack1SoundChannel = _curSoundChannel;
         }
      }
      
      override public function attacked3(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null, param4:PlayerEntity = null) : void
      {
         var _loc9_:Array = null;
         var _loc11_:int = 0;
         var _loc10_:Number = NaN;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         super.attacked3(param1,param2,param3,param4);
         var _loc6_:Boolean = param3.assetLink && param3.assetLink[0] == "effect4_3";
         _loc6_ = _loc6_ || param3.assetLink && param3.assetLink[0] == "effect4_3_2";
         if(_loc6_ && _attacked_effect4_3.hasOwnProperty(param4.Id) == false)
         {
            _loc9_ = skill4Cfg.yang_buffIds;
            if(skill4Awake2)
            {
               _loc9_ = skill4Cfg.awake2.yang_buffIds;
            }
            _loc9_ ||= [];
            _loc11_ = 0;
            while(_loc11_ < _loc9_.length)
            {
               _loc10_ = Number(_loc9_[_loc11_][0]);
               _loc8_ = int(_loc9_[_loc11_][1]);
               _loc7_ = this.getSkillConfigVo(74).getRealLevel;
               _loc5_ = _loc10_ * _loc8_ + _loc7_;
               if(_loc8_ == 1)
               {
                  _loc5_ = _loc10_ * _loc8_;
               }
               BuffModelManager.getIns().createBuff([_loc5_],null,1,this.userVo);
               _loc11_++;
            }
            _attacked_effect4_3[param4.Id] = 1;
         }
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc6_:BuffVO = null;
         var _loc4_:* = 0;
         var _loc5_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:SkillConfigVO = null;
         var _loc7_:int = 0;
         var _loc9_:Vector2D = null;
         super.attacked2(param1,param2,param3);
         if(!param1 || !param1.manConfigVo)
         {
            return;
         }
         if(!param3)
         {
            return;
         }
         if(skill4Cfg.ying_skillIds.indexOf(param3.id) != -1)
         {
            _loc6_ = BuffModelManager.getIns().getManBuffById(param1.userVo.entitieId,this.skill4Cfg.ying_buffId);
            if(!_loc6_)
            {
               return;
            }
            _loc4_ = int(skill4Cfg.delBuffNum || 4);
            _loc5_ = 1;
            if(_loc6_.children.length > 0)
            {
               _loc5_ += _loc6_.children.length;
            }
            if(_loc5_ > _loc4_)
            {
               _loc5_ = _loc4_;
               _loc10_ = int(_loc6_.children.length);
               while(_loc5_ > 0)
               {
                  _loc6_.children[_loc10_ - 1].time = _loc6_.children[_loc10_ - 1].totalTime;
                  _loc10_--;
                  _loc5_--;
               }
            }
            else if(_loc5_ <= _loc4_)
            {
               BuffModelManager.getIns().del(_loc6_);
               _loc4_ = _loc5_;
            }
            SimpleTextLog.getIns().log2("delBuffNum=" + _loc4_);
            if(!ying_releaseSkc)
            {
               ying_releaseSkc = SkillModelManager.getIns().getSkillConfigVOByID(skill4Cfg.ying_releaseSkillId).clone();
            }
            _loc8_ = ying_releaseSkc;
            if(skill4Awake1)
            {
               if(!ying_releaseSkc1)
               {
                  ying_releaseSkc1 = SkillModelManager.getIns().getSkillConfigVOByID(skill4Cfg.awake1.ying_releaseSkillId).clone();
               }
               _loc8_ = ying_releaseSkc1;
            }
            _loc8_ = _loc8_.clone();
            _loc8_.skillDefault = _loc8_.skillDefault * _loc4_;
            _loc8_.level = getSkillConfigVo(74).level;
            _loc8_.level2 = getSkillConfigVo(74).level2;
            _loc8_.buff_add_level = getSkillConfigVo(74).buff_add_level;
            _loc7_ = int(_loc8_.skillCountAdd.length);
            _loc7_ = Math.min(_loc8_.getRealLevel,_loc7_);
            _loc8_.skillCountAdd[_loc7_ - 1] *= _loc4_;
            _loc8_.updateBuff();
            _loc9_ = Vector2D.weak(param1.position.x,param1.position.y);
            if(RoleConfigVO(param1.manConfigVo).locateCenter)
            {
               _loc9_.x += param1.direction * RoleConfigVO(param1.manConfigVo).locateCenter.x;
               _loc9_.y += RoleConfigVO(param1.manConfigVo).locateCenter.y;
            }
            releaseSkc(_loc8_,true,_loc9_);
         }
      }
      
      private function getparam(param1:Object, param2:Number, param3:int = 1) : Array
      {
         var _loc4_:Object = {
            "x":param1.x || 0,
            "y":param1.y || 0,
            "shootFrame":param1.shootFrame || 1,
            "shootTime":param1.shootTime || 1111,
            "collideWallBomb":0,
            "type":"bulletAngle",
            "shootSpeedX":param1.shootSpeedX || 1111,
            "assetLink":param1.assetLink || ["attack1_2"],
            "arrow":param3,
            "alone":param1.alone || 1,
            "dir":1,
            "angle":param2,
            "layerIndex":param1.layerIndex || -1,
            "fixedAssetDir":param1.fixedAssetDir || 0,
            "assetNoVertical":param1.assetNoVertical || 0
         };
         for(var _loc5_:String in param1)
         {
            if(_loc4_.hasOwnProperty(_loc5_) == false)
            {
               _loc4_[_loc5_] = param1[_loc5_];
            }
         }
         return [_loc4_];
      }
      
      override protected function getTextureActionName(param1:int) : String
      {
         var _loc2_:String = super.getTextureActionName(param1);
         if(_currStaySkyTime > 0)
         {
            switch(param1 - 2)
            {
               case 0:
                  _loc2_ = "effect21";
                  break;
               case 1:
                  _loc2_ = "effect21";
            }
         }
         return _loc2_;
      }
   }
}

