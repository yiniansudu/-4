package viewers.component
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetItem;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.DragonResourceManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.managers.SkillModelManager;
   import models.managers.UserModelManager;
   import models.vo.BodyUserData;
   import models.vo.DungeonItemVO;
   import models.vo.ResourceVO;
   import models.vo.SkillConfigVO;
   import modules.skywars.RigidBody;
   import nape.callbacks.CbType;
   import nape.callbacks.InteractionCallback;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import utils.CBTypes;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class Trigger extends PlayerEntity
   {
      
      protected var rvo:ResourceVO;
      
      protected var _at:AssetItem;
      
      protected var _useMan:Boolean;
      
      protected var _nowMc:MovieClip;
      
      private var _itemVo:DungeonItemVO;
      
      private var _int:uint;
      
      protected var _standed:Boolean;
      
      private var _changed:Boolean;
      
      private var stageHeight:int = 590;
      
      public function Trigger()
      {
         _actionState = 1;
         super();
      }
      
      public function get itemVo() : DungeonItemVO
      {
         return _itemVo;
      }
      
      public function reDraw() : void
      {
         getRes();
         loadNormal();
      }
      
      override public function draw() : void
      {
         var _loc1_:int = int(this.properties.properties.itemId);
         if(this.properties.properties.hasOwnProperty("visible") && this.properties.properties.visible == "0")
         {
            _display.visible = false;
         }
         getRes();
         loadNormal();
      }
      
      override protected function getRes() : void
      {
         var _loc1_:int = int(this.properties.properties.itemId);
         _itemVo = ManModelManager.getIns().getItemById(_loc1_);
         if(!_itemVo)
         {
            return;
         }
         rvo = ResourceManager.getIns().getResourcesByID(_itemVo.resourcesId);
         _normalUrl = rvo.getItemURL();
         this.resourceVo = rvo;
      }
      
      override protected function loadNormal() : void
      {
         super.loadNormal();
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         _at = param1;
         if(_useMan)
         {
            super.onNormalLoadedAfter(param1);
            return;
         }
         stageHeight = 590;
         if(properties.properties.hasOwnProperty("stageHeight"))
         {
            stageHeight = properties.properties.stageHeight;
         }
         onNormalTextureReady();
      }
      
      override protected function onNormalTextureReady() : void
      {
         var _loc2_:String = null;
         var _loc1_:Armature = null;
         if(rvo && rvo.resourceType == 13 && this.assetDict && this.assetDict["armature"])
         {
            _loc2_ = this.assetDict["armature"];
            _loc1_ = DragonResourceManager.getIns().getArmature(_loc2_);
            this._armature = _loc1_;
         }
         if(deleted)
         {
            return;
         }
         if(_useMan)
         {
            super.onNormalTextureReady();
            return;
         }
         _assetDict = new Dictionary();
         buildIdle();
         if(_actionState != 1)
         {
            updateAnimation();
         }
      }
      
      override protected function buildIdle() : void
      {
         if(_useMan)
         {
            super.buildIdle();
            return;
         }
         if(_nowMc && _nowMc.parent && _nowMc.parent.contains(_nowMc))
         {
            _nowMc.parent.removeChild(_nowMc);
         }
         var _loc1_:Class = _at.loaderInfo.applicationDomain.getDefinition(ActionState.getName(1)) as Class;
         _nowMc = new _loc1_();
         _display.addChild(_nowMc);
         if(properties.properties.hasOwnProperty("scaleX"))
         {
            _nowMc.scaleX = properties.properties.scaleX;
            _direction = _nowMc.scaleX = properties.properties.scaleX;
         }
         _actionState = 1;
      }
      
      override public function createBodyAtInit() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Object = this.properties.properties;
         if(this.properties.properties.hasOwnProperty("createBodyAtInit"))
         {
            return this.properties.properties.createBodyAtInit == 1;
         }
         return true;
      }
      
      override public function updateDirection(param1:int) : void
      {
         if(param1 == 0)
         {
            return;
         }
         if(_direction != param1)
         {
            _direction = param1;
         }
      }
      
      public function getCampId() : int
      {
         if(properties.properties.hasOwnProperty("campId"))
         {
            return properties.properties.campId;
         }
         return 0;
      }
      
      override public function getMoveType() : int
      {
         return 1;
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         super.handOnFloor(param1);
      }
      
      override protected function standInFloor(param1:Body, param2:Body) : void
      {
         var _loc3_:String = null;
         var _loc7_:Array = null;
         var _loc9_:CbType = null;
         var _loc5_:Boolean = false;
         var _loc6_:Entity = null;
         var _loc4_:Entity = null;
         var _loc8_:Boolean = false;
         super.standInFloor(param1,param2);
         if(properties.properties.hasOwnProperty("changeBodyAtStand"))
         {
            if(_changed)
            {
               return;
            }
            _loc3_ = properties.properties.changeBodyAtStand;
            _loc7_ = _loc3_.split("|");
            _loc5_ = false;
            if(_loc7_[0] == "role")
            {
               if(BodyUserData(param2.userData.data).entity.userVo.type == _loc7_[0] || BodyUserData(param2.userData.data).entity.userVo.type == ManType.HORSE)
               {
                  _loc5_ = true;
               }
            }
            if(BodyUserData(param2.userData.data).entity.userVo.type == _loc7_[0] || _loc5_)
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
               {
                  _loc6_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId);
                  _loc4_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId);
                  _loc8_ = true;
                  if(_loc6_ && _loc6_.isDie == false && _loc6_.deleted == false)
                  {
                     if(_loc6_.bodyPosition.y > this.bodyPosition.y)
                     {
                        _loc8_ = false;
                     }
                  }
                  if(_loc4_ && _loc4_.isDie == false && _loc4_.deleted == false)
                  {
                     if(_loc4_.bodyPosition.y > this.bodyPosition.y)
                     {
                        _loc8_ = false;
                     }
                  }
                  if(_loc8_)
                  {
                     BodyUserData(param1.userData.data).group = _loc7_[1];
                     param1.cbTypes.clear();
                     if(_loc7_[1] == "ground")
                     {
                        _loc9_ = CBTypes.groundType;
                        param1.cbTypes.add(_loc9_);
                        _changed = true;
                     }
                     if(properties.properties.hasOwnProperty("stageHeightChange"))
                     {
                        if(properties.properties.stageHeightChange == "1" && BattleModelManager.getIns().stagePort.height != stageHeight)
                        {
                           stopStageTimer();
                           _int = setInterval(ddd,33);
                           BattleModelManager.getIns().stagePort.height = param1.position.y + stageHeight / 2;
                        }
                     }
                     activeNames();
                  }
               }
               else
               {
                  BodyUserData(param1.userData.data).group = _loc7_[1];
                  param1.cbTypes.clear();
                  if(_loc7_[1] == "ground")
                  {
                     _loc9_ = CBTypes.groundType;
                     param1.cbTypes.add(_loc9_);
                     _changed = true;
                  }
                  if(properties.properties.hasOwnProperty("stageHeightChange"))
                  {
                     if(properties.properties.stageHeightChange == "1" && BattleModelManager.getIns().stagePort.height != stageHeight)
                     {
                        BattleModelManager.getIns().stagePort.height = param1.position.y + stageHeight / 2;
                        stopStageTimer();
                        _int = setInterval(ddd,33);
                     }
                  }
                  activeNames();
               }
            }
         }
         else if(properties.properties.hasOwnProperty("changeVisibleAtStand"))
         {
            if(BodyUserData(param2.userData.data).entity.userVo.type == "role" || BodyUserData(param2.userData.data).entity.userVo.type == ManType.HORSE)
            {
               this.display.visible = int(properties.properties.changeVisibleAtStand) == 1 ? true : false;
            }
            _standed = true;
         }
      }
      
      private function activeNames() : void
      {
         if(properties.properties.hasOwnProperty("activeNames"))
         {
            activeObj(properties.properties.activeNames.split(","),true);
         }
      }
      
      override public function handEndOnFloor(param1:InteractionCallback) : void
      {
         var _loc2_:Number = NaN;
         super.handEndOnFloor(param1);
         _standed = false;
         if(properties.properties.hasOwnProperty("changeVisibleAtStand"))
         {
            if(BodyUserData(param1.int1.castBody.userData.data).entity.userVo.type == "role" || BodyUserData(param1.int1.castBody.userData.data).entity.userVo.type == ManType.HORSE)
            {
               try
               {
                  _loc2_ = 100;
                  if(properties.properties.hasOwnProperty("changeVisible0AfterTime"))
                  {
                     _loc2_ = Number(properties.properties.changeVisible0AfterTime);
                  }
                  GameFrame.juggler.delayCall(hhide,_loc2_);
               }
               catch(error:Error)
               {
               }
            }
         }
      }
      
      private function hhide() : void
      {
         try
         {
            if(_standed == false)
            {
               this.display.visible = int(properties.properties.changeVisibleAtStand) == 1 ? false : true;
            }
         }
         catch(error:Error)
         {
         }
      }
      
      private function stopStageTimer() : void
      {
         if(_int)
         {
            clearInterval(_int);
            _int = 0;
         }
      }

      private function ddd() : void
      {
         if(deleted || isDie)
         {
            stopStageTimer();
            return;
         }
         if(BattleModelManager.getIns().stagePort)
         {
            BattleModelManager.getIns().stagePort.height = BattleModelManager.getIns().stagePort.height - 10;
            if(BattleModelManager.getIns().stagePort.height <= stageHeight)
            {
               BattleModelManager.getIns().stagePort.height = stageHeight;
               stopStageTimer();
            }
         }
      }
      
      override public function destory() : void
      {
         stopStageTimer();
         super.destory();
      }
      
      override public function trigger(param1:Entity) : void
      {
         super.trigger(param1);
         if(this.properties.properties.hasOwnProperty("onTriggerToDelete"))
         {
            if(this.properties.properties.onTriggerToDelete == 1)
            {
               BattleModelManager.getIns().removeEntityByUid(this.Id,true);
            }
         }
         if(this.properties.properties.hasOwnProperty("triggerIn"))
         {
            _actionState = ActionState.getStateByName(this.properties.properties.triggerIn);
            updateAnimation();
         }
         if(this.properties.properties.hasOwnProperty("triggerAfterVisible") && this.properties.properties.triggerAfterVisible == "1")
         {
            this.display.visible = true;
         }
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
         if(this.properties.properties.hasOwnProperty("triggerOut"))
         {
            _actionState = ActionState.getStateByName(this.properties.properties.triggerOut);
            updateAnimation();
         }
      }
      
      override public function ChangeByTriggerAfter(param1:String) : void
      {
         var _loc2_:int = 0;
         super.ChangeByTriggerAfter(param1);
         if(param1 == "ground")
         {
            if(_body)
            {
               _body.type = BodyType.STATIC;
               _loc2_ = 0;
               while(_loc2_ < _body.cbTypes.length)
               {
                  _body.cbTypes.remove(_body.cbTypes.at(0));
                  _loc2_++;
               }
               _body.cbTypes.add(CBTypes.groundType);
               _body.shapes.at(0).filter.collisionGroup = 2048;
               _body.shapes.at(0).filter.collisionMask = 1;
            }
         }
      }
      
      override public function AddSkill(param1:int) : void
      {
         super.AddSkill(param1);
         var _loc2_:SkillConfigVO = SkillModelManager.getIns().getSkillConfigVOByID(param1);
         addSKillEntity(_loc2_.assetLink[0],_loc2_,this.position.clone(),true,2);
      }
      
      override protected function onUpdateAnimationAfter() : void
      {
         if(this.assetDict && this.assetDict["armature"])
         {
            this._armature.animation.stop();
            this._armature.animation.gotoAndPlay(getTextureActionName(_actionState));
            this._armature.animation.timeScale = 1;
            _nowAnimation.addChildAt(this._armature.display as DisplayObject,0);
            _nowAnimation.addArmature(this._armature);
         }
      }
      
      private function activeObj(param1:*, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:* = undefined;
         _loc4_ = 0;
         for(; _loc4_ < param1.length; _loc4_++)
         {
            _loc3_ = Prefab.getObjByName(param1[_loc4_]);
            if(_loc3_ is WTrigger)
            {
               WTrigger(_loc3_).active = param2;
            }
            else if(_loc3_ is RigidBody)
            {
               _loc3_.active = param2;
            }
            else if(!_loc3_)
            {
               _loc3_ = BattleMap.Ins.map.getEntityByName(param1[_loc4_]);
               if(_loc3_)
               {
                  try
                  {
                     _loc3_.active = param2;
                  }
                  catch(error:Error)
                  {
                  }
                  continue;
               }
            }
         }
      }
   }
}

