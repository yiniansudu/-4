package viewers.entitys.man.enemys
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.MathUtil;
   import com.game.utils.Vector2D;
   import dragonBones.Bone;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class E4210 extends MonsterEntity
   {
      
      private var _delay:DelayedCall;
      
      private var ef_hurtStandBones:Vector.<Bone> = new Vector.<Bone>();
      
      protected var mid:int;
      
      protected var _isStun:Boolean;
      
      private var reHpDelayTime:Number;
      
      private var respawnTime:Number;
      
      private var skill5Cfg:Object;
      
      private var url:String;
      
      private var _pv:Array = [];
      
      public function E4210()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.mid = this.userVo.configVo.param2.mid || 0;
            this.skill5Cfg;
         }
         if(this.mid == 0)
         {
            this.mid = 4211;
         }
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:Bone = null;
         super.onNormalTextureReady();
         if(this._armature)
         {
            if(this._armature)
            {
               _loc1_ = ["ef_hurtStand","ef_hurtStand1","ef_hurtStand2","ef_hurtStand3","ef_hurtStand4"];
               _loc5_ = 0;
               while(_loc5_ < _loc1_.length)
               {
                  _loc3_ = this._armature.getBone(_loc1_[_loc5_]);
                  if(_loc3_)
                  {
                     _loc3_.visible = false;
                     ef_hurtStandBones.push(_loc3_);
                  }
                  _loc5_++;
               }
            }
         }
         var _loc2_:int = _manConfigVo.resourcesId;
         var _loc4_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         url = _loc4_.getManNormalURL();
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Bone = null;
         super.addHurtEffect(param1);
         if(_delay)
         {
            GameFrame.juggler.remove(_delay);
         }
         this._delay = GameFrame.juggler.delayCall(hideef_hurtStandBone,99);
         _loc3_ = 0;
         while(_loc3_ < ef_hurtStandBones.length)
         {
            _loc2_ = ef_hurtStandBones[_loc3_];
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
      }
      
      private function hideef_hurtStandBone() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Bone = null;
         _loc2_ = 0;
         while(_loc2_ < ef_hurtStandBones.length)
         {
            _loc1_ = ef_hurtStandBones[_loc2_];
            if(_loc1_)
            {
               _loc1_.visible = false;
            }
            _loc2_++;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:RoleEntity = null;
         super.advanceTime(param1);
         if(this.reHpDelayTime > 0)
         {
            this.reHpDelayTime -= param1;
            if(this.reHpDelayTime <= 0)
            {
               this.reHpDelayTime = 0;
               _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(this.mid) as RoleEntity;
               if(_loc2_ && !_loc2_.userVo.otherData.logic.isStun)
               {
                  this._armature.animation.gotoAndPlay("respawn");
                  this.respawnTime = this._armature.armatureData.getAnimationData("respawn").duration;
                  this.userVo.otherData.logic.isStun = false;
               }
            }
            this.userVo.otherData.logic.time = this.reHpDelayTime;
         }
         if(this.respawnTime > 0)
         {
            this.respawnTime -= param1;
            if(this.respawnTime <= 0)
            {
               this.isHide = false;
               this.userVo.canNotAddBuff = false;
               this.userVo.isWuDi = false;
               this.userVo.enabled = true;
               this.userVo.updateHP(this.userVo.hpMax * this.userVo.otherData.logic.reHpRatio,true);
               ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
               _actionState = 0;
               toIdle();
               this._isStun = false;
            }
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         if(this._isStun)
         {
            return;
         }
         if(!this.skill5Cfg && this.userVo.otherData)
         {
            this.skill5Cfg = this.userVo.otherData.skill5Cfg;
         }
         super.toAttack(param1);
      }
      
      override protected function skill5() : void
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:Array = null;
         var _loc2_:Array = null;
         var _loc16_:int = 0;
         var _loc15_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Object = null;
         var _loc10_:Vector2D = null;
         var _loc13_:SkillConfigVO = null;
         var _loc11_:Vector2D = null;
         super.skill5();
         var _loc12_:Object = this.skill5Cfg.randomLogic[this.userVo.configVo.id];
         var _loc3_:Array = _loc12_.arr.concat();
         MathUtil.randArr(_loc3_);
         _loc3_.length = _loc12_.num;
         var _loc14_:Object = JSON.parse(JSON.stringify(this.skill5Cfg.points));
         _loc8_ = 0;
         while(_loc8_ < _loc14_.length)
         {
            MathUtil.randArr(_loc14_[_loc8_].end);
            _loc8_++;
         }
         var _loc1_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc14_.length)
            {
               _loc9_ = _loc14_[_loc7_].start;
               _loc2_ = _loc14_[_loc7_].end;
               _loc16_ = 0;
               while(_loc16_ < _loc9_.length)
               {
                  if(_loc9_[_loc16_].name == _loc3_[_loc6_])
                  {
                     _loc1_.push([_loc9_[_loc16_],_loc2_.shift()]);
                     break;
                  }
                  _loc16_++;
               }
               _loc7_++;
            }
            _loc6_++;
         }
         _loc15_ = 0;
         while(_loc15_ < _loc1_.length)
         {
            _loc5_ = _loc1_[_loc15_][0];
            _loc4_ = _loc1_[_loc15_][1];
            _loc10_ = getV(_loc4_.x - _loc5_.x,_loc4_.y - _loc5_.y);
            _loc10_.normalize();
            _loc13_ = this._skillConfigVo5.clone();
            _loc13_.shootSpeedX = _loc10_.x * 0;
            _loc13_.shootSpeedY = _loc10_.y * 0;
            _loc13_.arrow = 1;
            _loc13_.shootFrame = -1;
            _loc11_ = getV(_loc5_.x,_loc5_.y);
            _loc13_.param = getparam(null,_loc10_.angle2);
            releaseSkc(_loc13_,true,_loc11_.clone());
            _pv.push(_loc11_);
            _pv.push(_loc10_);
            _loc15_++;
         }
      }
      
      private function getparam(param1:Object, param2:int) : String
      {
         return JSON.stringify([{
            "x":0,
            "y":0,
            "shootFrame":1,
            "shootTime":2310,
            "collideWallBomb":0,
            "type":"bulletAngle",
            "shootSpeedX":0,
            "assetLink":["effect5_1"],
            "arrow":1,
            "alone":1,
            "dir":1,
            "angle":param2,
            "layerIndex":20
         }]);
      }
      
      private function getV(param1:Number, param2:Number) : Vector2D
      {
         var _loc3_:Vector2D = null;
         if(_pv.length > 0)
         {
            _loc3_ = _pv.shift();
            _loc3_.setXY(param1,param2);
         }
         else
         {
            _loc3_ = new Vector2D(param1,param2);
         }
         return _loc3_;
      }
      
      override public function setToDie() : void
      {
         var _loc4_:Object = null;
         var _loc1_:Vector.<ICollide> = undefined;
         var _loc5_:int = 0;
         var _loc3_:RoleEntity = null;
         var _loc2_:RoleEntity = BattleModelManager.getIns().getPlayerByEntityChar(this.mid) as RoleEntity;
         if(_loc2_ && !_loc2_.userVo.isDie)
         {
            this.userVo.isDie = false;
            this.isHide = true;
            this.userVo.canNotAddBuff = true;
            this.userVo.isWuDi = true;
            this.userVo.setHP(1);
            clearStiff();
            toIdle();
            _isAttack = false;
            this._isStun = true;
            this._armature.animation.gotoAndPlay("stun");
            _loc4_ = this.userVo.otherData.logic;
            this.reHpDelayTime = _loc4_.reHpDelayTime;
            _loc4_.isStun = true;
            _loc4_.time = this.reHpDelayTime;
            this.userVo.enabled = false;
            if(this.userVo.campId == 2)
            {
               _loc1_ = BattleModelManager.getIns().getCamp2();
            }
            else
            {
               _loc1_ = BattleModelManager.getIns().getCamp1();
            }
            _loc5_ = 0;
            while(_loc5_ < _loc1_.length)
            {
               _loc3_ = _loc1_[_loc5_] as RoleEntity;
               if(_loc3_ is E3027)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc3_.Id,true);
               }
               _loc5_++;
            }
         }
         else
         {
            super.setToDie();
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_pv)
         {
            _pv.length = 0;
         }
      }
   }
}

