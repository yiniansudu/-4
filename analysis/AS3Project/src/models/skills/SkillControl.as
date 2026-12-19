package models.skills
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.container.BattleMap;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillControl implements IAnimatable
   {
      
      protected var man:PlayerEntity;
      
      protected var cfg:SkillParam;
      
      protected var _skc:SkillConfigVO;
      
      protected var time:int;
      
      protected var delay:Number;
      
      private var _flagdel:Boolean;
      
      protected var currManActionState:int;
      
      protected var currTarget:PlayerEntity;
      
      private var _forwardFrame:int;
      
      public function SkillControl(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super();
         this._skc = param3;
         this.cfg = param2;
         this.man = param1;
         this.start();
      }
      
      public function get skc() : SkillConfigVO
      {
         return _skc;
      }
      
      public function get skillParam() : SkillParam
      {
         return this.cfg;
      }
      
      public function getCurrManActionState() : int
      {
         return this.currManActionState;
      }
      
      public function start() : void
      {
         this.time = this.cfg.shootTime || 0;
         this.delay = this.cfg.shootFrame * 33 || 0;
         this.currManActionState = this.man.currentActionState;
         GameFrame.juggler.add(this);
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_forwardFrame > 0)
         {
            _forwardFrame = _forwardFrame - 1;
            onForwardFrame(param1);
            advanceTime(param1);
         }
         if(this.delay > 0)
         {
            this.delay -= param1;
            return;
         }
         doAdvanceTime(param1);
         if(this.time > 0)
         {
            this.time -= param1;
         }
         if(this.man && (this.man.isDie || this.man.deleted))
         {
            this.time = 0;
         }
         if(_flagdel)
         {
            this.time = 0;
         }
         if(this.time <= 0)
         {
            this.time = 0;
            this.destroy();
         }
      }
      
      protected function doAdvanceTime(param1:Number) : void
      {
      }
      
      public function destroy() : void
      {
         var _loc1_:int = 0;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         if(this.man && this.man.skillControls)
         {
            _loc1_ = 0;
            while(_loc1_ < this.man.skillControls.length)
            {
               if(this.man.skillControls[_loc1_] == this)
               {
                  this.man.skillControls.splice(_loc1_,1);
                  break;
               }
               _loc1_++;
            }
         }
      }
      
      public function getPlayerPos() : Vector2D
      {
         var _loc2_:Vector2D = null;
         var _loc1_:PlayerEntity = this.getPlayer1();
         if(_loc1_ && _loc1_.isHide)
         {
            _loc1_ = null;
            _loc1_ = this.getPlayer2();
            if(_loc1_ && _loc1_.isHide)
            {
               _loc1_ = null;
            }
         }
         else if(!_loc1_)
         {
            _loc1_ = this.getPlayer2();
         }
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
            if(RoleConfigVO(_loc1_.manConfigVo).targetCenter)
            {
               _loc2_.x += _loc1_.direction * RoleConfigVO(_loc1_.manConfigVo).targetCenter.x;
               _loc2_.y -= RoleConfigVO(_loc1_.manConfigVo).targetCenter.y;
               if(RoleConfigVO(_loc1_.manConfigVo).targetCenter.y == 0)
               {
                  _loc2_.y -= 20;
               }
            }
            else
            {
               _loc2_.y -= 20;
            }
            if(_loc1_.body)
            {
               _loc2_.y -= 10;
            }
            return _loc2_;
         }
         return null;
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
      
      public function flagDel() : void
      {
         this._flagdel = true;
      }
      
      public function getLocalPosition() : Vector2D
      {
         var _loc13_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc12_:Vector2D = null;
         var _loc1_:Array = null;
         _loc1_ = null;
         _loc1_ = null;
         var _loc15_:Number = NaN;
         _loc15_ = NaN;
         var _loc14_:Point = null;
         var _loc6_:Point = null;
         _loc14_ = null;
         var _loc9_:Vector2D = null;
         _loc9_ = null;
         _loc9_ = null;
         var _loc10_:Array = null;
         var _loc11_:int = 0;
         var _loc2_:PlayerEntity = null;
         _loc14_ = null;
         _loc6_ = null;
         _loc10_ = null;
         var _loc8_:int = 0;
         _loc1_ = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         SimpleTextLog.getIns().log2("cfg.locateTarget=" + cfg.locateTarget);
         var _loc7_:Vector2D = new Vector2D();
         if(cfg.locateTarget == 1)
         {
            _loc3_ = this.getPlayerPos();
            if(_loc3_)
            {
               _loc7_ = _loc3_;
               _loc13_ = this.getPlayer1();
               if(_loc13_ && _loc13_.isHide)
               {
                  _loc13_ = null;
                  _loc13_ = this.getPlayer2();
                  if(_loc13_ && _loc13_.isHide)
                  {
                     _loc13_ = null;
                  }
               }
            }
         }
         else if(cfg.locateTarget == 11)
         {
            _loc12_ = this.man.position.clone();
            if(_loc12_)
            {
               _loc7_ = _loc12_;
            }
         }
         else if(cfg.locateTarget == 12)
         {
            _loc1_ = BattleModelManager.getIns().getManByBleed(this.man,[]);
            if(_loc1_.length > 0)
            {
               _loc13_ = _loc1_[_loc1_.length - 1];
               _loc7_ = _loc13_.position.clone();
               _loc7_ = getByLocateCenter(_loc7_,_loc13_,cfg.locateCenter);
            }
         }
         else if(cfg.locateTarget == 13)
         {
            _loc1_ = BattleModelManager.getIns().getManByDirBleed(this.man,[]);
            if(_loc1_.length > 0)
            {
               _loc13_ = _loc1_[_loc1_.length - 1];
               _loc7_ = _loc13_.position.clone();
               _loc7_ = getByLocateCenter(_loc7_,_loc13_,cfg.locateCenter);
            }
         }
         else if(cfg.locateTarget == 14)
         {
            _loc13_ = BattleModelManager.getIns().getManInNearView(this.man,[]) as PlayerEntity;
            if(_loc13_)
            {
               _loc7_ = _loc13_.position.clone();
            }
            else
            {
               _loc7_ = this.man.position.clone();
            }
            _loc7_ = getByLocateCenter(_loc7_,_loc13_,cfg.locateCenter);
         }
         else if(cfg.locateTarget == 15)
         {
            _loc7_ = this.man.getTargetPos();
            _loc13_ = this.man.userVo.getHatredEntity();
         }
         else if(cfg.locateTarget == 16)
         {
            _loc1_ = BattleModelManager.getIns().getManByDirDist(this.man,[]);
            if(_loc1_.length > 0)
            {
               _loc13_ = _loc1_[_loc1_.length - 1];
               _loc7_ = _loc13_.position.clone();
               _loc7_ = getByLocateCenter(_loc7_,_loc13_,cfg.locateCenter);
            }
         }
         else if(cfg.locateTarget == 20)
         {
            if(this.man.direction == 1)
            {
               _loc7_ = new Vector2D(this.man.screenRange.x,this.man.position.y);
            }
            else if(this.man.direction == -1)
            {
               _loc7_ = new Vector2D(this.man.screenRange.x + this.man.screenRange.width,this.man.position.y);
            }
         }
         else if(cfg.locateTarget == 21)
         {
            _loc15_ = BattleModelManager.getIns().viewPort.x;
            _loc7_ = new Vector2D(_loc15_,this.man.position.y);
         }
         else if(cfg.locateTarget == 22)
         {
            _loc15_ = BattleModelManager.getIns().viewPort.x + 940;
            _loc7_ = new Vector2D(_loc15_,this.man.position.y);
         }
         else if(cfg.locateTarget == 23)
         {
            _loc14_ = new Point(940 / 2,590 / 2);
            _loc6_ = BattleMap.Ins.globalToLocal(_loc14_);
            _loc7_ = new Vector2D(_loc6_.x,_loc6_.y);
         }
         else if(cfg.locateTarget == 24)
         {
            _loc14_ = new Point(this.man.screenRange.x,this.man.screenRange.y);
            _loc7_ = new Vector2D(_loc14_.x,_loc14_.y);
            if(this.cfg.targetFixedPos && this.cfg.targetFixedPos.length > 0)
            {
               _loc7_.x += int(this.cfg.targetFixedPos[0]);
               _loc7_.y += int(this.cfg.targetFixedPos[1]);
            }
         }
         else if(cfg.locateTarget == 25)
         {
            _loc9_ = this.man.getTargetNoHidePos();
            _loc7_ = new Vector2D(_loc9_.x,0);
         }
         else if(cfg.locateTarget == 251)
         {
            _loc9_ = this.man.getTargetNoHidePos();
            _loc7_ = new Vector2D(0,_loc9_.y);
         }
         else if(cfg.locateTarget == 26)
         {
            _loc9_ = this.man.getTargetNoHidePos();
            _loc7_.x = _loc9_.x;
            _loc7_.y = this.man.position.y;
         }
         else if(this.cfg.locateTarget == 27)
         {
            _loc10_ = this.cfg.cfg.posArr || [];
            if(_loc10_.length > 1)
            {
               _loc11_ = BattleModelManager.getIns().getRandom() * (_loc10_.length / 2);
               _loc7_.x += _loc10_[_loc11_ * 2];
               _loc7_.y += _loc10_[_loc11_ * 2 + 1];
            }
         }
         else if(this.cfg.locateTarget == 28)
         {
            _loc7_ = this.man.position.clone();
            _loc7_.x = _loc7_.x + this.cfg.targetFixedPos[0] * this.man.direction;
            _loc7_.y += int(this.cfg.targetFixedPos[1]);
         }
         else if(this.cfg.locateTarget == 281)
         {
            _loc7_ = this.man.position.clone();
            if(this.man && this.man.userVo && this.man.userVo.parent)
            {
               _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(this.man.userVo.parent.entitieId) as PlayerEntity;
               if(_loc2_)
               {
                  _loc7_.setXY(_loc2_.position.x,_loc2_.position.y);
                  currTarget = _loc2_;
               }
            }
            _loc7_.x += this.cfg.targetFixedPos[0] * this.man.direction;
            _loc7_.y += int(this.cfg.targetFixedPos[1]);
         }
         else if(this.cfg.locateTarget == 31)
         {
            _loc7_ = this.man.position.clone();
            _loc7_.x = _loc7_.x + this.cfg.targetFixedPos[0] * this.man.direction;
            _loc7_.y += int(this.cfg.targetFixedPos[1]);
            _loc14_ = new Point(940 / 2,590 / 2);
            _loc6_ = BattleMap.Ins.globalToLocal(_loc14_);
            if(_loc7_.x < _loc6_.x - 940 / 2)
            {
               _loc7_.x = _loc6_.x - 940 / 2;
            }
            else if(_loc7_.x >= _loc6_.x + 940 / 2)
            {
               _loc7_.x = _loc6_.x + 940 / 2;
            }
         }
         else if(this.cfg.locateTarget == 32)
         {
            _loc7_ = this.man.position.clone();
            _loc10_ = this.cfg.cfg.posArr || [];
            if(_loc10_.length > 1)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc10_.length)
               {
                  if(_loc7_.x >= _loc10_[_loc8_] && _loc7_.x <= _loc10_[_loc8_ + 1])
                  {
                     _loc7_.x = _loc10_[_loc8_ + 2];
                     _loc7_.y = _loc10_[_loc8_ + 3];
                     break;
                  }
                  _loc8_ += 2;
               }
            }
         }
         else if(this.cfg.locateTarget == 34)
         {
            _loc7_ = this.man.position.clone();
            _loc7_.x = _loc7_.x + this.cfg.x;
            _loc7_.y = this.cfg.y;
         }
         else if(this.cfg.locateTarget == 341)
         {
            _loc7_ = this.man.position.clone();
            _loc7_.x = _loc7_.x + this.cfg.targetFixedPos[0] * this.man.direction;
            _loc7_.y = this.cfg.targetFixedPos[1];
         }
         else if(this.cfg.locateTarget == 35)
         {
            _loc7_ = this.man.position.clone();
            _loc1_ = BattleModelManager.getIns().getManByDirDistY(this.man,[]);
            if(_loc1_.length > 0)
            {
               _loc7_.y = _loc1_[0].position.y;
            }
         }
         else if(this.cfg.locateTarget == 100)
         {
            _loc7_ = this.man.getLocateTargetPosition();
            _loc7_ = this.man.getLocateTargetPosition2(_loc7_,skillParam);
         }
         if(this.cfg.limitInScreen)
         {
            _loc4_ = BattleModelManager.getIns().viewPort.x + 100;
            _loc5_ = BattleModelManager.getIns().viewPort.x + 940 - 100;
            if(_loc7_.x <= _loc4_)
            {
               _loc7_.x = _loc4_;
            }
            else if(_loc7_.x >= _loc5_)
            {
               _loc7_.x = _loc5_;
            }
            if(_loc7_.y <= BattleModelManager.getIns().viewPort.y + 100)
            {
               _loc7_.y = BattleModelManager.getIns().viewPort.y + 100;
            }
            else if(_loc7_.y >= BattleModelManager.getIns().viewPort.y + BattleModelManager.getIns().viewPort.height - 100)
            {
               _loc7_.y = BattleModelManager.getIns().viewPort.y + BattleModelManager.getIns().viewPort.height - 100;
            }
         }
         this.currTarget = _loc13_;
         return _loc7_;
      }
      
      public function getByLocateCenter(param1:Vector2D, param2:PlayerEntity, param3:Boolean) : Vector2D
      {
         if(param3)
         {
            if(param2 && RoleConfigVO(param2.manConfigVo).locateCenter)
            {
               param1.x += param2.direction * RoleConfigVO(param2.manConfigVo).locateCenter.x;
               param1.y += RoleConfigVO(param2.manConfigVo).locateCenter.y;
            }
         }
         return param1;
      }
      
      public function rePosByLocateCenter(param1:Vector2D, param2:PlayerEntity) : void
      {
         if(param2 && RoleConfigVO(param2.manConfigVo).locateCenter)
         {
            param1.x += param2.direction * RoleConfigVO(param2.manConfigVo).locateCenter.x;
            param1.y += RoleConfigVO(param2.manConfigVo).locateCenter.y;
         }
      }
      
      public function rePosByTargetCenter(param1:Vector2D, param2:PlayerEntity) : void
      {
         if(param2 && RoleConfigVO(param2.manConfigVo).targetCenter)
         {
            param1.y -= param2.nowAnimation.height / 2;
            param1.x += param2.direction * RoleConfigVO(param2.manConfigVo).targetCenter.x;
            param1.y -= RoleConfigVO(param2.manConfigVo).targetCenter.y;
         }
      }
      
      public function forward(param1:int) : void
      {
         this._forwardFrame = param1;
      }
      
      protected function onForwardFrame(param1:Number) : void
      {
      }
   }
}

