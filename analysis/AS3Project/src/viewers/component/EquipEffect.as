package viewers.component
{
   import dragonBones.Armature;
   import dragonBones.Bone;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import models.DragonParamLoader;
   import models.managers.DragonResourceManager;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import viewers.entitys.Entity;
   
   public class EquipEffect
   {
      
      private static var _id:int = 0;
      
      private var _normalUrl2:String;
      
      private var manArmature:Armature;
      
      private var ars:Vector.<Armature> = new Vector.<Armature>();
      
      private var id:int;
      
      protected var _deleted:Boolean;
      
      private var uvo:UserVO;
      
      private var par:DisplayObjectContainer;
      
      private var entity:Entity;
      
      private var _followManDir:Boolean;
      
      public function EquipEffect()
      {
         super();
         this.id = _id++;
      }
      
      public function get normalUrl() : String
      {
         return _normalUrl2;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(this._deleted)
         {
            return;
         }
         _loc2_ = 0;
         while(_loc2_ < this.ars.length)
         {
            this.ars[_loc2_].advanceTime(param1);
            if(this.entity && _followManDir)
            {
               if(this.ars[_loc2_].display.scaleX != this.entity.direction)
               {
                  this.ars[_loc2_].display.scaleX = this.entity.direction;
               }
            }
            _loc2_++;
         }
      }
      
      private function onFacComplete(param1:Object) : void
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc8_:Vector.<Bone> = undefined;
         var _loc10_:int = 0;
         var _loc2_:Bone = null;
         var _loc7_:int = 0;
         var _loc5_:Armature = null;
         var _loc3_:int = 0;
         if(this._deleted)
         {
            return;
         }
         var _loc9_:String = param1[0];
         if(_loc9_ == this._normalUrl2)
         {
            if(manArmature.armatureData)
            {
               _loc4_ = [];
               _loc6_ = int(this.uvo.currFashions[0]);
               _loc8_ = this.manArmature.getBones();
               _loc10_ = 0;
               while(_loc10_ < _loc8_.length)
               {
                  _loc2_ = _loc8_[_loc10_];
                  if(!_loc2_.childArmature)
                  {
                  }
                  if(_loc2_.name.indexOf("wq") > -1)
                  {
                     _loc4_.push(_loc2_);
                  }
                  _loc10_++;
               }
               _loc7_ = 0;
               while(_loc7_ < _loc4_.length)
               {
                  _loc5_ = DragonResourceManager.getIns().getArmature(_loc9_);
                  if(_loc5_)
                  {
                     if(_loc4_[_loc7_].display && _loc4_[_loc7_].display is DisplayObjectContainer)
                     {
                        _loc4_[_loc7_].display.addChild(_loc5_.display);
                        _loc3_ = int(_loc4_[_loc7_].name.slice(_loc4_[_loc7_].name.length - 1));
                        _loc5_.animation.gotoAndPlay("idle" + _loc3_);
                        this.ars.push(_loc5_);
                     }
                  }
                  _loc7_++;
               }
            }
         }
      }
      
      private function onEquipFacComplete(param1:Object) : void
      {
         var _loc2_:Armature = null;
         if(this._deleted)
         {
            return;
         }
         var _loc3_:String = param1[0];
         if(_loc3_ == this._normalUrl2)
         {
            _loc2_ = DragonResourceManager.getIns().getArmature(_loc3_);
            if(_loc2_)
            {
               this.par.addChild(_loc2_.display as DisplayObject);
               _loc2_.animation.gotoAndPlay("idle");
               if(this.uvo && uvo.charID == 20002)
               {
                  _loc2_.display.y -= 25;
               }
               this.ars.push(_loc2_);
            }
         }
      }
      
      public function showWeaponByDragon(param1:Armature, param2:UserVO, param3:int) : void
      {
         var _loc7_:ResourceVO = null;
         var _loc6_:Armature = null;
         _loc6_ = null;
         if(this._deleted)
         {
            return;
         }
         var _loc5_:Boolean = true;
         var _loc8_:String = null;
         var _loc4_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(param3);
         if(!_loc4_)
         {
            _loc5_ = false;
         }
         if(_loc5_)
         {
            _loc7_ = ResourceManager.getIns().getResourcesByID(_loc4_.resourceId);
            if(_loc7_ && _loc7_.battle)
            {
               _loc8_ = _loc7_.getEquipEffectURL();
            }
            else
            {
               _loc5_ = false;
            }
         }
         this.uvo = param2;
         this.manArmature = param1;
         if(_loc8_ && _loc5_)
         {
            if(_loc8_ == _normalUrl2)
            {
               return;
            }
            while(this.ars.length > 0)
            {
               _loc6_ = this.ars.shift();
               try
               {
                  _loc6_.display.parent.removeChild(_loc6_.display);
               }
               catch(error:Error)
               {
               }
               _loc6_.dispose();
            }
            _normalUrl2 = _loc8_;
            new DragonParamLoader(_normalUrl2,this.onFacComplete,3);
         }
         else
         {
            this._normalUrl2 = null;
            while(this.ars.length > 0)
            {
               _loc6_ = this.ars.shift();
               try
               {
                  _loc6_.display.parent.removeChild(_loc6_.display);
               }
               catch(error:Error)
               {
               }
               _loc6_.dispose();
            }
         }
      }
      
      public function showEquipByDragon(param1:DisplayObjectContainer, param2:UserVO, param3:int, param4:Entity) : void
      {
         var _loc8_:ResourceVO = null;
         var _loc7_:Armature = null;
         _loc7_ = null;
         this.entity = param4;
         if(this._deleted)
         {
            return;
         }
         var _loc6_:Boolean = true;
         var _loc9_:String = null;
         var _loc5_:EquipmentVo = ItemVoManager.getIns().getEquipmentVoById(param3);
         if(!_loc5_)
         {
            _loc6_ = false;
         }
         _followManDir = false;
         if(_loc6_)
         {
            _loc8_ = ResourceManager.getIns().getResourcesByID(_loc5_.resourceId);
            if(_loc8_ && _loc8_.battle)
            {
               _loc9_ = _loc8_.getEquipEffectURL();
               _followManDir = _loc8_.effectDirectionFlip == 1;
            }
            else
            {
               _loc6_ = false;
            }
         }
         this.uvo = param2;
         this.par = param1;
         if(_loc9_ && _loc6_)
         {
            if(_loc9_ == _normalUrl2)
            {
               return;
            }
            while(this.ars.length > 0)
            {
               _loc7_ = this.ars.shift();
               try
               {
                  _loc7_.display.parent.removeChild(_loc7_.display);
               }
               catch(error:Error)
               {
               }
               _loc7_.dispose();
            }
            _normalUrl2 = _loc9_;
            new DragonParamLoader(_normalUrl2,this.onEquipFacComplete,3);
         }
         else
         {
            this._normalUrl2 = null;
            while(this.ars.length > 0)
            {
               _loc7_ = this.ars.shift();
               try
               {
                  _loc7_.display.parent.removeChild(_loc7_.display);
               }
               catch(error:Error)
               {
               }
               _loc7_.dispose();
            }
         }
      }
      
      public function destroy() : void
      {
         this.uvo = null;
         this.manArmature = null;
         while(this.ars.length > 0)
         {
            this.ars.shift().dispose();
         }
         this.entity = null;
         _deleted = true;
      }
   }
}

