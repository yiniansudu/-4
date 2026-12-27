package com.game.net
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import modules.ApplicationFacade;
   
   public class BundleLoader extends EventDispatcher
   {
      
      public static const COMPLETE:String = "loadcomplete";
      
      private var _urls:Vector.<String>;
      
      private var ass:AssetManager;
      
      private var _total:uint;
      
      private var _nowShowUrl:String;
      
      public function BundleLoader()
      {
         super();
         _urls = new Vector.<String>();
         ass = AssetManager.getIns();
      }
      
      public function add(param1:String, param2:String) : void
      {
         if(_urls.indexOf(param1) != -1)
         {
            SimpleTextLog.getIns().log("REAL_BUNDLE_SKIP " + param1);
            return;
         }
         _urls.push(param1);
         SimpleTextLog.getIns().log("REAL_BUNDLE_ADD " + param1 + " type=" + param2);
         ass.addAssets(param1,param2,onPreAssetsLoadComplete,onPreAssetsLoadProgress,0,0,onPreAssetsLoadError);
         SimpleTextLog.getIns().log2("add====",param1);
         ApplicationFacade.getInstance().sendNotification("nfLoadingAssets","tip");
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
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",rest);
         }
      }
      
      protected function onPreAssetsLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var _loc3_:int = int(_urls.indexOf(_loc2_.url));
         if(_loc3_ != -1)
         {
            _urls.splice(_loc3_,1);
         }
         SimpleTextLog.getIns().log("REAL_BUNDLE_DONE " + _loc2_.url + " left=" + _urls.length + " remain=" + JSON.stringify(_urls));
         _nowShowUrl = null;
         if(_urls.length == 0)
         {
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[1,0,_total]);
            dispatchEvent(new Event("loadcomplete"));
         }
         else
         {
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[1,_urls.length,_total]);
         }
      }

      protected function onPreAssetsLoadError(... rest) : void
      {
         var item:AssetItem = rest[0] as AssetItem;
         if(!item)
         {
            return;
         }
         var index:int = int(_urls.indexOf(item.url));
         if(index != -1)
         {
            _urls.splice(index,1);
         }
         SimpleTextLog.getIns().log("REAL_BUNDLE_FAIL " + item.url + " left=" + _urls.length);
         _nowShowUrl = null;
         if(_urls.length == 0)
         {
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[1,0,_total]);
            dispatchEvent(new Event("loadcomplete"));
         }
         else
         {
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[1,_urls.length,_total]);
         }
      }
      
      public function start() : void
      {
         _total = _urls.length;
         SimpleTextLog.getIns().log("REAL_BUNDLE_START total=" + _total + " urls=" + JSON.stringify(_urls));
         ass.startLoadReadyAssets();
      }
      
      public function destroy() : void
      {
         _urls = null;
      }
   }
}

