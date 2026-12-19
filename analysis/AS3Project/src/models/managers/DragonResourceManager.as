package models.managers
{
   import com.game.utils.Singleton;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import dragonBones.objects.DataParser;
   import dragonBones.objects.DragonBonesData;
   import dragonBones.textures.NativeTextureAtlas;
   import flash.display.BitmapData;
   import flash.utils.ByteArray;
   import models.proxys.DragonFactory;
   
   public class DragonResourceManager extends Singleton
   {
      
      public var res:Object = {};
      
      private var _battles:Array = [];
      
      public function DragonResourceManager()
      {
         super();
      }
      
      public static function getIns() : DragonResourceManager
      {
         return Singleton.getIns(DragonResourceManager);
      }
      
      public function buildRes(param1:String, param2:ByteArray, param3:Function = null) : void
      {
         if(this.res[param1])
         {
            this.res[param1][0].addCb(param3);
            return;
         }
         var _loc4_:NativeFactory = new DragonFactory(param3);
         _loc4_.parseData(param2);
         _loc4_.fillBitmapSmooth = true;
         _loc4_.useBitmapDataTexture = true;
         this.res[param1] = [_loc4_,null,null];
      }
      
      public function build3(param1:String, param2:String, param3:String, param4:BitmapData) : void
      {
         var _loc6_:DragonFactory = null;
         var _loc8_:Object = null;
         var _loc7_:DragonBonesData = null;
         var _loc5_:NativeTextureAtlas = null;
         if(!this.res[param1])
         {
            _loc6_ = new DragonFactory(null);
            _loc8_ = JSON.parse(param2);
            _loc7_ = DataParser.parseData(_loc8_);
            _loc5_ = new NativeTextureAtlas(param4,JSON.parse(param3));
            _loc6_.fillBitmapSmooth = true;
            _loc6_.addSkeletonData(_loc7_);
            _loc6_.addTextureAtlas(_loc5_);
            this.res[param1] = [_loc6_,null,null];
            _loc6_.isComplete = true;
         }
      }
      
      public function build13(param1:String, param2:Function = null) : void
      {
         var _loc3_:DragonFactory = null;
         if(!this.res[param1])
         {
            _loc3_ = new DragonFactory(null);
            this.res[param1] = [_loc3_,null,null];
            _loc3_.build13(param1,param2);
         }
         else
         {
            this.res[param1][0].wait(param2);
         }
      }
      
      public function getAllReady() : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:Boolean = true;
         for each(var _loc1_:Array in res)
         {
            if(_loc1_[0] && _loc1_[0].isComplete == false)
            {
               _loc3_ = false;
            }
            else if(!_loc1_[0])
            {
               _loc3_ = false;
            }
         }
         return _loc3_;
      }
      
      public function getArmature(param1:String, param2:String = "res") : Armature
      {
         if(!this.res[param1])
         {
            return null;
         }
         if(!this.res[param1][0].isComplete)
         {
            return null;
         }
         return this.res[param1][0].buildArmature(param2);
      }
      
      public function getFactory(param1:String) : NativeFactory
      {
         if(!this.res[param1])
         {
            return null;
         }
         if(!this.res[param1][0])
         {
            return null;
         }
         return this.res[param1][0];
      }
      
      public function getFactoryReady(param1:String) : Boolean
      {
         if(!this.res[param1])
         {
            return false;
         }
         if(!this.res[param1][0])
         {
            return false;
         }
         if(!this.res[param1][0].isComplete)
         {
            return false;
         }
         return true;
      }
      
      public function dispose(param1:String) : void
      {
         var _loc2_:NativeFactory = null;
         if(this.res[param1])
         {
            _loc2_ = this.res[param1][0];
            _loc2_.dispose();
            delete this.res[param1];
         }
         this.res;
      }
      
      public function destroy() : void
      {
         for(var _loc1_:String in res)
         {
            this.dispose(_loc1_);
            delete res[_loc1_];
         }
      }
      
      public function addBattleDisposeUrl(param1:String) : void
      {
         if(!_battles)
         {
            _battles = [];
         }
         _battles.push(param1);
      }
      
      public function disposeBattleUrl() : void
      {
         var _loc1_:int = 0;
         if(!_battles)
         {
            _battles = [];
         }
         _loc1_ = 0;
         while(_loc1_ < _battles.length)
         {
            dispose(_battles[_loc1_]);
            _loc1_++;
         }
         _battles = null;
      }
   }
}

