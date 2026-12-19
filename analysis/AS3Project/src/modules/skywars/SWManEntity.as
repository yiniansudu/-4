package modules.skywars
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.DropVO;
   import models.vo.ManConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class SWManEntity extends RoleEntity
   {
      
      private var _keyDir:Vector2D = Vector2D.zero;
      
      protected var _currentAttackIndex:int = 41;
      
      public function SWManEntity()
      {
         super();
         this._maxAttak = 41;
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         var _loc2_:Class = null;
         super.setAssets(param1);
         if(this.userVo.type == "role")
         {
            _loc2_ = AssetManager.getIns().getClass(_normalUrl,"mc_plane");
            this.display.addChildAt(new _loc2_(),0);
         }
         if(this.userVo.type == "role")
         {
         }
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         super.setUserVo(param1,param2);
         setMaxVelx(_run_accelerationMax);
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         if(this.userVo.type == "role" && _actionState == 41)
         {
            return _skillConfigVo = getSkillConfigVo(_currentAttackIndex);
         }
         return super.skillConfigVo;
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(isDie)
         {
            return;
         }
         var _loc2_:String = ActionState.getName(param1);
         if(param1 == 71 || param1 == 72 || param1 == 73 || param1 == 74 || param1 == 75 || param1 == 756)
         {
            toSkill(param1);
         }
         else
         {
            attack(param1);
         }
      }
      
      override public function get canAttack2() : Boolean
      {
         return true;
      }
      
      override protected function onAttShootCheckFrame() : void
      {
      }
      
      override protected function onAttacking() : void
      {
         super.onAttacking();
         var _loc1_:Vector2D = Vector2D.right;
         if(this.userVo.type == "monster")
         {
            _loc1_ = new Vector2D(this.direction,0);
         }
         RelaseSkill(currentActionState,this.position,_loc1_);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:String = null;
         if(this.userVo && this.userVo.type == "role")
         {
            onAdvanceTimeBefore();
         }
         super.advanceTime(param1);
         var _loc3_:uint = 0;
         if(userVo)
         {
            _loc3_ = uint(userVo.keyBoard.getKeyCodeByAction(41));
         }
         if(_loc3_ > 0)
         {
            _loc2_ = keyboard.getKeyName(_loc3_);
         }
         else
         {
            _loc2_ = "J";
         }
         if(keyboard.pressed(_loc2_))
         {
            if(canAttack || canAttack2)
            {
               if(userVo.isPk && userVo.campId != 1)
               {
                  attack();
               }
               else
               {
                  attack();
               }
            }
         }
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         var _loc2_:Vector2D = GameFrame.normalToBodyVelocity(param1.x,param1.y);
         param1.setxy(_loc2_.x,_loc2_.y);
         super.updateBodyVelocity(param1);
      }
      
      private function checkAtt() : void
      {
         var _loc1_:String = null;
         var _loc2_:int = userVo.keyBoard.getKeyCodeByAction(41);
         if(_loc2_ > 0)
         {
            _loc1_ = keyboard.getKeyName(_loc2_);
            if(keyboard.pressed(_loc1_))
            {
               if(canAttack)
               {
                  attack();
               }
            }
         }
      }
      
      override public function updateDisplay() : void
      {
         position.x = display.x = _body.position.x;
         _position.y = display.y = _body.position.y;
         updateUserVoXY();
         display.rotation = _body.rotation * 180 / 3.141592653589793 % 360;
      }
      
      override public function getMoveType() : int
      {
         return 2;
      }
      
      override public function toIdle() : void
      {
         if(_isDie || deleted)
         {
            return;
         }
         idle();
         _moving = false;
         if(_additionalOtherVelocity.length == 0)
         {
            setMaterial(_staticFriction,_dynamicFriction);
         }
         else
         {
            setMaterial(0,0);
         }
      }
      
      override public function getCanMove() : Boolean
      {
         if(_canNotMJSBuff)
         {
            return false;
         }
         return true;
      }
      
      override public function get canAttack() : Boolean
      {
         return super.canAttack;
      }
      
      public function RelaseSkill(param1:int, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:int = 0;
         var _loc4_:Vector2D = null;
         var _loc7_:SkillConfigVO = skillConfigVo;
         if(_loc7_.arrow > 0)
         {
            _loc5_ = (_loc7_.arrow - 1) * _loc7_.arrowDisAngle;
            _loc6_ = -_loc5_ / 2;
            _loc8_ = 0;
            while(_loc8_ < _loc7_.arrow)
            {
               _loc4_ = param3.clone();
               _loc4_.angle = _loc4_.angle + _loc6_ / 180 * 3.141592653589793;
               addSkillEntity(_loc7_,param2,_loc4_,null);
               _loc6_ += _loc7_.arrowDisAngle;
               _loc8_++;
            }
         }
         else
         {
            addSkillEntity(_loc7_,param2,param3,null);
         }
      }
      
      override public function handKey(param1:uint, param2:int) : void
      {
         super.handKey(param1,param2);
      }
      
      override protected function clearShoot() : void
      {
         super.clearShoot();
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
      }
      
      override public function toRun() : void
      {
         toWalk();
      }
      
      protected function addSkillEntity(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number = NaN, param6:ManEntity = null) : void
      {
         if(!param1.assetLink || param1.shootFrame < 0)
         {
            return;
         }
         var _loc7_:SWSKillEntity = new SWSKillEntity(this,param1.assetLink[0],param1,null,param2,param3,param4,this.userVo.campId,param6);
         _loc7_.collionGroup = this.userVo.campId == 1 ? 524288 : 1048576;
         _loc7_.collionMask = getSKillMask();
         if(param1.gravity == 1)
         {
            _loc7_.controlScript = getSkillControl("gravity");
         }
         else
         {
            _loc7_.controlScript = getSkillControl(null);
         }
         _loc7_.start(param5);
         BattleMap.Ins.addChild1(_loc7_.display);
      }
      
      override protected function updateKeyVelocity(param1:Vec2) : void
      {
         param1.setxy(0,0);
         super.updateKeyVelocity(param1);
         if(this.userVo.campId != 1 || canManipulate == false)
         {
            return;
         }
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:String = null;
         _loc5_ = userVo.keyBoard.getKeyCodeByAction(23);
         if(_loc5_ > 0)
         {
            _loc4_ = keyboard.getKeyName(_loc5_);
            if(keyboard.pressed(_loc4_))
            {
               _keyDir.x = -1;
               _loc3_ = true;
            }
         }
         _loc5_ = userVo.keyBoard.getKeyCodeByAction(24);
         if(_loc5_ > 0)
         {
            _loc4_ = keyboard.getKeyName(_loc5_);
            if(keyboard.pressed(_loc4_))
            {
               _keyDir.x = 1;
               _loc3_ = true;
            }
         }
         _loc5_ = userVo.keyBoard.getKeyCodeByAction(22);
         if(_loc5_ > 0)
         {
            _loc4_ = keyboard.getKeyName(_loc5_);
            if(keyboard.pressed(_loc4_))
            {
               _keyDir.y = -1;
               _loc3_ = true;
            }
         }
         _loc5_ = userVo.keyBoard.getKeyCodeByAction(21);
         if(_loc5_ > 0)
         {
            _loc4_ = keyboard.getKeyName(_loc5_);
            if(keyboard.pressed(_loc4_))
            {
               _keyDir.y = 1;
               _loc3_ = true;
            }
         }
         if(!_loc3_)
         {
            _keyDir.setXY(0,0);
         }
         toWalk();
      }
      
      override public function toWalk() : void
      {
         if(!_isJump && !_isAttack)
         {
            if(_keyDir.x == 1)
            {
               if(_actionState != 24)
               {
                  _actionState = 24;
                  GotoPlay("walk_r");
               }
            }
            else if(_keyDir.x == -1)
            {
               if(_actionState != 23)
               {
                  _actionState = 23;
                  GotoPlay("walk_l");
               }
            }
            else
            {
               toIdle();
            }
         }
      }
      
      override public function get canJump() : Boolean
      {
         return false;
      }
      
      override public function updateDirection(param1:int) : void
      {
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(_actionState == 5 || _actionState == 72 || _actionState == 73 || _actionState == 74 || _actionState == 75 || _actionState == 756 || _actionState == 721 || _actionState == 722 || _actionState == 731 || _buff_xi_ying2)
         {
            return false;
         }
         return true;
      }
      
      override protected function getonKeyDirNoDirect() : Boolean
      {
         return false;
      }
      
      protected function getSKillMask() : int
      {
         return this.userVo.campId == 1 ? 0x80 | 0x0800 : 1 | 0x0800 | 0x080000;
      }
      
      protected function getSkillControl(param1:String) : Class
      {
         if(param1 == "gravity")
         {
            return SkillGravityControl;
         }
         return getDefaultSkillControl();
      }
      
      protected function getDefaultSkillControl() : Class
      {
         return SkillControl;
      }
      
      public function OnSensorEnter(param1:BodyUserData) : void
      {
         if(!param1.gameObject)
         {
         }
      }
      
      public function OnSensorEnter2(param1:Object, param2:Object) : void
      {
      }
      
      public function OnSensorExit(param1:BodyUserData) : void
      {
      }
      
      public function setPath(param1:Vector.<Vector2D>) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Number = NaN;
         var _loc2_:Vector2D = null;
         this.path = new Vector.<Vector2D>();
         if(this.userVo.path > 0)
         {
            _loc3_ = this.userVo.walkSpeed / 30;
            _loc5_ = 0;
            _loc4_ = this.bodyPosition.x - 1000;
            if(_loc4_ > 0)
            {
               if(_loc3_ > 0)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _loc4_)
                  {
                     path.push(new Vector2D(-_loc5_,0));
                     _loc5_ += _loc3_;
                  }
               }
            }
            if(_loc3_ > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < param1.length)
               {
                  if(param1[_loc5_].x < _loc4_)
                  {
                     _loc2_ = param1[_loc5_].clone();
                     _loc2_.x -= _loc4_;
                     path.push(_loc2_);
                  }
                  _loc5_ += _loc3_;
               }
            }
            path.push(param1[param1.length - 1]);
         }
      }
      
      override public function getType() : String
      {
         return this.userVo.type;
      }
      
      public function addComponent() : void
      {
      }
      
      override protected function getWingTexture(param1:int, param2:Sprite) : void
      {
         if(this.userVo.type != "role")
         {
            return;
         }
         super.getWingTexture(param1,param2);
      }
      
      public function getHatredEntity() : PlayerEntity
      {
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc1_)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
            if(!_loc1_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
            }
         }
         return _loc1_;
      }
      
      override public function AddSkill(param1:int) : void
      {
         super.AddSkill(param1);
         _currentAttackIndex = _currentAttackIndex + 1;
         if(_currentAttackIndex >= 45)
         {
            _currentAttackIndex = 45;
         }
      }
      
      override protected function RemoveSkill(param1:int) : void
      {
         super.RemoveSkill(param1);
         _currentAttackIndex = _currentAttackIndex - 1;
         if(_currentAttackIndex <= 41)
         {
            _currentAttackIndex = 41;
         }
      }
      
      public function getPlayer() : PlayerEntity
      {
         var _loc3_:PlayerEntity = null;
         var _loc1_:PlayerEntity = null;
         var _loc2_:PlayerEntity = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p1.entitieId) as PlayerEntity;
         if(_loc2_ && _loc2_.isDie == false)
         {
            _loc3_ = _loc2_;
         }
         else if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().getCurretPlayerInfo().p2.entitieId) as PlayerEntity;
            if(_loc1_ && _loc1_.isDie == false)
            {
               _loc3_ = _loc1_;
            }
         }
         return _loc3_;
      }
      
      override public function toDie() : void
      {
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Vector.<DropVO> = undefined;
         var _loc6_:Vector2D = null;
         var _loc1_:Point = null;
         var _loc2_:int = 0;
         var _loc5_:DropVO = null;
         super.toDie();
         if(this.userVo.type == "role")
         {
            this.userVo.deadNum++;
            if(this.userVo.deadNum >= 4)
            {
               this.userVo.deadNum = 4;
            }
            _loc4_ = MathUtil.random(this.userVo.deadNum,4);
            _loc7_ = 0;
            while(_loc7_ < _loc4_)
            {
               _loc3_ = new Vector.<DropVO>();
               _loc6_ = new Vector2D(this.position.x + 50,this.position.y);
               _loc1_ = this.display.localToGlobal(new Point());
               _loc2_ = 0;
               _loc5_ = new DropVO();
               _loc5_.id = 181000001;
               _loc5_.num = 1;
               _loc3_.push(_loc5_);
               ApplicationFacade.getInstance().sendNotification("cmdDropItem",{
                  "drops":_loc3_,
                  "pos":_loc6_,
                  "gloPoint":_loc1_,
                  "isBoss":_loc2_
               });
               _loc7_++;
            }
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
      }
      
      override public function destory() : void
      {
         super.destory();
      }
   }
}

