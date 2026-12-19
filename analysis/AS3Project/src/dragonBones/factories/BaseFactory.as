package dragonBones.factories
{
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.Slot;
   import dragonBones.core.dragonBones_internal;
   import dragonBones.fast.FastArmature;
   import dragonBones.fast.FastBone;
   import dragonBones.fast.FastSlot;
   import dragonBones.objects.ArmatureData;
   import dragonBones.objects.BoneData;
   import dragonBones.objects.DataParser;
   import dragonBones.objects.DataSerializer;
   import dragonBones.objects.DecompressedData;
   import dragonBones.objects.DisplayData;
   import dragonBones.objects.DragonBonesData;
   import dragonBones.objects.SkinData;
   import dragonBones.objects.SlotData;
   import dragonBones.textures.ITextureAtlas;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Matrix;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   use namespace dragonBones_internal;
   
   public class BaseFactory extends EventDispatcher
   {
      
      protected static const _helpMatrix:Matrix = new Matrix();
      
      protected var dragonBonesDataDic:Dictionary = new Dictionary();
      
      protected var textureAtlasDic:Dictionary = new Dictionary();
      
      public function BaseFactory(param1:BaseFactory)
      {
         super(this);
         if(param1 != this)
         {
            throw new IllegalOperationError("Abstract class can not be instantiated!");
         }
      }
      
      public function dispose(param1:Boolean = true) : void
      {
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         if(param1)
         {
            for(var _loc5_:String in dragonBonesDataDic)
            {
               (dragonBonesDataDic[_loc5_] as DragonBonesData).dispose();
               delete dragonBonesDataDic[_loc5_];
            }
            for(var _loc2_:String in textureAtlasDic)
            {
               _loc3_ = textureAtlasDic[_loc2_] as Array;
               if(_loc3_)
               {
                  _loc6_ = 0;
                  _loc4_ = int(_loc3_.length);
                  while(_loc6_ < _loc4_)
                  {
                     _loc3_[_loc6_].dispose();
                     _loc6_++;
                  }
               }
               delete textureAtlasDic[_loc2_];
            }
         }
         dragonBonesDataDic = null;
         textureAtlasDic = null;
      }
      
      public function getSkeletonData(param1:String) : DragonBonesData
      {
         return dragonBonesDataDic[param1];
      }
      
      public function addSkeletonData(param1:DragonBonesData, param2:String = null) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         param2 ||= param1.name;
         if(!param2)
         {
            throw new ArgumentError("Unnamed data!");
         }
         if(dragonBonesDataDic[param2])
         {
            throw new ArgumentError();
         }
         dragonBonesDataDic[param2] = param1;
      }
      
      public function removeSkeletonData(param1:String) : void
      {
         delete dragonBonesDataDic[param1];
      }
      
      public function getTextureAtlas(param1:String) : Object
      {
         return textureAtlasDic[param1];
      }
      
      public function addTextureAtlas(param1:Object, param2:String = null) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(!param2 && param1 is ITextureAtlas)
         {
            param2 = param1.name;
         }
         if(!param2)
         {
            throw new ArgumentError("Unnamed data!");
         }
         var _loc3_:Array = textureAtlasDic[param2] as Array;
         if(_loc3_ == null)
         {
            _loc3_ = [];
            textureAtlasDic[param2] = _loc3_;
         }
         if(_loc3_.indexOf(param1) != -1)
         {
            throw new ArgumentError();
         }
         _loc3_.push(param1);
      }
      
      public function removeTextureAtlas(param1:String) : void
      {
         delete textureAtlasDic[param1];
      }
      
      public function getTextureDisplay(param1:String, param2:String = null, param3:Number = NaN, param4:Number = NaN) : Object
      {
         var _loc6_:Object = null;
         var _loc7_:Array = null;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:DragonBonesData = null;
         var _loc9_:DisplayData = null;
         if(param2)
         {
            _loc7_ = textureAtlasDic[param2] as Array;
            if(_loc7_)
            {
               _loc10_ = 0;
               _loc8_ = int(_loc7_.length);
               while(_loc10_ < _loc8_)
               {
                  _loc6_ = _loc7_[_loc10_];
                  if(_loc6_.getRegion(param1))
                  {
                     break;
                  }
                  _loc6_ = null;
                  _loc10_++;
               }
            }
         }
         else
         {
            for(param2 in textureAtlasDic)
            {
               _loc7_ = textureAtlasDic[param2] as Array;
               if(_loc7_)
               {
                  _loc10_ = 0;
                  _loc8_ = int(_loc7_.length);
                  while(_loc10_ < _loc8_)
                  {
                     _loc6_ = _loc7_[_loc10_];
                     if(_loc6_.getRegion(param1))
                     {
                        break;
                     }
                     _loc6_ = null;
                     _loc10_++;
                  }
                  if(_loc6_ != null)
                  {
                     break;
                  }
               }
            }
         }
         if(!_loc6_)
         {
            return null;
         }
         if(isNaN(param3) || isNaN(param4))
         {
            _loc5_ = dragonBonesDataDic[param2];
            _loc5_ = _loc5_ ? _loc5_ : findFirstDragonBonesData();
            if(_loc5_)
            {
               _loc9_ = _loc5_.getDisplayDataByName(param1);
               if(_loc9_)
               {
                  param3 = _loc9_.pivot.x;
                  param4 = _loc9_.pivot.y;
               }
            }
         }
         return generateDisplay(_loc6_,param1,param3,param4);
      }
      
      public function buildArmature(param1:String, param2:String = null, param3:String = null, param4:String = null) : Armature
      {
         var _loc6_:BuildArmatureDataPackage = new BuildArmatureDataPackage();
         fillBuildArmatureDataPackageArmatureInfo(param1,param2,_loc6_);
         if(param3 == null)
         {
            param3 = _loc6_.dragonBonesDataName;
         }
         var _loc5_:DragonBonesData = _loc6_.dragonBonesData;
         var _loc7_:ArmatureData = _loc6_.armatureData;
         if(!_loc7_)
         {
            return null;
         }
         return buildArmatureUsingArmatureDataFromTextureAtlas(_loc5_,_loc7_,param3,param4);
      }
      
      public function buildFastArmature(param1:String, param2:String = null, param3:String = null, param4:String = null) : FastArmature
      {
         var _loc6_:BuildArmatureDataPackage = new BuildArmatureDataPackage();
         fillBuildArmatureDataPackageArmatureInfo(param1,param2,_loc6_);
         if(param3 == null)
         {
            param3 = _loc6_.dragonBonesDataName;
         }
         var _loc5_:DragonBonesData = _loc6_.dragonBonesData;
         var _loc7_:ArmatureData = _loc6_.armatureData;
         if(!_loc7_)
         {
            return null;
         }
         return buildFastArmatureUsingArmatureDataFromTextureAtlas(_loc5_,_loc7_,param3,param4);
      }
      
      protected function buildArmatureUsingArmatureDataFromTextureAtlas(param1:DragonBonesData, param2:ArmatureData, param3:String, param4:String = null) : Armature
      {
         var _loc5_:Armature = generateArmature();
         _loc5_.name = param2.name;
         _loc5_.__dragonBonesData = param1;
         _loc5_._armatureData = param2;
         _loc5_.animation.animationDataList = param2.animationDataList;
         buildBones(_loc5_);
         buildSlots(_loc5_,param4,param3);
         _loc5_.advanceTime(0);
         return _loc5_;
      }
      
      protected function buildFastArmatureUsingArmatureDataFromTextureAtlas(param1:DragonBonesData, param2:ArmatureData, param3:String, param4:String = null) : FastArmature
      {
         var _loc5_:FastArmature = generateFastArmature();
         _loc5_.name = param2.name;
         _loc5_.__dragonBonesData = param1;
         _loc5_._armatureData = param2;
         _loc5_.animation.animationDataList = param2.animationDataList;
         buildFastBones(_loc5_);
         buildFastSlots(_loc5_,param4,param3);
         _loc5_.advanceTime(0);
         return _loc5_;
      }
      
      public function copyAnimationsToArmature(param1:Armature, param2:String, param3:String = null, param4:Boolean = true) : Boolean
      {
         var _loc5_:SlotData = null;
         var _loc7_:DisplayData = null;
         var _loc14_:Slot = null;
         var _loc13_:Array = null;
         var _loc16_:uint = 0;
         var _loc6_:Object = null;
         var _loc10_:Armature = null;
         var _loc11_:int = 0;
         var _loc12_:BuildArmatureDataPackage = new BuildArmatureDataPackage();
         if(!fillBuildArmatureDataPackageArmatureInfo(param2,param3,_loc12_))
         {
            return false;
         }
         var _loc15_:ArmatureData = _loc12_.armatureData;
         param1.animation.animationDataList = _loc15_.animationDataList;
         var _loc8_:SkinData = _loc15_.getSkinData("");
         var _loc9_:Vector.<Slot> = param1.getSlots(false);
         for each(_loc14_ in _loc9_)
         {
            _loc13_ = _loc14_.displayList;
            _loc16_ = _loc13_.length;
            _loc11_ = 0;
            while(_loc11_ < _loc16_)
            {
               _loc6_ = _loc13_[_loc11_];
               if(_loc6_ is Armature)
               {
                  _loc10_ = _loc6_ as Armature;
                  _loc5_ = _loc8_.getSlotData(_loc14_.name);
                  _loc7_ = _loc5_.displayDataList[_loc11_];
                  if(_loc7_.type == "armature")
                  {
                     copyAnimationsToArmature(_loc10_,_loc7_.name,_loc12_.dragonBonesDataName,param4);
                  }
               }
               _loc11_++;
            }
         }
         return true;
      }
      
      private function fillBuildArmatureDataPackageArmatureInfo(param1:String, param2:String, param3:BuildArmatureDataPackage) : Boolean
      {
         if(param2)
         {
            param3.dragonBonesDataName = param2;
            param3.dragonBonesData = dragonBonesDataDic[param2];
            param3.armatureData = param3.dragonBonesData.getArmatureDataByName(param1);
            return true;
         }
         for(param2 in dragonBonesDataDic)
         {
            param3.dragonBonesData = dragonBonesDataDic[param2];
            param3.armatureData = param3.dragonBonesData.getArmatureDataByName(param1);
            if(param3.armatureData)
            {
               param3.dragonBonesDataName = param2;
               return true;
            }
         }
         return false;
      }
      
      private function fillBuildArmatureDataPackageTextureInfo(param1:String, param2:BuildArmatureDataPackage) : void
      {
         param2.textureAtlasName = param1;
      }
      
      protected function findFirstDragonBonesData() : DragonBonesData
      {
         for each(var _loc1_:DragonBonesData in dragonBonesDataDic)
         {
            if(_loc1_)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      protected function findFirstTextureAtlas() : Object
      {
         for each(var _loc1_:Object in textureAtlasDic)
         {
            if(_loc1_)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      protected function buildBones(param1:Armature) : void
      {
         var _loc4_:BoneData = null;
         var _loc2_:Bone = null;
         var _loc3_:String = null;
         var _loc6_:int = 0;
         var _loc5_:Vector.<BoneData> = param1.armatureData.boneDataList;
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc6_];
            _loc2_ = Bone.initWithBoneData(_loc4_);
            _loc3_ = _loc4_.parent;
            if(_loc3_ && param1.armatureData.getBoneData(_loc3_) == null)
            {
               _loc3_ = null;
            }
            param1.addBone(_loc2_,_loc3_,true);
            _loc6_++;
         }
         param1.updateAnimationAfterBoneListChanged();
      }
      
      protected function buildFastBones(param1:FastArmature) : void
      {
         var _loc3_:BoneData = null;
         var _loc2_:FastBone = null;
         var _loc5_:int = 0;
         var _loc4_:Vector.<BoneData> = param1.armatureData.boneDataList;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_];
            _loc2_ = FastBone.initWithBoneData(_loc3_);
            param1.addBone(_loc2_,_loc3_.parent);
            _loc5_++;
         }
      }
      
      protected function buildFastSlots(param1:FastArmature, param2:String, param3:String) : void
      {
         var _loc4_:SlotData = null;
         var _loc12_:FastSlot = null;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc13_:DisplayData = null;
         var _loc10_:FastArmature = null;
         var _loc11_:SkinData = param1.armatureData.getSkinData(param2);
         if(!_loc11_)
         {
            return;
         }
         param1.armatureData.setSkinData(param2);
         var _loc5_:Array = [];
         var _loc9_:Vector.<SlotData> = param1.armatureData.slotDataList;
         _loc8_ = 0;
         while(_loc8_ < _loc9_.length)
         {
            _loc5_.length = 0;
            _loc4_ = _loc9_[_loc8_];
            _loc12_ = generateFastSlot();
            _loc12_.initWithSlotData(_loc4_);
            _loc6_ = int(_loc4_.displayDataList.length);
            while(_loc6_--)
            {
               switch((_loc13_ = _loc4_.displayDataList[_loc6_]).type)
               {
                  case "armature":
                     _loc10_ = buildFastArmatureUsingArmatureDataFromTextureAtlas(param1.__dragonBonesData,param1.__dragonBonesData.getArmatureDataByName(_loc13_.name),param3,param2);
                     _loc5_[_loc6_] = _loc10_;
                     _loc12_.hasChildArmature = true;
                     break;
                  case "image":
                     _loc5_[_loc6_] = getTextureDisplay(_loc13_.name,param3,_loc13_.pivot.x,_loc13_.pivot.y);
               }
            }
            for each(var _loc7_:Object in _loc5_)
            {
               if(_loc7_)
               {
                  if(_loc7_ is FastArmature)
                  {
                     _loc7_ = (_loc7_ as FastArmature).display;
                  }
                  if(_loc7_.hasOwnProperty("name"))
                  {
                     try
                     {
                        _loc7_["name"] = _loc12_.name;
                     }
                     catch(err:Error)
                     {
                     }
                     continue;
                  }
               }
            }
            _loc12_.initDisplayList(_loc5_.concat());
            param1.addSlot(_loc12_,_loc4_.parent);
            _loc12_.changeDisplayIndex(_loc4_.displayIndex);
            _loc8_++;
         }
      }
      
      protected function buildSlots(param1:Armature, param2:String, param3:String) : void
      {
         var _loc4_:SlotData = null;
         var _loc14_:Slot = null;
         var _loc10_:Bone = null;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc15_:DisplayData = null;
         var _loc12_:Armature = null;
         var _loc13_:SkinData = param1.armatureData.getSkinData(param2);
         if(!_loc13_)
         {
            return;
         }
         param1.armatureData.setSkinData(param2);
         var _loc6_:Array = [];
         var _loc11_:Vector.<SlotData> = param1.armatureData.slotDataList;
         var _loc5_:Object = {};
         _loc9_ = 0;
         while(_loc9_ < _loc11_.length)
         {
            _loc6_.length = 0;
            _loc4_ = _loc11_[_loc9_];
            _loc10_ = param1.getBone(_loc4_.parent);
            if(_loc10_)
            {
               _loc14_ = generateSlot();
               _loc14_.initWithSlotData(_loc4_);
               _loc10_.addSlot(_loc14_);
               _loc7_ = int(_loc4_.displayDataList.length);
               while(_loc7_--)
               {
                  switch((_loc15_ = _loc4_.displayDataList[_loc7_]).type)
                  {
                     case "armature":
                        _loc12_ = buildArmatureUsingArmatureDataFromTextureAtlas(param1.__dragonBonesData,param1.__dragonBonesData.getArmatureDataByName(_loc15_.name),param3,param2);
                        _loc6_[_loc7_] = _loc12_;
                        break;
                     case "image":
                        _loc6_[_loc7_] = getTextureDisplay(_loc15_.name,param3,_loc15_.pivot.x,_loc15_.pivot.y);
                  }
               }
               for each(var _loc8_:Object in _loc6_)
               {
                  if(_loc8_)
                  {
                     if(_loc8_ is Armature)
                     {
                        _loc8_ = (_loc8_ as Armature).display;
                     }
                     if(_loc8_.hasOwnProperty("name"))
                     {
                        try
                        {
                        }
                        catch(err:Error)
                        {
                        }
                        continue;
                     }
                  }
               }
               _loc5_[_loc4_.name] = _loc6_.concat();
               _loc14_.displayList = _loc6_;
               _loc14_.changeDisplay(_loc4_.displayIndex);
            }
            _loc9_++;
         }
         param1.addSkinList(param2,_loc5_);
      }
      
      public function addSkinToArmature(param1:Armature, param2:String, param3:String) : void
      {
         var _loc4_:SlotData = null;
         var _loc16_:* = null;
         var _loc11_:Bone = null;
         var _loc6_:Vector.<DisplayData> = undefined;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc15_:DisplayData = null;
         var _loc13_:Armature = null;
         var _loc14_:SkinData = param1.armatureData.getSkinData(param2);
         if(!_loc14_ || !param3)
         {
            return;
         }
         var _loc5_:Array = [];
         var _loc12_:Vector.<SlotData> = param1.armatureData.slotDataList;
         var _loc10_:Object = {};
         _loc9_ = 0;
         while(_loc9_ < _loc12_.length)
         {
            _loc5_.length = 0;
            _loc4_ = _loc12_[_loc9_];
            _loc11_ = param1.getBone(_loc4_.parent);
            if(_loc11_)
            {
               _loc7_ = 0;
               if(_loc9_ >= _loc14_.slotDataList.length)
               {
                  _loc7_ = 0;
               }
               else
               {
                  _loc6_ = _loc14_.slotDataList[_loc9_].displayDataList;
                  _loc7_ = int(_loc6_.length);
               }
               while(_loc7_--)
               {
                  switch((_loc15_ = _loc6_[_loc7_]).type)
                  {
                     case "armature":
                        _loc13_ = buildArmatureUsingArmatureDataFromTextureAtlas(param1.__dragonBonesData,param1.__dragonBonesData.getArmatureDataByName(_loc15_.name),param3,param2);
                        _loc5_[_loc7_] = _loc13_;
                        break;
                     case "image":
                        var _temp_7:* = _loc5_;
                        var _temp_6:* = _loc7_;
                        _loc15_.name;
                        param3;
                        _loc15_.pivot.x;
                        _temp_7[_temp_6] = _loc15_.pivot.y;
                  }
               }
               for each(var _loc8_:Object in _loc5_)
               {
                  if(_loc8_ is Armature)
                  {
                     _loc8_ = (_loc8_ as Armature).display;
                  }
                  if(_loc8_.hasOwnProperty("name"))
                  {
                     try
                     {
                        _loc8_["name"] = _loc16_.name;
                     }
                     catch(err:Error)
                     {
                     }
                  }
               }
               _loc10_[_loc4_.name] = _loc5_.concat();
            }
            _loc9_++;
         }
         param1.addSkinList(param2,_loc10_);
      }
      
      public function parseData(param1:ByteArray, param2:String = null) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         var _loc4_:DecompressedData = DataSerializer.decompressData(param1);
         var _loc3_:DragonBonesData = DataParser.parseData(_loc4_.dragonBonesData);
         _loc4_.name = param2 || _loc3_.name;
         _loc4_.addEventListener("complete",parseCompleteHandler);
         _loc4_.parseTextureAtlasBytes();
         addSkeletonData(_loc3_,param2);
      }
      
      protected function parseCompleteHandler(param1:Event) : void
      {
         var _loc3_:DecompressedData = param1.target as DecompressedData;
         _loc3_.removeEventListener("complete",parseCompleteHandler);
         var _loc2_:Object = generateTextureAtlas(_loc3_.textureAtlas,_loc3_.textureAtlasData);
         addTextureAtlas(_loc2_,_loc3_.name);
         _loc3_.dispose();
         this.dispatchEvent(new Event("complete"));
      }
      
      protected function generateTextureAtlas(param1:Object, param2:Object) : ITextureAtlas
      {
         return null;
      }
      
      protected function generateArmature() : Armature
      {
         return null;
      }
      
      protected function generateFastArmature() : FastArmature
      {
         return null;
      }
      
      protected function generateSlot() : Slot
      {
         return null;
      }
      
      protected function generateFastSlot() : FastSlot
      {
         return null;
      }
      
      protected function generateDisplay(param1:Object, param2:String, param3:Number, param4:Number) : Object
      {
         return null;
      }
   }
}

import dragonBones.objects.ArmatureData;
import dragonBones.objects.DragonBonesData;

class BuildArmatureDataPackage
{
   
   public var dragonBonesDataName:String;
   
   public var dragonBonesData:DragonBonesData;
   
   public var armatureData:ArmatureData;
   
   public var textureAtlasName:String;
   
   public function BuildArmatureDataPackage()
   {
      super();
   }
}
