package com.game.engine.character
{
   import com.game.engine.textures.Texture;
   import com.game.utils.Singleton;
   import flash.display.BitmapData;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   
   public class CollideBoxAssetsManager extends Singleton
   {
      
      private var _hitLoaderInfoDic:Dictionary;
      
      private var _hitBoxesDic:Dictionary;
      
      public function CollideBoxAssetsManager()
      {
         super();
         _hitLoaderInfoDic = new Dictionary();
         _hitBoxesDic = new Dictionary();
      }
      
      public static function getIns() : CollideBoxAssetsManager
      {
         return Singleton.getIns(CollideBoxAssetsManager);
      }
      
      public function initHitBox(param1:LoaderInfo, param2:String) : void
      {
         if(!_hitLoaderInfoDic[param2])
         {
            _hitLoaderInfoDic[param2] = param1;
         }
      }
      
      public function getHitBoxs(param1:String, param2:String, param3:Number) : Object
      {
         var _loc4_:Class = null;
         var _loc7_:MovieClip = null;
         var _loc6_:Vector.<Texture> = undefined;
         var _loc5_:Vector.<Texture> = undefined;
         if(!_hitBoxesDic[param1])
         {
            _hitBoxesDic[param1] = new Dictionary();
         }
         if(!_hitBoxesDic[param1][param2])
         {
            try
            {
               _loc4_ = _hitLoaderInfoDic[param1].applicationDomain.getDefinition(param2) as Class;
            }
            catch(err:Error)
            {
               return null;
            }
            try
            {
               _loc7_ = new _loc4_();
               _loc6_ = Texture.drawMcToTextures(_loc7_);
            }
            catch(err:Error)
            {
               throw new Error("@ url:" + param1 + " name:" + param2 + "\t" + err);
            }
            _loc5_ = Texture.drawMcToTextures(_loc7_,true,-1);
            _hitBoxesDic[param1][param2] = {};
            _hitBoxesDic[param1][param2]["1"] = _loc6_;
            _hitBoxesDic[param1][param2]["-1"] = _loc5_;
         }
         if(_hitBoxesDic[param1][param2] == null)
         {
            throw new Error("xx");
         }
         return _hitBoxesDic[param1][param2];
      }
      
      public function removeAll() : void
      {
         for(var _loc1_:String in _hitBoxesDic)
         {
            remove(_loc1_);
         }
         for(var _loc2_:String in _hitLoaderInfoDic)
         {
            delete _hitLoaderInfoDic[_loc2_];
         }
      }
      
      public function remove(param1:String) : void
      {
         for each(var _loc2_:Object in _hitBoxesDic[param1])
         {
            clearBitmapDatas(_loc2_["1"].arr);
            _loc2_["1"].rec = null;
            _loc2_["1"] = null;
            clearBitmapDatas(_loc2_["-1"]);
            _loc2_["-1"] = null;
         }
         delete _hitBoxesDic[param1];
      }
      
      private function clearBitmapDatas(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BitmapData = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            _loc2_.dispose();
            _loc2_ = null;
            _loc3_++;
         }
         param1.splice(0,param1.length);
         param1 = null;
      }
   }
}

