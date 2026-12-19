package viewers.entitys.boats
{
   import com.game.engine.character.ActionState;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import flash.utils.getTimer;
   import models.ai.acs.SeekAI;
   import models.constants.BoatActionState;
   import models.managers.BattleModelManager;
   import models.vo.ShipVO;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class BoatEntity extends MonsterEntity
   {
      
      private var _faceDirection:int = 1;
      
      private var _nowFace:int = 1;
      
      protected var _speed:Number;
      
      private var _lastAttTime:int = 0;
      
      protected var _xy:Point;
      
      public function BoatEntity()
      {
         super();
      }
      
      public function get shipVo() : ShipVO
      {
         return _userVo as ShipVO;
      }
      
      public function get faceDirection() : int
      {
         return _faceDirection;
      }
      
      public function set faceDirection(param1:int) : void
      {
         _faceDirection = param1;
      }
      
      override public function toRun() : void
      {
         toWalk();
      }
      
      override protected function walk() : void
      {
         if(_actionState == 1)
         {
            _actionState = 2;
            updateAnimation();
         }
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skillConfigVo;
      }
      
      override public function attack(param1:int = 41) : void
      {
         if(getTimer() - _lastAttTime > shipVo.attackRate)
         {
            _actionState = 41;
            updateAnimation();
            if(_nowAnimation)
            {
               _nowAnimation.loop = false;
            }
            onAttacking();
            _lastAttTime = getTimer();
         }
      }
      
      override protected function getTextureByActionState(param1:int) : Vector.<Texture>
      {
         var _loc2_:Vector.<Texture> = undefined;
         var _loc4_:String = BoatActionState.getName(param1,faceDirection);
         if(!_assetDict)
         {
            _loc2_ = new Vector.<Texture>();
            _loc2_.push(Texture.empty(2,2));
            return _loc2_;
         }
         var _loc3_:Vector.<Texture> = _assetDict["ac"][_loc4_];
         if(!_loc3_)
         {
            throw new Error("素材找不到:" + userVo.configVo.id + "-" + userVo.configVo.name + "_" + _loc4_);
         }
         return _loc3_;
      }
      
      override protected function updateKeyVelocity(param1:Vec2) : void
      {
         param1.setxy(0,0);
         super.updateKeyVelocity(param1);
      }
      
      override protected function onHurtVelocity2(param1:Vec2, param2:SkillConfigVO) : void
      {
         param1.x = param1.y = 0;
      }
      
      override protected function onDieAfterVel() : void
      {
         var _loc1_:Vec2 = _body.velocity;
         _loc1_.x = _loc1_.y = 0;
         updateBodyVelocity(_loc1_);
      }
      
      override public function getSkillScope(param1:String) : Array
      {
         var _loc2_:Array = super.getSkillScope(param1);
         if(_faceDirection == 2 || _faceDirection == 4)
         {
            _loc2_ = [_loc2_[2],_loc2_[3],_loc2_[0],_loc2_[1]];
         }
         return _loc2_;
      }
      
      override public function get canJump() : Boolean
      {
         return false;
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
         if(this._body)
         {
            updateBodyVelocity(new Vec2());
         }
      }
      
      private function setFace(param1:Vec2) : void
      {
         if(param1.x != 0 && param1.y == 0)
         {
            if(param1.x > 0)
            {
               faceDirection = 1;
            }
            else if(param1.x < 0)
            {
               faceDirection = 3;
            }
         }
         else if(param1.x != 0 && param1.y != 0)
         {
            if(param1.x > 0 && param1.y > 0)
            {
               faceDirection = 1;
            }
            else if(param1.x < 0 && param1.y > 0)
            {
               faceDirection = 3;
            }
            else if(param1.x < 0 && param1.y < 0)
            {
               faceDirection = 3;
            }
            else if(param1.x > 0 && param1.y < 0)
            {
               faceDirection = 1;
            }
         }
         else if(param1.x == 0 && param1.y != 0)
         {
            if(param1.y > 0)
            {
               faceDirection = 2;
            }
            else if(param1.y < 0)
            {
               faceDirection = 4;
            }
         }
      }
      
      override public function updateDirection(param1:int) : void
      {
         if(_AI && _AI is SeekAI)
         {
            return;
         }
         var _loc2_:int = keyControl.directionLR;
         var _loc3_:int = keyControl.directionUB;
         setFace(new Vec2(_loc2_,_loc3_));
         if(_nowFace != faceDirection)
         {
            switch(currentActionState)
            {
               case 2:
                  toIdle();
                  break;
               case 41:
                  toIdle();
                  break;
               case 71:
               case 72:
                  break;
               default:
                  toIdle();
            }
         }
         _nowFace = faceDirection;
      }
      
      override public function getMoveType() : int
      {
         return 2;
      }
      
      override public function getType() : String
      {
         return userVo.type;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      public function updateDirection2(param1:int, param2:int) : void
      {
         setFace(new Vec2(param1,param2));
         if(_nowFace != faceDirection)
         {
            switch(currentActionState)
            {
               case 2:
                  toIdle();
                  break;
               case 41:
                  toIdle();
                  break;
               case 71:
               case 72:
                  break;
               default:
                  toIdle();
            }
         }
         _nowFace = faceDirection;
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(isDie)
         {
            return;
         }
         var _loc2_:String = ActionState.getName(param1);
         if(param1 == 71 || param1 == 72 || param1 == 73 || param1 == 74 || param1 == 75)
         {
            toSkill(param1);
         }
         else
         {
            attack(param1);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         if(isDie || deleted)
         {
            return;
         }
         if(_nowAnimation && _nowAnimation.isComplete)
         {
            onAnimationPlayComplete();
         }
         checkInput();
         if(keyControl)
         {
            _loc3_ = userVo.keyBoard.getKeyCodeByAction(41);
            _loc2_ = keyboard.getKeyName(_loc3_);
            if(keyboard.pressed(_loc2_))
            {
               if(canAttack)
               {
                  attack();
               }
            }
         }
         if(_bleedBar)
         {
            updateBleed();
         }
         if(_checkShootFrame != -1)
         {
            if(skillConfigVo && _nowAnimation)
            {
               if(_nowAnimation.currentFrame >= _checkShootFrame)
               {
                  _checkShootFrame = -1;
                  onAttShootCheckFrame();
               }
            }
            else
            {
               _checkShootFrame = -1;
            }
         }
         if(_isShoot)
         {
            _shootNowTime += param1;
            onShootOrMoveing();
            if(_shootNowTime >= _shootTotalTime)
            {
               if(_isShoot)
               {
                  shootEnd();
               }
            }
         }
         if(_AI && _AI is SeekAI)
         {
            if(_AI.deleted)
            {
               stopAI(_AI);
               _AI = null;
            }
         }
      }
      
      override protected function onAttShootCheckFrame() : void
      {
         super.onAttShootCheckFrame();
      }
      
      override public function updateDisplay() : void
      {
         _position.x = display.x = _body.position.x;
         _position.y = display.y = _body.position.y;
         updateUserVoXY();
         display.rotation = _body.rotation * 180 / 3.141592653589793 % 360;
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         param9 = this.layerIndex + 1;
         if(faceDirection == 1)
         {
            param2.x = _xy.x;
            param2.y = _xy.y;
         }
         else if(faceDirection == 2)
         {
            param2.x = 0;
            param2.y = _xy.x;
         }
         else if(faceDirection == 3)
         {
            param2.x = -_xy.x;
            param2.y = _xy.y;
         }
         else if(faceDirection == 4)
         {
            param2.x = 0;
            param2.y = -60;
         }
         param2.shootSpeedX = getXdir() * _speed;
         param2.shootSpeedY = getYdir() * _speed;
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,BulletEntity,param11);
         if(shipVo.bulletThrough == 0)
         {
            _loc14_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc14_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         }
         return _loc14_;
      }
      
      protected function addSKillEntity2(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0) : void
      {
         param2.shootSpeedX = getXdir() * _speed;
         param2.shootSpeedY = getYdir() * _speed;
         var _loc12_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,BulletEntity,param11);
         if(shipVo.bulletThrough == 0)
         {
            _loc12_.body.shapes.at(0).filter.collisionGroup = 1;
            _loc12_.body.shapes.at(0).filter.collisionMask = 0x0800 | 0x0400;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         if(skillConfigVo)
         {
            if(skillConfigVo.shootTime > 0 && skillConfigVo.shootFrame > -1)
            {
               _checkShootFrame = skillConfigVo.shootFrame;
               if(_checkShootFrame < 0)
               {
                  _checkShootFrame = -1;
               }
            }
            if(skillConfigVo.moveTime > 0 && skillConfigVo.moveFrame > -1)
            {
               _checkMoveFrame = skillConfigVo.moveFrame;
               if(_checkMoveFrame < 0)
               {
                  _checkMoveFrame = -1;
               }
            }
            if(_actionState == 71)
            {
               skill1();
            }
            else if(_actionState == 72)
            {
               skill2();
            }
            else if(_actionState == 73)
            {
               skill3();
            }
            else if(_actionState == 74)
            {
               skill4();
            }
            else if(_actionState == 75)
            {
               skill5();
            }
         }
      }
      
      override protected function onAttacking() : void
      {
         var _loc2_:int = 0;
         _skillConfigVo = _manConfigVo.skills[ActionState.getName(_actionState)].clone();
         _speed = _skillConfigVo.shootSpeedX;
         _xy = new Point(skillConfigVo.x,skillConfigVo.y);
         var _loc1_:SkillConfigVO = skillConfigVo;
         if(!_loc1_)
         {
            return;
         }
         _loc1_.addXPTotal = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.subs.length)
         {
            _loc1_ = _loc1_.subs[_loc2_];
            _loc1_.addXPTotal = 0;
            _loc2_++;
         }
         BattleModelManager.getIns().setAttackedTotalNum(this.userVo.entitieId,skillConfigVo.id,0,this.userVo.type,this.userVo.campId);
         this.userVo.nowSkillHit = 0;
         checkMyBuff();
         checkZhaoHuan(skillConfigVo);
         onBeginSkil();
         onAttShootCheckFrame();
      }
      
      public function getYdir() : int
      {
         if(_faceDirection == 2)
         {
            return 1;
         }
         if(_faceDirection == 4)
         {
            return -1;
         }
         return 0;
      }
      
      public function getXdir() : int
      {
         if(_faceDirection == 1)
         {
            return 1;
         }
         if(_faceDirection == 3)
         {
            return -1;
         }
         return 0;
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(_actionState == 5 || _buff_xi_ying2)
         {
            return false;
         }
         return true;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 100)
         {
            return;
         }
         idle();
      }
      
      public function updateDirection3(param1:Vector2D) : void
      {
         var _loc2_:Number = param1.angle * 180 / 3.141592653589793;
         if(_loc2_ < 0)
         {
            _loc2_ = 360 + _loc2_;
         }
         var _loc3_:int = -1;
         if(_loc2_ > 315 || _loc2_ < 45)
         {
            _loc3_ = 1;
         }
         else if(_loc2_ >= 45 && _loc2_ < 135)
         {
            _loc3_ = 2;
         }
         else if(_loc2_ >= 135 && _loc2_ < 225)
         {
            _loc3_ = 3;
         }
         else if(_loc2_ >= 225 && _loc2_ < 315)
         {
            _loc3_ = 4;
         }
         faceDirection = _loc3_;
         if(_nowFace != faceDirection)
         {
            switch(currentActionState)
            {
               case 2:
                  toIdle();
                  break;
               case 41:
                  toIdle();
                  break;
               case 71:
               case 72:
                  break;
               default:
                  toIdle();
            }
         }
         _nowFace = faceDirection;
      }
      
      override public function toIdle() : void
      {
         super.toIdle();
      }
   }
}

