package com.game.net
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class AssetBundleLoader extends EventDispatcher
   {
      
      private var _urls:Vector.<String>;
      
      private var ass:AssetManager;
      
      private var _total:uint;
      
      private var _nowShowUrl:String;
      
      public function AssetBundleLoader()
      {
         super();
         _urls = new Vector.<String>();
         ass = AssetManager.getIns();
      }
      
      public function add(param1:String, param2:String) : void
      {
         if(_urls.indexOf(param1) != -1)
         {
            SimpleTextLog.getIns().log("BUNDLE_SKIP_DUP " + param1);
            return;
         }
         _urls.push(param1);
         ass.addAssets(param1,param2,onPreAssetsLoadComplete,onPreAssetsLoadProgress);
         SimpleTextLog.getIns().log2("AssetBundleLoader.add",param1);
      }
      
      protected function onPreAssetsLoadProgress(... rest) : void
      {
         var _loc3_:AssetItem = rest[3];
         if(!_nowShowUrl)
         {
            _nowShowUrl = _loc3_.url;
         }
         var _loc2_:Number = Number(rest[0]);
         if(_loc3_.url == _nowShowUrl)
         {
            rest[1] = _urls.length;
            rest[2] = _total;
         }
      }
      
      protected function onPreAssetsLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var _loc3_:int = _urls.indexOf(_loc2_.url);
         if(_loc2_.url == "../assets/fashionEffects/xianyu_wk_skeleton.json")
         {
            _loc3_;
         }
         if(_loc3_ != -1)
         {
            _urls.splice(_loc3_,1);
         }
         SimpleTextLog.getIns().log("BUNDLE_DONE " + _loc2_.url + " left=" + _urls.length);
         _nowShowUrl = null;
         if(_urls.length == 0)
         {
            dispatchEvent(new Event("complete"));
         }
      }
      
      public function start() : void
      {
         _total = _urls.length;
         ass.startLoadReadyAssets();
      }
      
      public function destroy() : void
      {
         _urls = null;
      }
   }
}

