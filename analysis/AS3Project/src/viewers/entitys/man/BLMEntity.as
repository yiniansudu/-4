package viewers.entitys.man
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   
   public class BLMEntity extends RoleEntity
   {
      
      private var effect51:SkillEntity;
      
      private var effect52:SkillEntity;
      
      private var effect5_1:SkillEntity;
      
      private var effect5_2:SkillEntity;
      
      private var _isReleaseBuff:Boolean;
      
      private var _effect2_2:SkillEntity;
      
      private var _otherBuffID:int;
      
      private var _eff5JumpStop:Boolean;
      
      private var _eff53:SkillEntity;
      
      private var _effect51_1:Boolean;
      
      private var _effect51Pos:Vector2D;
      
      private var _effect51Dir:int;
      
      private var _skill5Awake1:Boolean;
      
      private var _skill2Num:int = 0;
      
      private var _isEff53:int = 0;
      
      private var isSkill3:Boolean;
      
      private var _skill5Frame:int;
      
      private var damageRatio:Object;
      
      public function BLMEntity()
      {
         super();
         _maxAttak = 44;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.damageRatio = this.userVo.configVo.param2.damageRatio;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         this._invert = this.userVo.isBLYing;
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:int = userVo.keyBoard.getActionByKey(param1);
         if(!(_loc2_ == 71 && getAttacking() == false))
         {
            if(_loc2_ != 72)
            {
               if(_loc2_ == 75)
               {
                  if(_effect51_1)
                  {
                     return;
                  }
               }
            }
         }
         super.onKeyDown(param1);
      }
      
      override protected function checkMyBuff() : void
      {
         if(skillConfigVo.id == 1109040)
         {
            setMyBuff(180001);
         }
         else if(skillConfigVo.id == 1109140)
         {
            setMyBuff(180003,true);
         }
         else if(skillConfigVo.id == 1109240)
         {
            setMyBuff(180005,true);
         }
         super.checkMyBuff();
      }
      
      private function setMyBuff(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         if(_isReleaseBuff == false)
         {
            return;
         }
         if(_invert)
         {
            skillConfigVo.myBuff = [param1 + 1];
         }
         else
         {
            skillConfigVo.myBuff = [param1];
         }
         if(_invert)
         {
            skillConfigVo.myBuff = [param1];
            skillConfigVo.MyBuff_Old = [param1];
            skillConfigVo.myBuffLevInterval[0] = 1;
            skillConfigVo.updateBuff(this.userVo.buff_add_skill_level);
            _otherBuffID = skillConfigVo.myBuff[0];
         }
         else
         {
            skillConfigVo.myBuff = [param1 + 1];
            skillConfigVo.MyBuff_Old = [param1 + 1];
            skillConfigVo.myBuffLevInterval[0] = 1000;
            skillConfigVo.updateBuff(this.userVo.buff_add_skill_level);
            _otherBuffID = skillConfigVo.myBuff[0];
         }
         if(_invert)
         {
            skillConfigVo.myBuff = [param1 + 1];
            skillConfigVo.MyBuff_Old = [param1 + 1];
            skillConfigVo.myBuffLevInterval[0] = 1000;
            skillConfigVo.updateBuff(this.userVo.buff_add_skill_level);
            _otherBuffID = skillConfigVo.myBuff[0];
            if(param2)
            {
               skillConfigVo.myBuff = [param1 + 1];
               skillConfigVo.MyBuff_Old = [param1 + 1];
               skillConfigVo.myBuffLevInterval[0] = 1;
               skillConfigVo.updateBuff(this.userVo.buff_add_skill_level);
               _otherBuffID = skillConfigVo.myBuff[0];
            }
         }
         else
         {
            skillConfigVo.myBuff = [param1];
            skillConfigVo.MyBuff_Old = [param1];
            skillConfigVo.myBuffLevInterval[0] = 1;
            skillConfigVo.updateBuff(this.userVo.buff_add_skill_level);
         }
         _loc3_ = 0;
         while(_loc3_ < this.userVo.buff_gaiLiArr.length)
         {
            BuffModelManager.getIns().del(this.userVo.buff_gaiLiArr[_loc3_]);
            _loc3_++;
         }
         this.userVo.buff_gaiLiArr.length = 0;
      }
      
      override protected function toJumpDown() : void
      {
         if(currentActionState == 753)
         {
            if(this._body && this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
            }
            _isAttack = false;
         }
         super.toJumpDown();
      }
      
      override protected function toSkill(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(param1 == 74)
         {
            _isReleaseBuff = true;
            if(userVo)
            {
               _loc5_ = userVo.keyBoard.getKeyCodeByAction(22);
            }
            if(_loc5_ > 0)
            {
               _loc3_ = keyboard.getKeyName(_loc5_);
            }
            if(keyboard.pressed(_loc3_))
            {
               _invert = !_invert;
               this.userVo.isBLYing = _invert;
               _loc4_ = 0;
               while(_loc4_ < this.userVo.buff_gaiLiArr.length)
               {
                  _loc2_ = this.userVo.buff_gaiLiArr[_loc4_].config.id;
                  if(_otherBuffID > 0)
                  {
                     BuffModelManager.getIns().changeBuff(this.userVo.buff_gaiLiArr[_loc4_],_otherBuffID);
                     _otherBuffID = _loc2_;
                  }
                  _loc4_++;
               }
            }
         }
         else if(param1 == 75 && effect52)
         {
            return;
         }
         super.toSkill(param1);
      }
      
      override protected function hurt() : void
      {
         if(_actionState == 72)
         {
            if(_effect2_2)
            {
               _effect2_2.destory();
               _effect2_2 = null;
            }
         }
         super.hurt();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(_skill5Frame > 0)
         {
            _skill5Frame = _skill5Frame - 1;
         }
         if(_skill5Frame <= 0 && _skill5Awake1 && currentActionState == 75 && getAttacking())
         {
            addeffect51_1();
         }
         if(effect51 && effect51.deleted)
         {
            effect51 = null;
            _loc3_ = effect5_1.skillConfigVo.suckBloodFactor;
            _loc2_ = effect5_1.skillConfigVo.backLashFactor;
            effect5_1.destory();
            addEffect52(_loc3_,_loc2_);
         }
         else if(effect52 && effect52.deleted)
         {
            effect52 = null;
            effect5_2.destory();
            if(!_effect51_1)
            {
               toIdle();
            }
            _effect51_1 = false;
         }
         if(this.onGround)
         {
            this._skill2Num = 0;
         }
         if(!effect52 && !effect51)
         {
            if(isSkill3)
            {
               if(isSkill3 && currentActionState != 73)
               {
                  if(this._body && this._body.gravMass != _gravity && _gravity != 0)
                  {
                     this._body.gravMass = _gravity;
                  }
                  isSkill3 = false;
               }
            }
            else if(this._body && this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
            }
         }
         if(effect51 && effect51.deleted == false && _effect51_1 == false)
         {
            effect51.body.position = new Vec2(this.body.position.x,this.body.position.y + 40);
            if(effect5_1 && effect5_1.deleted == false)
            {
               effect5_1.body.position = new Vec2(this.body.position.x,this.body.position.y + 40);
            }
         }
         else if(effect52 && effect52.deleted == false && _effect51_1 == false)
         {
            effect52.body.position = new Vec2(this.body.position.x,this.body.position.y + 40);
            if(effect5_2 && effect5_2.deleted == false)
            {
               effect5_2.body.position = new Vec2(this.body.position.x,this.body.position.y + 40);
            }
            addEffect53(effect5_2);
         }
         if(_effect2_2 && _effect2_2.deleted == false)
         {
            _effect2_2.body.position = this.body.position;
         }
         if(effect51 && effect51.deleted == false && _effect51_1 == false)
         {
            if(!this._armature)
            {
               getWingTexture(751,effect51.nowAnimation);
               if(_wingEntity)
               {
                  _wingEntity.advanceTime(this.direction,effect51.nowAnimation);
               }
            }
         }
         else if(effect52 && effect52.deleted == false && _effect51_1 == false)
         {
            if(!this._armature)
            {
               getWingTexture(752,effect52.nowAnimation);
               if(_wingEntity)
               {
                  _wingEntity.advanceTime(this.direction,effect52.nowAnimation);
               }
            }
         }
         if(this._isEff53 > 0)
         {
            this._isEff53--;
            if(this._isEff53 < 3)
            {
               maxVelocity.setxy(250,100);
               updateBodyVelocity(new Vec2(this.direction * -250,-40));
            }
            if(this._isEff53 <= 0 && this.currentActionState != 753)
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
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 72)
         {
            setDirection(direction * -1);
         }
         else if(_actionState == 73)
         {
            if(this._body && this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
            }
         }
         else if(currentActionState == 753)
         {
            if(this._body && this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
            {
               this._body.gravMass = _gravity;
               maxVelocity.y = 0;
            }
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
      
      override protected function skill2() : void
      {
         super.skill2();
         var _loc1_:SkillConfigVO = skillConfigVo.subs[0];
         var _loc2_:Vector2D = this.position.clone();
         _effect2_2 = addSKillEntity("effect2_2",_loc1_,_loc2_,false,this.userVo.campId);
         GameFrame.juggler.delayCall(eff2_2AddBuf,528);
         if(_invert)
         {
            _effect2_2.setInvert();
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         this.isSkill3 = true;
         _body.gravMass = 0;
         _body.velocity.setxy(0,0);
         _isEff53 = 0;
         maxVelocity.y = 0;
      }
      
      private function eff2_2AddBuf() : void
      {
         if(_effect2_2)
         {
            _effect2_2.createMyBuff();
         }
      }
      
      override protected function skill5() : void
      {
         _effect51_1 = false;
         super.skill5();
         _skillConfigVo5 = skillConfigVo;
         var _loc1_:SkillConfigVO = this._skillConfigVo5;
         var _loc2_:Vector2D = this.position.clone();
         _effect51Pos = _loc2_.clone();
         _effect51Dir = this.direction;
         effect51 = addSKillEntity("effect51",_loc1_,_loc2_,true,0,1,2,2,this.layerIndex + 1);
         effect5_1 = addSKillEntity("effect5_1",_loc1_.clone(),_loc2_,true,this.userVo.campId,1,2,2,this.layerIndex + 2);
         _eff53 = null;
         if(_invert)
         {
            effect5_1.setInvert();
         }
         checkSill5();
         if(_eff5JumpStop)
         {
            _body.gravMass = 0;
            _body.velocity.setxy(0,0);
         }
         _skill5Frame = 5;
      }
      
      private function addeffect51_1() : void
      {
         var _loc2_:String = null;
         var _loc1_:Vector.<Texture> = undefined;
         _effect51_1 = true;
         _actionState = 753;
         updateAnimation();
         _nowAnimation.loop = false;
         _isAttack = true;
         this._isEff53 = 1;
         if(this._body && this._body.gravMass != _gravity && _gravity != 0 && !this.canNotMJSBuff)
         {
         }
         if(effect51 && effect51.deleted == false)
         {
            _loc2_ = "effect51_1";
            _loc1_ = _assetDict["ac"][_loc2_];
            effect51.replaceTextures(_loc2_,_loc1_);
            if(_invert)
            {
               effect51.setInvert3(_loc1_);
            }
         }
         if(effect52 && effect52.deleted == false)
         {
            _loc2_ = "effect52_1";
            _loc1_ = _assetDict["ac"][_loc2_];
            effect52.replaceTextures(_loc2_,_loc1_);
            if(_invert)
            {
               effect52.setInvert3(_loc1_);
            }
         }
         if(effect5_1)
         {
            effect5_1.skillConfigVo.suckBloodFactor = 0;
            effect5_1.skillConfigVo.backLashFactor = 0;
         }
      }
      
      private function addEffect52(param1:Number, param2:Number) : void
      {
         var _loc5_:Vector2D = null;
         if(deleted || isDie)
         {
            return;
         }
         if(!_effect51_1)
         {
            if(!this.skillConfigVo)
            {
               toIdle();
               return;
            }
         }
         var _loc4_:SkillConfigVO = this._skillConfigVo5.subs[0].clone();
         _loc4_.suckBloodFactor = param1;
         _loc4_.backLashFactor = param2;
         var _loc3_:String = "effect52";
         if(_effect51_1)
         {
            _loc3_ = "effect52_1";
         }
         if(_effect51_1)
         {
            _loc5_ = _effect51Pos.clone();
         }
         else
         {
            _loc5_ = this.position.clone();
         }
         effect52 = addSKillEntity(_loc3_,_loc4_,_loc5_,false,0,1,2,2,this.layerIndex + 2,null,_effect51Dir);
         effect5_2 = addSKillEntity("effect5_2",_loc4_,_loc5_,false,this.userVo.campId,1,2,2,this.layerIndex + 1,null,_effect51Dir);
         if(_invert)
         {
            if(_effect51_1)
            {
               effect52.setInvert();
            }
            effect5_2.setInvert();
         }
      }
      
      private function addEffect53(param1:SkillEntity) : void
      {
         var _loc3_:Vector2D = null;
         if(_eff53)
         {
            return;
         }
         var _loc2_:SkillConfigVO = param1.skillConfigVo;
         if(_loc2_.subs.length > 0)
         {
            _loc3_ = this.position.clone();
            _loc2_ = _loc2_.subs[0];
            if(_loc2_.shootFrame > 0 && param1.nowAnimation && param1.nowAnimation.currentFrame >= _loc2_.shootFrame)
            {
               _eff53 = addSKillEntity(_loc2_.assetLink[0],_loc2_,_loc3_,true,this.userVo.campId,1,2,2,-1,null,0,this._invert);
            }
         }
      }
      
      override public function addSKillEntityByTriggerAfter(param1:SkillEntity) : void
      {
         super.addSKillEntityByTriggerAfter(param1);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
      }
      
      override public function calDamageBySkillIdRatio(param1:int, param2:int, param3:UserVO) : int
      {
         if(this.damageRatio)
         {
            for(var _loc4_:String in this.damageRatio)
            {
               if(parseInt(_loc4_) == param2)
               {
                  param1 *= Math.max(1 + (this.userVo.alllucky - param3.allguardian) / 100 * this.damageRatio[_loc4_],1);
                  SimpleTextLog.getIns().log2("白龙阴变伤害=" + param1);
                  return param1;
               }
            }
         }
         return param1;
      }
      
      private function checkSill5() : void
      {
         var _loc1_:SkillConfigVO = null;
         _eff5JumpStop = true;
         _skill5Awake1 = false;
         if(_manConfigVo.skills[ActionState.getName(75)])
         {
            _loc1_ = getSkillConfigVo(75);
            if(_loc1_.isAwake)
            {
               if(_loc1_.id == 1109150)
               {
                  _eff5JumpStop = true;
                  _skill5Awake1 = true;
               }
            }
         }
      }
   }
}

