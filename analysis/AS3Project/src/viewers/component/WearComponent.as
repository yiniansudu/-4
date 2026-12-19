package viewers.component
{
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.factories.NativeFactory;
   import models.DragonParamLoader;
   import models.managers.DragonResourceManager;
   import models.vo.UserVO;
   
   public class WearComponent
   {
      
      public static var IIID:int = 0;
      
      public static var components:Vector.<WearComponent> = new Vector.<WearComponent>();
      
      private var uvo:UserVO;
      
      private var manArmature:Armature;
      
      private var wframe:*;
      
      private var yframe:*;
      
      private var _yfUrl:String;
      
      private var id:int;
      
      public var deleted:Boolean;
      
      private var wqUrl:String;
      
      private var yfUrl:String;
      
      private var _wqUrl:String;
      
      private var _normalUrls:Array = [];
      
      private var arm1:Armature;
      
      private var arm2:Armature;
      
      private var _oldBone:Object = {};
      
      public function WearComponent()
      {
         super();
         id = IIID;
         var _loc2_:int = int(IIID + 1);
         IIID = _loc2_;
      }
      
      public static function getComponent() : WearComponent
      {
         var _loc1_:WearComponent = null;
         var _loc3_:int = 0;
         var _loc2_:WearComponent = null;
         _loc3_ = 0;
         while(_loc3_ < WearComponent.components.length)
         {
            _loc2_ = WearComponent.components[_loc3_];
            if(_loc2_.deleted)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         _loc1_ = new WearComponent();
         WearComponent.components.push(_loc1_);
         return _loc1_;
      }
      
      public function getWqUrl() : String
      {
         return this._wqUrl;
      }
      
      public function getOldBoneDisplay(param1:String) : Object
      {
         return this._oldBone[param1];
      }
      
      public function init(param1:UserVO, param2:Armature, param3:*, param4:*, param5:String, param6:String) : void
      {
         var _loc7_:* = undefined;
         var _loc8_:* = undefined;
         this.deleted = false;
         this._normalUrls.length = 0;
         clearArmature();
         this.yframe = param4;
         this.wframe = param3;
         this._yfUrl = param6;
         this._wqUrl = param5;
         this.manArmature = param2;
         this.uvo = param1;
         SimpleTextLog.getIns().log2("WearComponent init===============",id);
         if(param5)
         {
            this._normalUrls.push(this._wqUrl);
            _loc7_ = new DragonParamLoader(this._wqUrl,this.onEquipFacComplete1,3);
         }
         if(param6)
         {
            this._normalUrls.push(this._yfUrl);
            _loc8_ = new DragonParamLoader(this._yfUrl,this.onEquipFacComplete1,3);
         }
         SimpleTextLog.getIns().log2("WearComponent wq=",this._wqUrl,"yf",this._yfUrl);
      }
      
      public function reSetAr(param1:Armature, param2:WearComponent) : void
      {
         var _loc3_:NativeFactory = null;
         var _loc6_:* = undefined;
         var _loc7_:int = 0;
         var _loc4_:Bone = null;
         var _loc5_:Bone = null;
         this.deleted = false;
         clearArmature();
         if(param2.getWqUrl())
         {
            this.manArmature = param1;
            _loc3_ = DragonResourceManager.getIns().getFactory(param2.getWqUrl());
            if(_loc3_)
            {
               this.arm1 = DragonResourceManager.getIns().getArmature(param2.getWqUrl());
            }
            _loc6_ = this.manArmature.getBones();
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               _loc4_ = _loc6_[_loc7_];
               if(_loc4_.childArmature)
               {
                  if(_loc4_.name.indexOf("wq") > -1 && arm1)
                  {
                     if(_loc4_.childArmature.name.indexOf("fashion_") > -1)
                     {
                        _loc5_ = arm1.getBone(_loc4_.name);
                        _loc4_.display = _loc5_.display;
                     }
                  }
               }
               _loc7_++;
            }
         }
         else
         {
            deleted = true;
         }
      }
      
      private function clearArmature() : void
      {
         if(arm1)
         {
            arm1.dispose();
            arm1 = null;
         }
         if(arm2)
         {
            arm2.dispose();
            arm2 = null;
         }
         _wqUrl = null;
         _yfUrl = null;
      }
      
      private function onEquipFacComplete1(param1:Object) : void
      {
         if(deleted || !this.manArmature || !this.manArmature.armatureData)
         {
            return;
         }
         var _loc3_:String = param1[0];
         var _loc2_:int = int(this._normalUrls.indexOf(_loc3_));
         if(_loc2_ > -1)
         {
            this._normalUrls.splice(_loc2_,1);
            if(this._normalUrls.length == 0)
            {
               this.onEquipFacComplete();
            }
         }
      }
      
      private function onEquipFacComplete() : void
      {
         var _loc6_:int = 0;
         var _loc3_:Bone = null;
         var _loc4_:Bone = null;
         _loc4_ = null;
         if(deleted || !this.manArmature || !this.manArmature.armatureData)
         {
            return;
         }
         var _loc2_:NativeFactory = DragonResourceManager.getIns().getFactory(_wqUrl);
         var _loc1_:NativeFactory = DragonResourceManager.getIns().getFactory(_yfUrl);
         if(_loc2_)
         {
            arm1 = DragonResourceManager.getIns().getArmature(_wqUrl);
            arm1.animation.gotoAndPlay("idle");
         }
         if(_loc1_)
         {
            arm2 = DragonResourceManager.getIns().getArmature(_yfUrl);
         }
         var _loc5_:Vector.<Bone> = this.manArmature.getBones();
         _loc6_ = 0;
         for(; _loc6_ < _loc5_.length; _loc6_++)
         {
            _loc3_ = _loc5_[_loc6_];
            if(_loc3_.childArmature)
            {
               if(_loc3_.name.indexOf("wq") > -1 && arm1)
               {
                  if(!_loc3_.childArmature.animation.hasAnimation(wframe + "") && _loc3_.childArmature.animation.hasAnimation("0"))
                  {
                     if(_loc3_.childArmature.name.indexOf("fashion_") > -1)
                     {
                        _loc4_ = arm1.getBone(_loc3_.name);
                        if(!_loc4_)
                        {
                           SimpleTextLog.getIns().log("装备没有骨骼=" + _loc3_.name);
                           continue;
                        }
                        if(!_oldBone[_loc3_.name])
                        {
                           _oldBone[_loc3_.name] = _loc3_.slot.displayList[0];
                        }
                        _loc3_.display = _loc4_.display;
                     }
                  }
               }
               else if(_loc3_.name.indexOf("wq") == -1 && arm2)
               {
                  if(!_loc3_.childArmature.animation.hasAnimation(yframe + "") && _loc3_.childArmature.animation.hasAnimation("0"))
                  {
                     if(_loc3_.childArmature.name.indexOf("fashion_") > -1)
                     {
                        _loc4_ = arm2.getBone(_loc3_.name);
                        if(!_loc4_)
                        {
                           SimpleTextLog.getIns().log("装备没有骨骼=" + _loc3_.name);
                        }
                        else
                        {
                           if(!_oldBone[_loc3_.name])
                           {
                              _oldBone[_loc3_.name] = _loc3_.slot.displayList[0];
                           }
                           _loc3_.display = _loc4_.display;
                        }
                     }
                  }
               }
            }
         }
         manArmature.updateSlotsZOrder();
         manArmature.invalidUpdate();
      }
      
      public function reSet() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Bone = null;
         if(!this.manArmature)
         {
            return;
         }
         var _loc2_:Vector.<Bone> = this.manArmature.getBones();
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc3_];
            if(getOldBoneDisplay(_loc1_.name))
            {
               _loc1_.display = getOldBoneDisplay(_loc1_.name);
               _loc1_.childArmature;
            }
            _loc3_++;
         }
      }
      
      public function destroy() : void
      {
         this.deleted = true;
         this.uvo = null;
         this.clearArmature();
         this.manArmature = null;
         _wqUrl = null;
         _yfUrl = null;
         this._oldBone = {};
      }
   }
}

