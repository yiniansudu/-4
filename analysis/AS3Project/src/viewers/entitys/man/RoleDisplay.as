package viewers.entitys.man
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.factories.NativeFactory;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.clearInterval;
   import flash.utils.getQualifiedClassName;
   import flash.utils.setInterval;
   import models.DragonParamLoader;
   import models.managers.DragonResourceManager;
   import models.managers.ManModelManager;
   import models.managers.ManResourceManager;
   import models.managers.RecordNewManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.managers.WingResourceManager;
   import models.proxys.FashionEffectsProxy;
   import models.vo.FashionEffectsVO;
   import models.vo.ManConfigVO;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import viewers.component.EquipEffect;
   import viewers.entitys.Entity;
   import viewers.entitys.man.parts.WingEntity;
   
   public class RoleDisplay extends Entity
   {
      
      protected var roleId:int;
      
      protected var _ani:MovieClip;
      
      protected var uvo:UserVO;
      
      private var _wingEntity:WingEntity;
      
      private var assetItem:AssetItem;
      
      protected var _isDragon:Boolean;
      
      protected var _normalUrl2:String;
      
      private var _dragonInter:uint;
      
      private var _fashionEff0:Armature;
      
      private var _fashionEff1:Armature;
      
      private var ar:Armature;
      
      private var ar2:Armature;
      
      private var isDragon:Boolean;
      
      private var cb_idle:MovieClip;
      
      private var _swfUrl:String;
      
      private var _weaponEffect:EquipEffect = new EquipEffect();
      
      private var _equipEffect:EquipEffect = new EquipEffect();
      
      public function RoleDisplay()
      {
         super();
      }
      
      public function showRoleId(param1:int, param2:UserVO) : void
      {
         this.uvo = param2;
         this.roleId = param1;
         getRes();
         loadNormal();
      }
      
      override protected function getRes() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:* = undefined;
         var _loc4_:ManConfigVO = ManModelManager.getIns().getManById(roleId,null);
         var _loc3_:int = _loc4_.resourcesId;
         var _loc5_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc3_);
         if(_loc5_.resourceType == 12)
         {
            _normalUrl2 = _loc5_.getManBattleURL();
            this._isDragon = true;
            _loc2_ = DragonResourceManager.getIns().getFactoryReady(_normalUrl2);
            if(_loc2_)
            {
               onFacComplete(null);
            }
            else
            {
               new DragonParamLoader(_normalUrl2,this.onFacComplete);
            }
         }
         else if(_loc5_.resourceType == 13)
         {
            _normalUrl2 = _loc5_.getManBattleURL();
            this._isDragon = true;
            _loc1_ = DragonResourceManager.getIns().getFactoryReady(_normalUrl2);
            if(_loc1_)
            {
               onFacComplete(null);
            }
            else
            {
               new DragonParamLoader(_normalUrl2,this.onFacComplete,13);
            }
         }
         else
         {
            _normalUrl = _loc5_.getManNormalURL();
         }
         this._swfUrl = _loc5_.getManNormalURL();
      }
      
      protected function onFacComplete(param1:Array) : void
      {
         var _loc3_:Bone = null;
         var _loc4_:NativeFactory = null;
         var _loc2_:Armature = null;
         if(this.deleted)
         {
            return;
         }
         var _loc5_:Armature = DragonResourceManager.getIns().getArmature(_normalUrl2);
         if(_loc5_)
         {
            _loc3_ = _loc5_.getBone("ride");
            if(_loc3_)
            {
               _loc3_.slot.display = new Sprite();
            }
            _loc5_.animation.gotoAndPlay("idle");
            this.getDisplayLayer(1).addChild(_loc5_.display as DisplayObject);
            this.ar = _loc5_;
            _loc4_ = DragonResourceManager.getIns().getFactory(_normalUrl2);
            _loc2_ = _loc4_.buildArmature("res2");
            if(_loc2_)
            {
               _loc2_.animation.gotoAndPlay("idle");
               this.getDisplayLayer(1).addChild(_loc2_.display as DisplayObject);
               this.ar2 = _loc2_;
            }
            refreshFashion();
            reWing();
            clearInterval(this._dragonInter);
            this._dragonInter = setInterval(this.updateArmature,33);
         }
      }
      
      private function updateArmature() : void
      {
         if(this.isDie || this.deleted)
         {
            clearInterval(this._dragonInter);
            return;
         }
         try
         {
            if(this.ar)
            {
               this.ar.advanceTime(0.033);
            }
            if(this.ar2)
            {
               this.ar2.advanceTime(0.033);
            }
            if(this._fashionEff0)
            {
               this._fashionEff0.advanceTime(0.033);
            }
            if(this._fashionEff1)
            {
               this._fashionEff1.advanceTime(0.033);
            }
            if(this._weaponEffect)
            {
               this._weaponEffect.advanceTime(0.033);
            }
            if(this._equipEffect)
            {
               this._equipEffect.advanceTime(0.033);
            }
         }
         catch(error:Error)
         {
            clearInterval(this._dragonInter);
         }
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc4_:String = null;
         this.assetItem = param1;
         var _loc3_:Class = param1.loaderInfo.applicationDomain.getDefinition("idle") as Class;
         if(roleId == 1001800 || roleId == 1001900 || roleId == 1002000 || roleId == 1002100)
         {
            _loc3_ = param1.loaderInfo.applicationDomain.getDefinition("mc_idle") as Class;
         }
         _ani = new _loc3_();
         this.getDisplayLayer(1).addChild(_ani);
         if(roleId != 1001900)
         {
            _loc5_ = 0;
            while(_loc5_ < _ani.numChildren)
            {
               _loc2_ = _ani.getChildAt(_loc5_) as MovieClip;
               _loc4_ = getQualifiedClassName(_loc2_);
               if(_loc2_)
               {
                  _loc2_.gotoAndStop(1);
               }
               _loc5_++;
            }
         }
         refreshFashion();
         reWing();
      }
      
      public function reWing() : void
      {
         var _loc1_:int = 0;
         if(_wingEntity)
         {
            _wingEntity.destroy();
         }
         _wingEntity = null;
         if(!uvo)
         {
            return;
         }
         if(RecordNewManager.getIns().showWing == 1)
         {
            return;
         }
         if(uvo && uvo.hasWing())
         {
            trace("uvo.hasWing()",uvo.hasWing().id);
            _loc1_ = uvo.hasWing().resourceId;
         }
         var _loc2_:String = "";
         if(UserModelManager.isProfession2(uvo.charID))
         {
            _loc2_ = "Two";
         }
         if(uvo.equipments["wardRobeWing" + _loc2_] && uvo.equipments["wardRobeWing" + _loc2_] > 0)
         {
            _loc1_ = int(uvo.equipments["wardRobeWing" + _loc2_]);
            _loc1_ = ItemVoManager.getIns().getWingFacadeVoById(_loc1_).resourceId;
         }
         if(_loc1_ > 0)
         {
            _wingEntity = WingResourceManager.getIns().getWing(_loc1_,uvo.charID);
            this.getDisplayLayer(0).addChild(_wingEntity.display);
         }
         if(_wingEntity)
         {
            try
            {
               this.loadcb_idle();
            }
            catch(error:Error)
            {
            }
         }
      }
      
      private function loadcb_idle() : void
      {
         var _loc3_:ManConfigVO = null;
         var _loc2_:int = 0;
         var _loc5_:ResourceVO = null;
         var _loc1_:MovieClip = null;
         var _loc6_:Class = null;
         if(!this._swfUrl)
         {
            _loc3_ = ManModelManager.getIns().getManById(roleId,null);
            _loc2_ = _loc3_.resourcesId;
            _loc5_ = ResourceManager.getIns().getResourcesByID(_loc2_);
            this._swfUrl = _loc5_.getManNormalURL();
         }
         var _loc4_:AssetItem = AssetManager.getIns().getAsset(this._swfUrl);
         if(_loc4_)
         {
            _loc1_ = this.cb_idle;
            if(!_loc1_)
            {
               _loc6_ = AssetManager.getIns().getClass(_swfUrl,"cb_idle");
               _loc1_ = new _loc6_();
               _loc1_.mouseChildren = _loc1_.mouseEnabled = false;
               _loc1_.cacheAsBitmap = true;
               _loc1_.gotoAndStop(1);
               this.cb_idle = _loc1_;
            }
            if(_wingEntity)
            {
               _wingEntity.updateMatrix(_loc1_);
            }
         }
         else
         {
            AssetManager.getIns().loadAsset(this._swfUrl,"swf",onloadswf1);
         }
      }
      
      private function onloadswf1(... rest) : void
      {
         loadcb_idle();
      }
      
      public function refreshFashion() : void
      {
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc8_:String = null;
         var _loc9_:Boolean = false;
         var _loc4_:FashionVo = null;
         _loc4_ = null;
         var _loc7_:String = null;
         var _loc1_:FashionEffectsVO = null;
         var _loc5_:int = 0;
         if(this.ar && this.uvo && UserModelManager.getIns().isRole(this.uvo.charID))
         {
            this.isDragon = true;
            ManResourceManager.getIns().wear(this.ar,this.uvo.equipments,this.uvo,this);
         }
         if(!_ani && !this.isDragon)
         {
            return;
         }
         var _loc6_:Array = [];
         var _loc2_:Array = [];
         var _loc3_:int = 1;
         if(uvo)
         {
            _loc10_ = "";
            if(UserModelManager.isProfession2(uvo.charID))
            {
               _loc10_ = "Two";
            }
            _loc11_ = -1;
            _loc8_ = "yf";
            _loc9_ = false;
            if(uvo.equipments.armor)
            {
               _loc11_ = uvo.equipments.armor.id;
            }
            if(uvo.equipments.suit && uvo.getShowFashioin())
            {
               _loc11_ = uvo.equipments.suit.id;
               _loc9_ = true;
            }
            if(uvo.equipments["wardRobeArmor" + _loc10_] && uvo.equipments["wardRobeArmor" + _loc10_] > 0)
            {
               _loc11_ = int(uvo.equipments["wardRobeArmor" + _loc10_]);
               _loc9_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc11_));
            }
            if(_loc9_)
            {
               _loc4_ = ItemVoManager.getIns().getFashionVoById(_loc11_);
               if(_loc4_ && _loc4_.originalFashionId)
               {
                  _loc6_.push(_loc4_.originalFashionId);
                  _loc2_.push(_loc4_.quality);
               }
            }
            _equipEffect.showEquipByDragon(this.getDisplayLayer(2),uvo,_loc11_,this);
            if(_equipEffect.normalUrl && !this.isDragon)
            {
               clearInterval(this._dragonInter);
               this._dragonInter = setInterval(this.updateArmature,33);
            }
            if(!this.isDragon)
            {
               change(_loc11_,_loc3_,_loc8_,_loc9_);
            }
            _loc11_ = -1;
            _loc8_ = "wq";
            _loc3_ = 1;
            _loc9_ = false;
            if(uvo.equipments.fashionWeapon && uvo.getShowFashioin())
            {
               _loc11_ = uvo.equipments.fashionWeapon.id;
               _loc8_ = "wq";
               _loc9_ = true;
            }
            else if(uvo.equipments.weapon)
            {
               _loc11_ = uvo.equipments.weapon.id;
               _loc8_ = "wq";
            }
            else if(uvo.equipments.weaponTwo)
            {
               _loc11_ = uvo.equipments.weaponTwo.id;
               _loc8_ = "wq";
            }
            if(uvo.equipments["wardRobeWeapon" + _loc10_] && uvo.equipments["wardRobeWeapon" + _loc10_] > 0)
            {
               _loc11_ = int(uvo.equipments["wardRobeWeapon" + _loc10_]);
               _loc9_ = Boolean(ItemVoManager.getIns().getFashionVoById(_loc11_));
            }
            if(_loc9_)
            {
               _loc4_ = ItemVoManager.getIns().getFashionVoById(_loc11_);
               if(_loc4_ && _loc4_.originalFashionId)
               {
                  _loc6_.push(_loc4_.originalFashionId);
                  _loc2_.push(_loc4_.quality);
               }
            }
            if(!this.isDragon)
            {
               change(_loc11_,_loc3_,_loc8_,_loc9_);
            }
            this.showFashionEffect(null);
            if(_loc6_.length == 2)
            {
               _loc7_ = _loc6_.join(";");
               _loc1_ = FashionEffectsProxy.getConfigBy_originalFashionId(_loc7_);
               if(_loc1_)
               {
                  _loc5_ = 1;
                  if(_loc2_[0] == _loc2_[1])
                  {
                     _loc5_ = int(_loc2_[0]);
                  }
                  this.showFashionEffect(AssetsURL.getAssetsUrl("fashionEffects/" + _loc1_.getUrlByQuality(_loc5_)));
               }
            }
            if(isDragon)
            {
               _weaponEffect.showWeaponByDragon(this.ar,uvo,_loc11_);
            }
         }
      }
      
      private function change(param1:int, param2:int, param3:String, param4:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc6_:ResourceVO = null;
         if(param1 != -1)
         {
            if(param4)
            {
               _loc5_ = ItemVoManager.getIns().getFashionVoById(param1).resourceId;
            }
            else
            {
               _loc5_ = ItemVoManager.getIns().getEquipmentVoById(param1).resourceId;
            }
            _loc6_ = ResourceManager.getIns().getResourcesByID(_loc5_);
            param2 = _loc6_.frame;
         }
         changeYF(param2,param3);
      }
      
      private function changeYF(param1:int, param2:String) : void
      {
         var _loc5_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:String = null;
         _loc5_ = 0;
         while(_loc5_ < _ani.numChildren)
         {
            _loc3_ = _ani.getChildAt(_loc5_) as MovieClip;
            _loc4_ = getQualifiedClassName(_loc3_);
            if(_loc3_)
            {
               if(_loc4_.indexOf(param2) > -1)
               {
                  _loc3_.gotoAndStop(param1);
               }
            }
            _loc5_++;
         }
      }
      
      public function ToPlay(param1:String) : void
      {
         var _loc2_:Class = null;
         if(this.assetItem)
         {
            _loc2_ = this.assetItem.loaderInfo.applicationDomain.getDefinition(param1) as Class;
            if(this._ani && this.getDisplayLayer(1).contains(this._ani))
            {
               this.getDisplayLayer(1).removeChild(this._ani);
            }
            _ani = new _loc2_();
            this.getDisplayLayer(1).addChild(_ani);
            refreshFashion();
            reWing();
         }
      }
      
      override public function destory() : void
      {
         if(_ani)
         {
            _ani.stop();
         }
         super.destory();
         clearInterval(this._dragonInter);
         if(this.ar)
         {
            this.ar.dispose();
         }
         if(this.ar2)
         {
            this.ar2.dispose();
         }
         this.ar = null;
         this.ar2 = null;
         if(this._fashionEff0)
         {
            this._fashionEff0.dispose();
         }
         if(this._fashionEff1)
         {
            this._fashionEff1.dispose();
         }
         this._fashionEff0 = null;
         this._fashionEff1 = null;
         if(this._equipEffect)
         {
            this._equipEffect.destroy();
            this._equipEffect = null;
         }
         if(this._weaponEffect)
         {
            this._weaponEffect.destroy();
            this._weaponEffect = null;
         }
      }
      
      public function showFashionEffect(param1:String) : void
      {
         if(param1)
         {
            new DragonParamLoader(param1,this.onFashionEffectComplete,3);
         }
         else
         {
            if(this._fashionEff0)
            {
               this._fashionEff0.display.parent.removeChild(this._fashionEff0.display);
               this._fashionEff0.dispose();
            }
            if(this._fashionEff1)
            {
               this._fashionEff1.display.parent.removeChild(this._fashionEff1.display);
               this._fashionEff1.dispose();
            }
            _fashionEff0 = null;
            _fashionEff1 = null;
         }
      }
      
      private function onFashionEffectComplete(param1:Object) : void
      {
         if(this.deleted)
         {
            return;
         }
         this.showFashionEffect(null);
         var _loc2_:String = param1[0];
         this._fashionEff0 = DragonResourceManager.getIns().getArmature(_loc2_);
         this._fashionEff1 = DragonResourceManager.getIns().getArmature(_loc2_);
         this.getDisplayLayer(0).addChildAt(this._fashionEff0.display as DisplayObject,0);
         this.getDisplayLayer(2).addChild(this._fashionEff1.display as DisplayObject);
         this._fashionEff0.animation.gotoAndPlay("idle0");
         this._fashionEff1.animation.gotoAndPlay("idle1");
         if(!this.isDragon)
         {
            clearInterval(this._dragonInter);
            this._dragonInter = setInterval(this.updateArmature,33);
         }
      }
   }
}

