package viewers.entitys.prefabs
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.StringUtil;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import dragonBones.Armature;
   import dragonBones.events.FrameEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import models.managers.BuffModelManager;
   import models.managers.DragonResourceManager;
   import models.managers.ResourceManager;
   import models.vo.BodyUserData;
   import models.vo.BuffVO;
   import models.vo.ResourceVO;
   import modules.skywars.RigidBody;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.man.ManEntity;
   
   public class WTrigger implements IAnimatable
   {
      
      public var objvo:ObjectVO;
      
      protected var whoTriggerTag:Array;
      
      protected var _enters:Array = [];
      
      protected var triggerNames:Array;
      
      protected var deleteAfterEnter:Boolean;
      
      protected var rigid:RigidBody;
      
      protected var _isEnter:Boolean;
      
      public var deleted:Boolean;
      
      private var _active:Boolean;
      
      protected var rvo:ResourceVO;
      
      protected var _armature:Armature;
      
      public var display:Sprite;
      
      protected var assetItem:AssetItem;
      
      protected var mc:MovieClip;
      
      public function WTrigger(param1:ObjectVO)
      {
         super();
         this.objvo = param1;
         init();
      }
      
      public function get Rigid() : RigidBody
      {
         return this.rigid;
      }
      
      public function get Mc() : MovieClip
      {
         return this.mc;
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function set active(param1:Boolean) : void
      {
         _active = param1;
         if(rigid)
         {
            rigid.active = param1;
         }
         if(this.display)
         {
            this.display.visible = param1;
         }
      }
      
      public function get name() : String
      {
         return this.objvo.name;
      }
      
      public function get bodyType() : String
      {
         if(objvo.properties.hasOwnProperty("bodyType"))
         {
            return objvo.properties.bodyType;
         }
         return "st";
      }
      
      protected function init() : void
      {
         var _loc4_:Point = null;
         var _loc1_:Vector2D = objvo.getCenter();
         rigid = new RigidBody(bodyType,_loc1_);
         if(objvo.polygon_points)
         {
            rigid.addPolygon(objvo.polygon_points);
         }
         else if(objvo.ellipse)
         {
            rigid.addCircleCollider(objvo.width / 2,0,0);
         }
         else
         {
            _loc4_ = this.getBoxOffset();
            rigid.addBoxCollider(_loc4_.x,_loc4_.y,objvo.width,objvo.height);
         }
         rigid.setSensor(true,512,1 | 2);
         rigid.setMaterial(objvo.properties);
         rigid.Awake();
         var _loc2_:Boolean = true;
         if(this.objvo.properties.hasOwnProperty("active"))
         {
            _loc2_ = Boolean(this.objvo.properties.active);
         }
         rigid.active = _loc2_;
         var _loc5_:BodyUserData = rigid.body.userData.data;
         _loc5_.gameObject = this;
         var _loc3_:Array = [];
         if(this.objvo.properties.whoTriggerTag)
         {
            _loc3_ = StringUtil.getSepArray(this.objvo.properties.whoTriggerTag);
         }
         whoTriggerTag = _loc3_;
         this.triggerNames = [];
         if(this.objvo.properties.triggerNames)
         {
            this.triggerNames = StringUtil.getSepArray(this.objvo.properties.triggerNames);
         }
         this.deleteAfterEnter = this.objvo.properties.deleteAfterEnter;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.add(this);
         }
         if(this.objvo.properties.hasOwnProperty("display"))
         {
            this.display = new Sprite();
            if(this.display)
            {
               this.display.visible = _loc2_;
            }
            if(this.objvo.properties.hasOwnProperty("scaleX"))
            {
               this.display.scaleX = this.objvo.properties.scaleX;
            }
            if(this.objvo.properties.hasOwnProperty("scale"))
            {
               this.display.scaleX = this.objvo.properties.scale;
               this.display.scaleY = this.objvo.properties.scale;
            }
            if(this.objvo.properties.hasOwnProperty("alpha"))
            {
               this.display.alpha = this.objvo.properties.alpha;
            }
         }
         if(this.objvo.properties.hasOwnProperty("resourceId"))
         {
            loadRes();
         }
      }
      
      protected function getBoxOffset() : Point
      {
         return new Point();
      }
      
      private function loadRes() : void
      {
         var _loc1_:String = null;
         rvo = ResourceManager.getIns().getResourcesByID(this.objvo.properties.resourceId);
         if(rvo)
         {
            _loc1_ = this.getAssetUrl() + ".swf";
            if(rvo.resourceType == 41)
            {
               _loc1_ = rvo.getItemURL();
               AssetManager.getIns().loadAsset(_loc1_,"swf",onSwfLoadComplete);
            }
            else
            {
               AssetManager.getIns().loadAsset(_loc1_,"bytes",onNormalLoadComplete);
            }
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(_armature)
         {
            _armature.advanceTime(param1 / 1000);
         }
      }
      
      public function OnSensorEnter2(param1:BodyUserData, param2:Object) : void
      {
      }
      
      public function OnSensorEnter(param1:BodyUserData) : void
      {
         if(param1 && param1.entity && param1.entity.getType())
         {
            if(this.whoTriggerTag.indexOf(param1.entity.getType()) > -1)
            {
               this._enters.push(param1);
               onEnter(param1);
            }
         }
      }
      
      protected function onEnter(param1:BodyUserData) : void
      {
         var _loc7_:int = 0;
         var _loc5_:WTrigger = null;
         var _loc3_:int = 0;
         var _loc6_:ManEntity = null;
         var _loc2_:BuffVO = null;
         _loc7_ = 0;
         while(_loc7_ < this.triggerNames.length)
         {
            _loc5_ = Prefab.getObjByName(this.triggerNames[_loc7_]);
            if(_loc5_)
            {
               _loc5_.triggerBy(this);
            }
            _loc7_++;
         }
         var _loc4_:Array = [];
         if(this.objvo.properties.hasOwnProperty("enterManNoAddBuffs"))
         {
            _loc4_ = this.objvo.properties.enterManNoAddBuffs.split(",");
         }
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc6_ = param1.entity as ManEntity;
            if(_loc6_ && _loc6_.userVo)
            {
               _loc2_ = BuffModelManager.getIns().getManBuffById(_loc6_.userVo.entitieId,_loc4_[_loc3_]);
               if(_loc2_)
               {
                  BuffModelManager.getIns().del(_loc2_);
               }
               _loc6_.userVo.addNotAddBuffs(_loc4_[_loc3_]);
            }
            _loc3_++;
         }
         this._isEnter = true;
         if(this.deleteAfterEnter)
         {
            this.destroy();
         }
      }
      
      public function destroy() : void
      {
         if(deleted)
         {
            return;
         }
         deleted = true;
         if(this.rigid)
         {
            this.rigid.Destroy();
            this.rigid = null;
         }
         Prefab.remove(this);
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         if(this._armature)
         {
            this._armature.dispose();
            this._armature = null;
         }
      }
      
      protected function onExit() : void
      {
         this._isEnter = false;
      }
      
      protected function onExitByMan(param1:ManEntity) : void
      {
      }
      
      public function triggerBy(param1:Object) : void
      {
         this.onEnter(null);
      }
      
      public function OnSensorExit(param1:Object) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:ManEntity = null;
         var _loc3_:int = this._enters.indexOf(param1);
         if(_loc3_ > -1)
         {
            _loc2_ = [];
            if(this.objvo.properties.hasOwnProperty("enterManNoAddBuffs"))
            {
               _loc2_ = this.objvo.properties.enterManNoAddBuffs.split(",");
            }
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc5_ = param1.entity as ManEntity;
               if(_loc5_ && _loc5_.userVo)
               {
                  _loc5_.userVo.removeNotAddBuffs(_loc2_[_loc4_]);
               }
               _loc4_++;
            }
            this.onExitByMan(param1.entity);
            this._enters.splice(_loc3_,1);
            if(this._enters.length == 0)
            {
               this.onExit();
            }
         }
      }
      
      public function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         if(!_loc3_.layers)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.layers.length)
         {
            _loc2_ = _loc3_.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
      
      private function onNormalLoadComplete(... rest) : void
      {
         var self:WTrigger;
         var args:Array = rest;
         if(!deleted)
         {
            self = this;
            DragonResourceManager.getIns().build13(this.getAssetUrl(),function():void
            {
               self.onFacComplete();
            });
         }
      }
      
      private function onSwfLoadComplete(... rest) : void
      {
         var _loc2_:Class = null;
         if(!deleted)
         {
            assetItem = rest[0];
            if(this.objvo.properties.hasOwnProperty("defaultAnimation"))
            {
               _loc2_ = assetItem.loaderInfo.applicationDomain.getDefinition(this.objvo.properties.defaultAnimation) as Class;
               mc = new _loc2_();
               if(this.objvo.properties.hasOwnProperty("display") && this.display)
               {
                  this.display.addChild(mc);
               }
            }
         }
      }
      
      protected function onFacComplete() : void
      {
         if(deleted)
         {
            return;
         }
         var _loc1_:String = getAssetUrl();
         _armature = DragonResourceManager.getIns().getArmature(_loc1_);
         if(_armature && this.objvo.properties.hasOwnProperty("defaultAnimation"))
         {
            _armature.animation.gotoAndPlay(this.objvo.properties.defaultAnimation);
            this._armature.addEventListener("animationFrameEvent",this.onFrameEvent);
         }
         if(this.objvo.properties.hasOwnProperty("display") && this.display)
         {
            this.display.addChild(_armature.display as DisplayObject);
         }
      }
      
      protected function getAssetUrl() : String
      {
         return rvo.getSeedURL();
      }
      
      protected function activeObj(param1:*, param2:Boolean) : void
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
      
      public function LoadRes(param1:Number, param2:String) : void
      {
         if(this.display)
         {
            this.display.removeChildren();
         }
         if(_armature)
         {
            _armature.dispose();
         }
         this.objvo.properties.resourceId = param1;
         this.objvo.properties.defaultAnimation = param2;
         this.loadRes();
      }
      
      public function PlayAni(param1:String) : void
      {
         if(this._armature)
         {
            this._armature.animation.stop();
            this._armature.animation.gotoAndPlay(param1);
         }
         else if(this.mc)
         {
            this.mc.gotoAndPlay(param1);
         }
      }
      
      protected function onFrameEvent(param1:FrameEvent) : void
      {
      }
      
      public function onCreateAfter() : void
      {
      }
      
      public function updateDisplayPosition() : void
      {
         if(this.Rigid)
         {
            this.display.x = this.Rigid.position.x;
            this.display.y = this.Rigid.position.y + this.objvo.height / 2;
         }
      }
   }
}

