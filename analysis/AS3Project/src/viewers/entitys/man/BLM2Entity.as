package viewers.entitys.man
{
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.skills.bl2.BLM2Skill5;
   
   public class BLM2Entity extends RoleEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _newWeapon:Boolean;
      
      private var _newWeaponTime:Number;
      
      private var _mc_effect5_2Class:Class;
      
      private var _skill5:BLM2Skill5;
      
      private var _eff2:Boolean;
      
      private var _effect2_1:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _effect2_4:SkillEntity;
      
      private var _skill3Time:int = 0;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      private var _effect1SkyNum:int = 0;
      
      private var _effect3SkyNum:int = 0;
      
      private var _effect3_1:SkillEntity;
      
      private var _skill2Awake1:Boolean = false;
      
      private var _skill2Awake2:Boolean = false;
      
      private var _skill4Awake1:Boolean = false;
      
      private var _skill4Awake2:Boolean = false;
      
      private var _skill5Awake1:Boolean = false;
      
      private var _skill5Awake2:Boolean = false;
      
      private var lastc:int;
      
      public function BLM2Entity()
      {
         super();
         _maxAttak = 44;
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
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
      
      override protected function skill3() : void
      {
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         _skillConfigVo3.hurtHp = 0;
         _skill3Time = 0;
         super.skill3();
         clearEffect3_1();
         _effect3_1 = addSKillEntity("effect3_1",_skillConfigVo3,this.position.clone(),true,0,1,2,2,999);
         BattleMap.Ins.swapManLayerChild();
         _effect3SkyNum = _effect3SkyNum + 1;
         _body.gravMass = 0;
         _body.velocity.setxy(0,0);
      }
      
      private function toEffect31() : void
      {
         if(_actionState == 731)
         {
            return;
         }
         _skill3Time = 0;
         _actionState = 731;
         updateAnimation();
         _nowAnimation.loop = false;
         _isAttack = true;
         var _loc1_:BuffVO = BuffModelManager.getIns().getManBuffByType(this.userVo.entitieId,19,"dmgRate",6);
         if(_loc1_)
         {
            BuffModelManager.getIns().del(_loc1_);
         }
         BuffModelManager.getIns().createBuff([6068901],null,1,this.userVo);
         clearEffect3_1();
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         if(currentActionState == 73)
         {
            _skillConfigVo3.hurtHp += param1;
         }
      }
      
      override public function getIsAttacking() : Boolean
      {
         if(_actionState == 731)
         {
            return true;
         }
         return super.getIsAttacking();
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         var _loc2_:int = userVo.keyBoard.getActionByKey(param1);
         if(_loc2_ == 71)
         {
            if(_effect1SkyNum > 2)
            {
               return;
            }
         }
         else if(_loc2_ == 73 && getAttacking() == false)
         {
            if(_onGround == false)
            {
            }
            if(_effect3SkyNum >= 1)
            {
               return;
            }
         }
         super.onKeyDown(param1);
      }
      
      override protected function toSkill(param1:int) : void
      {
         if(_effect2_4)
         {
            _effect2_4.destory();
            _effect2_4 = null;
         }
         if(param1 == 75)
         {
            if(_skill5)
            {
               if(!_skill5.Empty)
               {
                  if(_skill5.canShoot() == false)
                  {
                     return;
                  }
               }
            }
         }
         super.toSkill(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            if(_effect2_1)
            {
               _effect2_1.destory();
               _effect2_1 = null;
            }
            if(_effect2_2)
            {
               _effect2_2.destory();
               _effect2_2 = null;
            }
            if(_effect2_4)
            {
               _effect2_4.destory();
               _effect2_4 = null;
            }
            return;
         }
         super.advanceTime(param1);
         if(_newWeapon)
         {
            _newWeaponTime -= param1;
            if(_newWeaponTime <= 0)
            {
               undoOldWeapon();
            }
         }
         if(_effect3_1)
         {
            try
            {
               _effect3_1.bodyPosition.setxy(this.bodyPosition.x,this.bodyPosition.y + 50);
            }
            catch(error:Error)
            {
            }
            BattleMap.Ins.swapManLayerChild();
         }
         if(currentActionState != 72)
         {
            if(!(currentActionState == 73 || currentActionState == 731))
            {
               try
               {
                  if(this._body && this._body.gravMass != _gravity && _gravity != 0)
                  {
                     this._body.gravMass = _gravity;
                  }
               }
               catch(error:Error)
               {
               }
            }
         }
         else if(currentActionState == 72)
         {
            this._buff_ba_ti2 = true;
            try
            {
               if(_effect2_1 && _effect2_1.deleted == false)
               {
                  _effect2_1.bodyPosition.setxy(this.bodyPosition.x,this.position.y);
               }
               if(_effect2_2 && _effect2_2.deleted == false)
               {
                  _effect2_2.bodyPosition.setxy(this.bodyPosition.x,this.position.y);
               }
               if(_effect2_4 && _effect2_4.deleted == false)
               {
                  _effect2_4.bodyPosition.setxy(this.bodyPosition.x,this.position.y);
               }
            }
            catch(error:Error)
            {
            }
         }
         if(currentActionState == 73)
         {
            this._buff_ba_ti2 = true;
         }
         else
         {
            clearEffect3_1();
         }
         if(currentActionState != 71)
         {
            if(_onGround)
            {
               _effect1SkyNum = 0;
            }
         }
         if(currentActionState != 73)
         {
            if(_onGround)
            {
               _effect3SkyNum = 0;
            }
         }
         if(currentActionState == 751)
         {
            this.lastc = currentActionState;
         }
         else
         {
            if(this.lastc == 751)
            {
               _isAttack = false;
               this.updateCanManipulate();
            }
            this.lastc = -1;
         }
      }
      
      private function clearEffect3_1() : void
      {
         if(_effect3_1)
         {
            _effect3_1.destory();
            _effect3_1 = null;
            this._buff_ba_ti2 = false;
         }
      }
      
      private function undoOldWeapon() : void
      {
         _newWeapon = false;
         if(currentActionState == 1)
         {
            _actionState = 0;
            toIdle();
         }
      }
      
      override public function toIdle() : void
      {
         if(currentActionState == 72 && _eff2 == false)
         {
            if(onGround)
            {
               toEffect21();
            }
            return;
         }
         super.toIdle();
      }
      
      override public function get canAttack2() : Boolean
      {
         if(_effect2_4)
         {
            if(_effect2_4)
            {
               _effect2_4.destory();
               _effect2_4 = null;
            }
            return true;
         }
         return super.canAttack2;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         if(currentActionState == 72)
         {
            if(onGround == false)
            {
               return;
            }
            if(_eff2 == false)
            {
               toEffect21();
               return;
            }
            this._buff_ba_ti2 = false;
         }
         else if(currentActionState == 73)
         {
            if(userVo)
            {
               _loc2_ = userVo.keyBoard.getKeyCodeByAction(73);
            }
            if(_loc2_ > 0)
            {
               _loc1_ = keyboard.getKeyName(_loc2_);
               if(keyboard.pressed(_loc1_))
               {
                  _skill3Time += 33;
                  if(_skill3Time >= 3000)
                  {
                     toEffect31();
                  }
                  return;
               }
            }
            toEffect31();
         }
         else if(currentActionState == 731)
         {
            this._buff_ba_ti2 = false;
            try
            {
               if(this._body && this._body.gravMass != _gravity && _gravity != 0)
               {
                  this._body.gravMass = _gravity;
               }
            }
            catch(error:Error)
            {
            }
         }
         else if(currentActionState == 74)
         {
            _newWeapon = true;
            _newWeaponTime = 10000;
            if(_skill4Awake1)
            {
               _newWeaponTime = 15000;
            }
            changeAttackAsset();
         }
         super.onAnimationPlayComplete();
      }
      
      private function changeAttackAsset() : void
      {
      }
      
      override protected function getAbTextureActionName(param1:int) : String
      {
         var _loc2_:String = super.getTextureActionName(param1);
         if(_newWeapon)
         {
            switch(param1)
            {
               case 41:
                  _loc2_ = "attack1_1";
                  break;
               case 42:
                  _loc2_ = "attack2_1";
                  break;
               case 43:
                  _loc2_ = "attack3_1";
                  break;
               case 44:
                  _loc2_ = "attack4_1";
                  break;
               case 61:
                  _loc2_ = "jumpAttack_1";
                  break;
               case 46:
                  _loc2_ = "runAttack_1";
            }
         }
         return _loc2_;
      }
      
      override protected function getTextureActionName(param1:int) : String
      {
         var _loc2_:String = super.getTextureActionName(param1);
         if(_newWeapon)
         {
            switch(param1)
            {
               case 1:
                  _loc2_ = "idle_1";
                  break;
               case 2:
                  _loc2_ = "walk_1";
                  break;
               case 3:
                  _loc2_ = "runNormal_1";
                  if(getIsSwitchToRun1())
                  {
                     _loc2_ = "runNormal1_1";
                  }
                  break;
               case 6:
                  _loc2_ = "jumpNormal_1";
                  break;
               case 7:
                  _loc2_ = "jumpTwo_1";
                  break;
               case 8:
                  _loc2_ = "jumpDown_1";
                  break;
               case 41:
                  _loc2_ = "attack1_1";
                  break;
               case 42:
                  _loc2_ = "attack2_1";
                  break;
               case 43:
                  _loc2_ = "attack3_1";
                  break;
               case 44:
                  _loc2_ = "attack4_1";
                  break;
               case 61:
                  _loc2_ = "jumpAttack_1";
                  break;
               case 46:
                  _loc2_ = "runAttack_1";
                  break;
               case 5:
                  _loc2_ = "hurtStand_1";
            }
         }
         return _loc2_;
      }
      
      private function toEffect21() : void
      {
         if(currentActionState == 72 && onGround)
         {
            addSKillEntity("effect2_3",_skillConfigVo2.subs[1],this.position.clone(),false,this.userVo.campId);
            _eff2 = true;
            if(_effect2_4)
            {
               _effect2_4.destory();
               _effect2_4 = null;
            }
            this._buff_ba_ti2 = false;
         }
      }
      
      override protected function skill1() : void
      {
         _body.gravMass = 0;
         _body.velocity.setxy(0,0);
         super.skill1();
         maxVelocity.y = Math.abs(_skillConfigVo.shootSpeedY);
         if(onGround == false)
         {
            resetFloor();
         }
         _effect1SkyNum = _effect1SkyNum + 1;
      }
      
      override protected function skill2() : void
      {
         _eff2 = false;
         super.skill2();
         _skillConfigVo2 = skillConfigVo;
         _skill2Awake1 = _skill2Awake2 = false;
         if(_skillConfigVo2.id == 1110120)
         {
            _skill2Awake1 = true;
            _skillConfigVo2.parent = _skillConfigVo2;
            _skillConfigVo2.skySkill = getskyskill(1110123);
            _skillConfigVo2.skySkill.parent = _skillConfigVo2;
            _skillConfigVo2.subs[0].skySkill = getskyskill(1110124);
            _skillConfigVo2.subs[0].skySkill.parent = _skillConfigVo2.subs[0];
            _skillConfigVo2.subs[1].skySkill = getskyskill(1110125);
            _skillConfigVo2.subs[1].skySkill.parent = _skillConfigVo2.subs[1];
         }
         else if(_skillConfigVo2.id == 1110220)
         {
            _skill2Awake2 = true;
         }
         _effect2_1 = addSKillEntity("effect2_1",_skillConfigVo2,this.position.clone(),false,this.userVo.campId);
         _effect2_2 = addSKillEntity("effect2_2",_skillConfigVo2.subs[0],this.position.clone(),false,this.userVo.campId);
         GameFrame.juggler.delayCall(addeffect2_4,297);
      }
      
      private function getskyskill(param1:int) : SkillConfigVO
      {
         var _loc2_:SkillConfigVO = SkillModelManager.getIns().getSkillConfigVOByID(param1).clone();
         _loc2_.level = _skillConfigVo2.getRealLevel;
         _loc2_.level2 = _skillConfigVo2.getRealLevel + 10;
         _loc2_.buff_add_level = 0;
         try
         {
            _loc2_.updateBuff(this.userVo.buff_add_skill_level);
         }
         catch(error:Error)
         {
         }
         return _loc2_;
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         if(param1 is MonsterEntity)
         {
            if(param1.userVo.type == "monster" && param1.userVo.boss == 0)
            {
               if(param1.getMoveType() == 2)
               {
                  if(_skill2Awake2 && _skillConfigVo2.id == param3.id)
                  {
                     if(BattleModelManager.getIns().getRandom() < 0.25 + 0.025 * _skillConfigVo2.getRealLevel)
                     {
                        param1.changeFly(4,5000);
                     }
                  }
               }
            }
         }
      }
      
      private function addeffect2_4() : void
      {
         _effect2_4 = addSKillEntity("effect2_4",_skillConfigVo2.subs[0],this.position.clone(),true,0);
      }
      
      override protected function skill4() : void
      {
         _skillConfigVo4 = skillConfigVo;
         _skill4Awake1 = _skill4Awake2 = false;
         if(skillConfigVo.id == 1110140)
         {
            _skill4Awake1 = true;
         }
         else if(skillConfigVo.id == 1110240)
         {
            _skill4Awake2 = true;
         }
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         _skillConfigVo5 = skillConfigVo;
         var _loc1_:SkillConfigVO = this._skillConfigVo5;
         _skill5Awake2 = _skill5Awake1 = false;
         if(_loc1_.id == 1110150)
         {
            _skill5Awake1 = true;
         }
         else if(_loc1_.id == 1110250)
         {
            _skill5Awake2 = true;
         }
         addeffect5_2();
      }
      
      override protected function getMp(param1:int) : int
      {
         var _loc2_:int = super.getMp(param1);
         if(param1 == 75 && _skill5 && _skill5.Empty == false)
         {
            _loc2_ = 0;
         }
         return _loc2_;
      }
      
      override protected function getMpEnough(param1:int) : Boolean
      {
         return super.getMpEnough(param1);
      }
      
      private function addeffect5_2() : void
      {
         if(!_skill5)
         {
            getRes();
            _mc_effect5_2Class = AssetManager.getIns().getClass(_normalUrl,"mc_effect5_2");
            _skill5 = new BLM2Skill5(_mc_effect5_2Class,this.skillConfigVo,this,_skill5Awake1,_skill5Awake2);
            this.display.parent.addChild(_skill5);
         }
         if(_skill5.Empty)
         {
            _skill5.updateAwake2(_skill5Awake1,_skill5Awake2);
            _skill5.ReStart();
         }
         if(_skill5.canShoot())
         {
            _actionState = 751;
            updateAnimation();
            _nowAnimation.loop = false;
            _isAttack = true;
            this.lastc = currentActionState;
         }
         _skill5.toShoot();
      }
      
      private function getKeydirs(param1:uint, param2:Vector.<int>, param3:int) : void
      {
         var _loc4_:String = null;
         var _loc5_:int = userVo.keyBoard.getKeyCodeByAction(param1);
         if(_loc5_ > 0)
         {
            _loc4_ = keyboard.getKeyName(_loc5_);
            if(_loc4_ && keyboard.pressed(_loc4_))
            {
               param2.push(1);
            }
            else
            {
               param2.push(0);
            }
         }
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc1_:uint = uint(_actionState);
         if(_actionState == 751)
         {
            _loc1_ = 75;
         }
         else if(_actionState == 731)
         {
            _loc1_ = 73;
         }
         _skillConfigVo = getSkillConfigVo(_loc1_);
         if(_newWeapon)
         {
            switch(_loc1_)
            {
               case 41:
               case 42:
               case 43:
               case 44:
               case 61:
               case 46:
                  if(_skill4Awake2)
                  {
                     _skillConfigVo = _skillConfigVo.subs[1];
                  }
                  else
                  {
                     _skillConfigVo = _skillConfigVo.subs[0];
                  }
                  _skillConfigVo.level = _skillConfigVo4.getRealLevel;
                  _skillConfigVo.level2 = _skillConfigVo.getRealLevel + 10;
                  _skillConfigVo.buff_add_level = 0;
                  _skillConfigVo.updateBuff();
                  _skillConfigVo.isAttack = true;
            }
         }
         return _skillConfigVo;
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(currentActionState == 71)
         {
            return true;
         }
         return super.canUpdateKeyVelocity();
      }
      
      override protected function getonKeyDirNoDirect() : Boolean
      {
         if(currentActionState == 71)
         {
            return false;
         }
         return true;
      }
      
      override public function updateDirection(param1:int) : void
      {
         if(currentActionState == 71)
         {
            return;
         }
         super.updateDirection(param1);
      }
      
      public function addSkill5_3(param1:Vector2D) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Vector.<int> = new Vector.<int>();
         getKeydirs(23,_loc3_,1);
         getKeydirs(21,_loc3_,1);
         getKeydirs(24,_loc3_,1);
         getKeydirs(22,_loc3_,1);
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] == 1)
            {
               _loc2_ = _loc4_ + 1;
               break;
            }
            _loc4_++;
         }
         if(_loc2_ == 1 && this.direction != -1)
         {
            _loc2_ = 3;
         }
         else if(_loc2_ == 3 && this.direction != 1)
         {
            _loc2_ = 1;
         }
         GameFrame.juggler.delayCall(addSkill5_3_,165,param1,_loc2_);
      }
      
      private function addSkill5_3_(param1:Vector2D, param2:int) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         param1 = param1.add(this.position);
         var _loc5_:SkillConfigVO = _skillConfigVo5.clone();
         var _loc4_:Entity = BattleModelManager.getIns().getManInNearView(this,[]);
         var _loc3_:Vector2D = this.position.clone();
         if(_loc4_)
         {
            _loc3_ = _loc4_.position.clone();
         }
         if(param2 > 0)
         {
            switch(param2 - 1)
            {
               case 0:
                  param1.x = BattleModelManager.getIns().viewPort.x + 940;
                  break;
               case 1:
                  if(_skill5Awake1)
                  {
                     _loc5_.arrow = 1;
                     _loc5_.shootSpeedY = _loc5_.shootSpeedX;
                     _loc5_.shootSpeedX = 0;
                     param1.x = _loc3_.x;
                     param1.y = this.display.parent.globalToLocal(new Point(0,0)).y;
                     _loc5_.targetMove = new Point(0,-180);
                  }
                  break;
               case 2:
                  param1.x = BattleModelManager.getIns().viewPort.x;
                  break;
               case 3:
                  if(_skill5Awake1)
                  {
                     _loc5_.arrow = 1;
                     _loc5_.shootSpeedY = -_loc5_.shootSpeedX;
                     _loc5_.shootSpeedX = 0;
                     param1.x = _loc3_.x;
                     param1.y = this.display.parent.globalToLocal(new Point(0,600)).y;
                     _loc5_.targetMove = new Point(0,180);
                  }
            }
         }
         addSKillEntity("effect5_3",_loc5_,param1,true,this.userVo.campId);
      }
      
      override public function destory() : void
      {
         clearEffect3_1();
         if(_skill5)
         {
            _skill5.destroy();
            _skill5 = null;
         }
         super.destory();
      }
      
      override public function onGetXP(param1:int) : void
      {
         super.onGetXP(param1);
         if(_skill5)
         {
            _skill5.addXP(param1);
         }
      }
   }
}

