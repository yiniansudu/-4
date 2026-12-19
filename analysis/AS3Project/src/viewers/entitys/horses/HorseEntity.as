package viewers.entitys.horses
{
   import com.game.engine.character.ActionState;
   import com.game.engine.character.CollideBoxAssetsManager;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.ManType;
   import models.managers.DragonResourceManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.RecordNewManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.managers.UserModelManager;
   import models.managers.WingResourceManager;
   import models.vo.BodyUserData;
   import models.vo.HorseBattleConfigVO;
   import models.vo.HorseConfigVO;
   import models.vo.HorseSoulSkillVO;
   import models.vo.HorseVO;
   import models.vo.ManConfigVO;
   import models.vo.ResourceVO;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import utils.Debug;
   import viewers.component.AnimationMovieclip;
   import viewers.component.WearComponent;
   import viewers.entitys.man.RoleEntity;
   
   public class HorseEntity extends RoleEntity
   {
      
      private var _itemId:int;
      
      private var rvo:ResourceVO;
      
      private var _at:AssetItem;
      
      private var _whoOnUvo:UserVO;
      
      protected var horsevo:HorseVO;
      
      private var ride_getupMc:MovieClip;
      
      private var manAssetItem:AssetItem;
      
      protected var assetItem:AssetItem;
      
      private var _rideMcs:Object = {};
      
      private var tipmc:AnimationMovieclip;
      
      private var bp:*;
      
      private var cd:Number;
      
      private var _rideArmature:Armature;
      
      private var _wearc:WearComponent;
      
      private var _guide:String = "newGuide2";
      
      private var holdCb:*;
      
      public function HorseEntity()
      {
         super();
      }
      
      override public function draw() : void
      {
         super.draw();
         if(this.properties.properties.hasOwnProperty("visible") && this.properties.properties.visible == "0")
         {
            _display.visible = false;
         }
         _itemId = this.properties.properties.manId;
         _manConfigVo = ManModelManager.getIns().getManById(_itemId,ManType.HORSE);
         _itemId = HorseBattleConfigVO(_manConfigVo).horseId;
         horsevo = new HorseVO();
         horsevo.buildFromObject(_manConfigVo);
         horsevo.enterState = -1;
         horsevo.entitieId = UserVO.EID;
         var _loc1_:RoleConfigVO = ManModelManager.getIns().getManById(HorseBattleConfigVO(_manConfigVo).horseId,ManType.HORSE);
         if(_loc1_)
         {
            _loc1_ = _loc1_.clone();
         }
         horsevo.configVo = _loc1_;
         horsevo.type = ManType.HORSE;
         horsevo.charID = horsevo.configVo.id;
         horsevo.canNotAddExp = true;
         this.setUserVo(horsevo,_manConfigVo);
         getRes();
         loadNormal();
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         var _loc3_:int = 0;
         super.setUserVo(param1,param2);
         horsevo = param1 as HorseVO;
         if(this.horsevo.parent)
         {
            _loc3_ = this.horsevo.parent.configVo.resourcesId;
            rvo = ResourceManager.getIns().getResourcesByID(_loc3_);
            _normalUrl = rvo.getManNormalURL();
            manAssetItem = AssetManager.getIns().getAsset(_normalUrl);
         }
         this.cd = GameFrame.time;
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         super.onUpdateAnimationAfter();
         getRideTextureByActionState(_actionState);
      }
      
      private function getRideTextureByActionState(param1:int) : void
      {
         var _loc12_:MovieClip = null;
         var _loc11_:Armature = null;
         var _loc6_:Bone = null;
         var _loc14_:int = 0;
         var _loc5_:UserVO = null;
         var _loc15_:String = null;
         var _loc13_:Bone = null;
         var _loc9_:Class = null;
         var _loc8_:int = 0;
         var _loc16_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc7_:String = ActionState.getName(param1);
         if(param1 == ActionState.SLEEP)
         {
            return;
         }
         var _loc4_:Dictionary = ManResourceManager.getIns().getResourceByManId(this.horsevo.parent.charID);
         var _loc2_:Vector.<Texture> = _loc4_["ac"]["ride"];
         _loc12_ = this._rideMcs["ride_" + _loc7_];
         var _loc10_:* = ManResourceManager.getIns().getRideByCharId(this.horsevo.parent.entitieId,manAssetItem,_loc7_,this.horsevo.parent);
         if(!_loc10_)
         {
            if(!this._rideArmature)
            {
               this._wearc = WearComponent.getComponent();
               _loc11_ = ManResourceManager.getIns().getRideByCharIdDragon(_loc4_.armature,this.horsevo.parent,_wearc);
               this._rideArmature = _loc11_;
               _loc6_ = _loc11_.getBone("cb");
               if(_loc6_)
               {
                  holdCb = _loc6_.display;
               }
            }
            else
            {
               ManResourceManager.getIns().wear(this._rideArmature,this.horsevo.parent.equipments,this.horsevo.parent,null,this._wearc);
            }
            _loc10_ = this._rideArmature.display;
         }
         if(!_wingEntity)
         {
            _loc5_ = this.horsevo.parent;
            if(_loc5_.hasWing())
            {
               _loc14_ = _loc5_.hasWing().resourceId;
            }
            if(_loc5_)
            {
               _loc15_ = "";
               if(UserModelManager.isProfession2(_loc5_.charID))
               {
                  _loc15_ = "Two";
               }
               if(_loc5_.equipments["wardRobeWing" + _loc15_] && _loc5_.equipments["wardRobeWing" + _loc15_] > 0)
               {
                  _loc14_ = int(_loc5_.equipments["wardRobeWing" + _loc15_]);
                  _loc14_ = ItemVoManager.getIns().getWingFacadeVoById(_loc14_).resourceId;
               }
               if(RecordNewManager.getIns().showWing == 1)
               {
                  _loc14_ = 0;
               }
               if(_loc14_ > 0)
               {
                  _wingEntity = WingResourceManager.getIns().getWing(_loc14_,this.horsevo.parent.charID);
                  if(holdCb)
                  {
                     holdCb.removeChildren();
                     holdCb.addChildAt(_wingEntity.display,0);
                  }
                  else
                  {
                     _loc10_.addChildAt(_wingEntity.display,0);
                  }
               }
            }
         }
         if(_loc10_)
         {
            this.bp = _loc10_;
         }
         if(this._armature)
         {
            _loc13_ = this._armature.getBone("ride");
            if(!_loc13_)
            {
               throw new Error("放人物的图层找不到,图层名为：图层 29");
            }
            _loc13_.slot.display = this.bp;
         }
         else
         {
            if(!_loc12_)
            {
               try
               {
                  _loc9_ = assetItem.loaderInfo.applicationDomain.getDefinition("ride_" + _loc7_) as Class;
               }
               catch(error:Error)
               {
                  SimpleTextLog.getIns().log(error.message);
                  return;
               }
               _loc12_ = new _loc9_();
               _loc12_.mouseChildren = _loc12_.mouseEnabled = false;
               _loc12_.cacheAsBitmap = true;
               this._rideMcs["ride_" + _loc7_] = _loc12_;
            }
            _loc8_ = 0;
            while(_loc8_ < _loc12_.totalFrames)
            {
               _loc12_.gotoAndStop(_loc8_);
               _loc16_ = 0;
               while(_loc16_ < _loc12_.numChildren)
               {
                  _loc3_ = _loc12_.getChildAt(_loc16_) as MovieClip;
                  if(_loc3_.numChildren > 0)
                  {
                     _loc3_.removeChildAt(_loc16_);
                  }
                  _loc3_.addChild(this.bp);
                  _loc16_++;
               }
               _loc8_++;
            }
            _loc12_.gotoAndPlay(1);
            if(HorseConfigVO(_manConfigVo).behind == 1)
            {
               _nowAnimation.addChildAt(_loc12_,0);
            }
            else
            {
               _nowAnimation.addChild(_loc12_);
            }
         }
      }
      
      override public function updateWing() : void
      {
         super.updateWing();
         var _loc2_:String = ActionState.getName(_actionState);
         var _loc1_:int = 1;
         if(this._rideMcs["ride_" + _loc2_])
         {
            _loc1_ = int(this._rideMcs["ride_" + _loc2_].currentFrame);
         }
         getRideTextureByActionState(_actionState);
         if(this._rideMcs["ride_" + _loc2_])
         {
            this._rideMcs["ride_" + _loc2_].gotoAndStop(_loc1_);
         }
      }
      
      override protected function getWingTexture(param1:int, param2:Sprite) : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(horsevo.canUse == false)
         {
            SimpleTextLog.getIns().log(horsevo.configVo.name + " 疲劳了！");
            exitHorse();
            return;
         }
         super.advanceTime(param1);
      }
      
      override protected function getRes() : void
      {
         var _loc1_:int = _manConfigVo.resourcesId;
         rvo = ResourceManager.getIns().getResourcesByID(_loc1_);
         _normalUrl = rvo.getManNormalURL();
         this.resourceVo = rvo;
      }
      
      override protected function loadNormal() : void
      {
         super.loadNormal();
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         var _loc2_:String = null;
         if(this.deleted)
         {
            return;
         }
         _at = param1;
         assetItem = _at;
         Debug.log("onNormalLoadedAfter",this.resourceVo.resourceType);
         if(this.resourceVo.resourceType == 12)
         {
            _loc2_ = resourceVo.getManBattleURL();
            Debug.log("DragonResourceManager.getIns().getRes(burl)",DragonResourceManager.getIns().getFactory(_loc2_));
            if(!DragonResourceManager.getIns().getFactory(_loc2_))
            {
               AssetManager.getIns().loadAsset(_loc2_,"bytes",onBattlelLoadComplete);
            }
            else
            {
               onNormalTextureReady();
            }
         }
         else
         {
            onNormalTextureReady();
         }
      }
      
      private function onBattlelLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         DragonResourceManager.getIns().buildRes(_loc2_.url,_loc2_.data,this.onFacComplete);
      }
      
      private function onFacComplete(param1:Event) : void
      {
         var _loc3_:String = resourceVo.getManBattleURL();
         var _loc2_:Boolean = DragonResourceManager.getIns().getFactoryReady(_loc3_);
         if(_loc2_)
         {
            onNormalTextureReady();
         }
      }
      
      override public function handOnItem(param1:InteractionCallback) : void
      {
         var _loc2_:BodyUserData = param1.int1.userData.data;
         _whoOnUvo = _loc2_.entity.userVo;
         if(_whoOnUvo && _whoOnUvo.canNotEnterHore)
         {
            SimpleTextLog.getIns().log2("不能上坐骑哦");
            return;
         }
         ApplicationFacade.getInstance().sendNotification("cmdRoleEnterHorse",{
            "oldEntity":_loc2_.entity,
            "newEntity":this
         });
         destory();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Array = null;
         var _loc4_:String = null;
         var _loc3_:Armature = null;
         if(_assetDict)
         {
            _loc1_ = this.horsevo.parent.charID;
            _loc2_ = this.horsevo.parent.configVo.resourcesId;
            rvo = ResourceManager.getIns().getResourcesByID(_loc2_);
            _normalUrl = rvo.getManNormalURL();
            manAssetItem = AssetManager.getIns().getAsset(_normalUrl);
            getRes();
            assetItem = AssetManager.getIns().getAsset(_normalUrl);
            _loc5_ = assetItem.classLink.concat();
            toGetup();
            return;
         }
         Debug.log("onNormalTextureReady");
         if(_itemId == 0)
         {
            _itemId = this.userVo.charID;
         }
         ManResourceManager.getIns().buildResourceByMan(_itemId,_at,true);
         CollideBoxAssetsManager.getIns().initHitBox(_at.loaderInfo,rvo.getManNormalURL());
         _assetDict = ManResourceManager.getIns().getResourceByManId(_itemId);
         if(this is RoleEntity && this.assetDict && this.assetDict["armature"])
         {
            _loc4_ = this.assetDict["armature"];
            _loc3_ = DragonResourceManager.getIns().getArmature(_loc4_);
            this._armature = _loc3_;
         }
         if(this.properties)
         {
            toSleep();
            if(this.properties && this.properties.properties.hasOwnProperty("scaleX"))
            {
               updateDirection(this.properties.properties.scaleX);
            }
         }
         else
         {
            _actionState = 0;
            buildIdle();
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
         if(_actionState == ActionState.GET_UP)
         {
         }
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         if(!canManipulate)
         {
            if(getIsFlyEnity())
            {
               if(!getIsAttacking())
               {
                  param1.x = param1.y = 0;
               }
            }
         }
         super.updateBodyVelocity(param1);
      }
      
      private function getIsFlyEnity() : Boolean
      {
         return userVo.configVo.getMoveType() == 2;
      }
      
      override protected function gotoJump() : void
      {
         if(getIsFlyEnity())
         {
            _isJump = _isJump2 = _isJump3 = false;
            return;
         }
         super.gotoJump();
      }
      
      public function exitHorse() : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdRoleExitHorse",{"oldEntity":this});
         destory();
      }
      
      protected function devHorseCanAttack2(param1:int = 41) : Boolean
      {
         if(param1 > 41)
         {
            return false;
         }
         return true;
      }
      
      override public function attack(param1:int = 41) : void
      {
         if(!devHorseCanAttack2(param1))
         {
            return;
         }
         super.attack(param1);
      }
      
      override protected function updateKeyVelocity(param1:Vec2) : void
      {
         if(cankey())
         {
            super.updateKeyVelocity(param1);
         }
      }
      
      protected function cankey() : Boolean
      {
         if(_actionState == 41 || _actionState == 42 || _actionState == 43 || _actionState == 44 || _actionState == 45 || _actionState == 72 || _actionState == 73 || _actionState == 74 || _actionState == 75)
         {
            return false;
         }
         return true;
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         if(deleted)
         {
            return;
         }
         if(_actionState == ActionState.GET_UP)
         {
            return;
         }
         super.onKeyDown(param1);
         if(getIsFlyEnity() && param1 == 75)
         {
         }
      }
      
      override protected function getCdOk(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc5_:int = 0;
         var _loc3_:String = ActionState.getName(param1);
         var _loc4_:SkillConfigVO = _manConfigVo.skills[_loc3_];
         if(_loc4_)
         {
            _loc5_ = _loc4_.nowCD;
            _loc2_ = _loc5_ <= 0;
         }
         return _loc2_;
      }
      
      override protected function toSkill(param1:int) : void
      {
         var _loc2_:String = ActionState.getName(param1);
         if(manConfigVo.skills[_loc2_] == null)
         {
            return;
         }
         super.toSkill(param1);
      }
      
      private function ttt() : void
      {
         exitHorse();
      }
      
      override public function skill(param1:int) : void
      {
         super.skill(param1);
      }
      
      override protected function toJumpAttack() : void
      {
         super.toJumpAttack();
      }
      
      override protected function run() : void
      {
         if(_actionState == 46)
         {
         }
         if(_actionState != 2)
         {
            _actionState = 2;
            updateAnimation();
         }
      }
      
      private function toSleep() : void
      {
         sleep();
         var _loc1_:Class = AssetManager.getIns().getClass("mission",_guide);
         tipmc = new AnimationMovieclip(_loc1_,true);
         tipmc.y -= 200;
         tipmc.scaleX = _nowAnimation.scaleX;
         _display.addChild(tipmc);
      }
      
      private function sleep() : void
      {
         _actionState = ActionState.SLEEP;
         updateAnimation();
      }
      
      private function toGetup() : void
      {
         getup();
         if(tipmc && display.contains(tipmc))
         {
            display.removeChild(tipmc);
         }
         tipmc = null;
      }
      
      protected function getup() : void
      {
         _actionState = ActionState.GET_UP;
         updateAnimation();
         _nowAnimation.loop = false;
      }
      
      override public function createBodyAtInit() : Boolean
      {
         return this.properties.properties.createBodyAtInit == 1;
      }
      
      override public function getType() : String
      {
         return ManType.HORSE;
      }
      
      override protected function die() : void
      {
      }
      
      override public function updateFashion() : void
      {
         ManResourceManager.getIns().getRideByCharId(this.horsevo.parent.entitieId,manAssetItem,null,this.horsevo.parent);
      }
      
      override public function destory() : void
      {
         super.destory();
         for each(var _loc1_:MovieClip in this._rideMcs)
         {
            if(_loc1_)
            {
               _loc1_.stop();
               if(_loc1_.parent && _loc1_.parent.contains(_loc1_))
               {
                  _loc1_.parent.removeChild(_loc1_);
               }
            }
         }
         this._rideMcs = null;
         if(this.bp)
         {
            bp.x = bp.y = 0;
         }
         horsevo.setHorseSoulSkillVO(null);
         if(this._wearc)
         {
            this._wearc.destroy();
            this._wearc = null;
         }
         if(this._rideArmature)
         {
            this._rideArmature.dispose();
            this._rideArmature = null;
         }
      }
      
      public function roleExit() : void
      {
         var _loc1_:int = 0;
         var _loc2_:String = null;
         if(GameFrame.time - this.cd > 2000)
         {
            this.horsevo.fatigue = this.horsevo.fatigueMax;
         }
         else
         {
            _loc1_ = Math.ceil((2000 - (GameFrame.time - this.cd)) / 1000);
            _loc2_ = _loc1_ + "秒内不能收起坐骑";
            CreateComponent.createAutoWarnBar(_loc2_,1);
         }
      }
      
      override protected function toWuShuan() : void
      {
         var _loc1_:int = 0;
         var _loc4_:SkillConfigVO = null;
         var _loc3_:Class = null;
         var _loc2_:AnimationMovieclip = null;
         if(!this.horsevo.hosrseInfo)
         {
            return;
         }
         var _loc5_:Object = this.horsevo.hosrseInfo.horseItemVo.getWSSkill();
         if(_loc5_ && !this.userVo.isWuShuan)
         {
            _loc1_ = int(_loc5_.skillId);
            if(userVo.xp >= CommonConfig.xpMax || false && GameData.uid == 100)
            {
               _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc1_).clone();
               this.releaseSkc(_loc4_);
               this.userVo.isWuShuan = true;
               this.userVo.wuShuanTime = 15000;
               ApplicationFacade.getInstance().sendNotification("NF_PLAY_WU_SHUAN",this.userVo);
               this.userVo.xp = 0;
               horsevo.setHorseSoulSkillVO(new HorseSoulSkillVO(this,_loc5_.attributV_1));
               _loc3_ = AssetManager.getIns().getClass("mission","releaseWS");
               _loc2_ = new AnimationMovieclip(_loc3_,false);
               _loc2_.scaleX = _loc2_.scaleY = 1.5;
               this.display.addChild(_loc2_);
               this.onC2();
            }
         }
      }
      
      public function setWalkRunAccelerationMax(param1:Number) : void
      {
         this._walkX_accelerationMax += _walkX_accelerationMax * param1;
         this._walkY_accelerationMax += _walkX_accelerationMax * param1;
         this._run_accelerationMax += _run_accelerationMax * param1;
      }
      
      public function newGuide2(param1:String) : void
      {
         var _loc2_:Class = null;
         _guide = param1;
         if(tipmc && display.contains(tipmc))
         {
            display.removeChild(tipmc);
            _loc2_ = AssetManager.getIns().getClass("mission",_guide);
            tipmc = new AnimationMovieclip(_loc2_,true);
            tipmc.y -= 200;
            tipmc.scaleX = 1;
            _display.addChild(tipmc);
         }
      }
   }
}

