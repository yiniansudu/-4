package com.game.net
{
   import devlocal.OnlyLocal;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.engine.utils.SwfParser;
   import com.game.net.interfaceClass.IQueueVO;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.HTTPStatusEvent;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.system.*;
   import flash.utils.ByteArray;
   import flash.utils.clearInterval;
   import flash.utils.clearTimeout;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class AssetLoader extends QueueServiceBase
   {
      
      public static var ID:int = 1;
      
      public static const ASSET_ITEM_READY:String = "ASSET_ITEM_READY";
      
      private var _urlLoader:URLLoader;
      
      private var _bytesLen:Array;
      
      private var byte:ByteArray;
      
      private var loader:Loader;

      private var textureItem:AssetItem;
      private var usingVulnerabilityEffect:Boolean = false;
      
      public var name:String;
      
      private var _waitID:int;
      
      private var _lastLoadProgress:Number;
      
      private var _nowLoadProgress:Number;
      
      private var _inter:uint;
      private var _assetTimeout:uint;
      private var _assetTimeoutId:int = -1;
      private var _assetTimeoutPhase:String;
      private static const ASSET_TIMEOUT_MS:int = 30000;
      
      public function AssetLoader()
      {
         super();
         _bytesLen = [];
         initUrlLoader();
      }

      private function initUrlLoader() : void
      {
         _urlLoader = new URLLoader();
         _urlLoader.dataFormat = "binary";
         _urlLoader.addEventListener("ioError",onIoError);
         _urlLoader.addEventListener("securityError",onSecurityError);
         _urlLoader.addEventListener("progress",onLoadProgress);
         _urlLoader.addEventListener("complete",onUrlLoaderComplete);
         _urlLoader.addEventListener("open",onOpen);
      }
      
      private function onOpen(param1:Event) : void
      {
         _waitID = -1;
      }
      
      private function onHTTP_RESPONSE_STATUS(param1:HTTPStatusEvent) : void
      {
      }
      
      private function onHTTP_STATUS(param1:HTTPStatusEvent) : void
      {
      }
      
      private function onUrlLoaderComplete(param1:Event) : void
      {
         if(param1.currentTarget !== _urlLoader || !_queueList.length)
         {
            return;
         }
         var _loc2_:Number = Number(NaN);
         var _loc5_:SwfParser = null;
         var _loc4_:Array = null;
         if(_inter)
         {
            clearInterval(_inter);
         }
         var _loc3_:int = int(_urlLoader.bytesLoaded);
         var _loc6_:int = int(_urlLoader.bytesTotal);
         _urlLoader.close();
         clearAssetTimeout();
         var _loc7_:String;
         try
         {
            switch(_loc7_ = AssetItem(this._queueList[0]).type)
            {
               case "swf":
                  if(_loc3_ != _loc6_)
                  {
                     SimpleTextLog.getIns().log("加载完的数据与实际不符" + this._queueList[0].url,"tt=" + _loc3_ + "__" + _loc6_);
                     handleError();
                     return;
                  }
                  // 明王咒印·易伤的本地副本是网页占位文件。不能把它送进 AIR 执行。
                  // 只替换视觉素材，保留原请求、缓存键、完成回调和战斗参数。
                  if(_queueList[0].url == "assets/buff/190106/1.swf" && SwfParser.isWebPlaceholder(_urlLoader.data))
                  {
                     if(usingVulnerabilityEffect)
                     {
                        failCurrentAsset("易伤替代素材也是占位文件");
                        return;
                     }
                     usingVulnerabilityEffect = true;
                     SimpleTextLog.getIns().log("BUFF_VISUAL_FALLBACK 190106 -> 190083");
                     exectue2(_queueList[0],"assets/buff/190083/1.swf");
                     return;
                  }
                  _loc2_ = getTimer();
                  _loc5_ = new SwfParser();
                  _loc5_.SwfSymbolClassParser(_urlLoader.data,AssetItem(this._queueList[0]).url,_urlLoader.bytesLoaded,_urlLoader.bytesTotal);
                  if(_loc5_.completed == false)
                  {
                     SimpleTextLog.getIns().log("SWF 结构解析未完成，按有限重试处理：",_queueList[0].url);
                     handleError();
                     return;
                  }
                  _loc4_ = _loc5_.getSymbolClassLink();
                  if(usingVulnerabilityEffect && (!_loc4_ || _loc4_.indexOf("ef") < 0))
                  {
                     failCurrentAsset("易伤替代素材缺少 ef");
                     return;
                  }
                  AssetItem(this._queueList[0]).setClassLink(_loc4_);
                  handTexture();
                  break;
               case "sound":
                  handTexture();
                  break;
               case "bytes":
                  handBytes();
                  break;
               case "pic":
                  handTexture();
                  break;
               case "atlas":
                  handTexture();
                  break;
               case "fz":
                  handFz();
                  break;
               default:
                  handleComplete();
            }
         }
         catch(error:Error)
         {
            failCurrentAsset("处理异常 " + error.errorID + ":" + error.message);
         }
      }
      
      private function onLoadProgress(param1:ProgressEvent) : void
      {
         _nowLoadProgress = param1.bytesLoaded;
         if(this._queueList[0].onProgressFunc != null)
         {
            this._queueList[0].onProgressFunc.call(null,param1.bytesLoaded / param1.bytesTotal,this._queueList.length,this._total,this._queueList[0]);
         }
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
         clearAssetTimeout();
         LocalHold.getSwfData(this._queueList[0].url);
         SimpleTextLog.getIns().log("onIoError: ",param1.text + "_" + this._queueList[0].url);
         handleError();
         if(_inter)
         {
            clearInterval(_inter);
         }
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         clearAssetTimeout();
         SimpleTextLog.getIns().log("安全沙箱的问题，不能垮域加载：" + this._queueList[0].url);
         var _loc2_:IQueueVO = this._queueList[0];
         _loc2_.errorTotalNum = 4;
         handleError();
      }
      
      public function load(param1:Vector.<IQueueVO>) : void
      {
         this._queueList = this._queueList.concat(param1);
         _total = this._queueList.length;
         LocalHold.showMsg("有" + JSON.stringify(_queueList));
         start();
      }
      
      override protected function exectue(param1:IQueueVO) : void
      {
         _bytesLen = [];
         _lastLoadProgress = -1;
         _nowLoadProgress = -1;
         if(AssetItem(param1).type == "bytes")
         {
            LocalHold.showMsg("BYTE_START " + param1.url);
         }
         usingVulnerabilityEffect = false;
         _waitID = AssetItem(param1).id;
         SimpleTextLog.getIns().log("RESOURCE_REQUEST_START " + param1.url + " id=" + _waitID);
         armAssetTimeout(param1,"request");
         _urlLoader.load(OnlyLocal.request(param1.url));
         if(_inter)
         {
            clearInterval(_inter);
         }
      }
      
      private function exectue2(param1:IQueueVO, param2:String) : void
      {
         _bytesLen = [];
         _lastLoadProgress = -1;
         _nowLoadProgress = -1;
         _waitID = AssetItem(param1).id;
         armAssetTimeout(param1,"request");
         _urlLoader.load(OnlyLocal.request(param2));
         if(_inter)
         {
            clearInterval(_inter);
         }
      }
      
      private function checkHasOpen() : void
      {
         if(_lastLoadProgress == _nowLoadProgress)
         {
            stopLoadCurren();
            if(_queueList.length > 0)
            {
               exectue2(_queueList[0],_queueList[0].url + "?r=" + Math.random());
            }
            return;
         }
         _lastLoadProgress = _nowLoadProgress;
      }
      
      override public function showReadyItem(param1:IQueueVO) : void
      {
         if(param1.url.indexOf("team_level133_V374.swf") != -1)
         {
            param1;
         }
         if(param1.onCompleteFunc != null)
         {
            param1.onCompleteFunc.call(null,param1,this._queueList.length);
         }
      }
      
      public function get length() : uint
      {
         return this._queueList.length;
      }

      override protected function handleErrorEvent(param1:IQueueVO) : void
      {
         var item:AssetItem = param1 as AssetItem;
         if(item && item.onErrorFunc != null)
         {
            try
            {
               item.onErrorFunc.call(null,item);
            }
            catch(error:Error)
            {
               SimpleTextLog.getIns().log("资源失败回调异常：",item.url + "_" + error.message);
            }
         }
      }
      
      private function handTexture() : void
      {
         var _loc1_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         _bytesLen = [];
         byte = _urlLoader.data as ByteArray;
         byte.position = 0;
         var _loc7_:ByteArray = new ByteArray();
         byte.readBytes(_loc7_,0,3);
         var _loc3_:String = "";
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc1_ = _loc7_.readByte();
            _loc3_ += String.fromCharCode(_loc1_);
            _loc8_++;
         }
         _loc7_.clear();
         if(_loc3_ == "mod")
         {
            _loc5_ = byte.readShort();
            _loc2_ = 5;
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc4_ = byte.readInt();
               _bytesLen.push(_loc4_);
               _loc2_ += 4;
               _loc2_ += _loc4_;
               _loc6_++;
            }
            if(byte.length != _loc2_)
            {
               SimpleTextLog.getIns().log("模块资源长度校验失败，按有限重试处理：",_queueList[0].url);
               handleError();
               return;
            }
            parse();
         }
         else
         {
            loadTexture(byte);
         }
      }
      
      private function parse() : void
      {
         var _loc1_:ByteArray = new ByteArray();
         var _loc3_:int = int(_bytesLen.shift());
         var _loc2_:int = int(_bytesLen.shift());
         var _loc5_:ByteArray = new ByteArray();
         byte.readBytes(_loc5_,0,_loc3_);
         _loc5_.inflate();
         var _loc4_:String = _loc5_.toString();
         AssetItem(this._queueList[0]).addXml(_loc4_);
         byte.readBytes(_loc1_,0,_loc2_);
         _loc1_.inflate();
         loadTexture(_loc1_);
         _loc4_ = null;
         _loc5_.clear();
         _loc5_ = null;
         _loc1_.clear();
         _loc1_ = null;
      }
      
      private function loadTexture(param1:ByteArray) : void
      {
         LocalHold.showMsg("handTexture " + this._queueList[0].url + " param1.length: " + param1.length);
         var lContext:* = new LoaderContext();
         lContext.allowCodeImport = true;
         lContext.applicationDomain = new ApplicationDomain();
         textureItem = AssetItem(_queueList[0]);
         SimpleTextLog.getIns().log("RESOURCE_DECODE_START " + textureItem.url + " id=" + textureItem.id);
         armAssetTimeout(textureItem,"decode");
         loader = new Loader();
         loader.contentLoaderInfo.addEventListener("complete",onLoaderComplete);
         loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,onLoaderIoError);
         loader.contentLoaderInfo.addEventListener(SecurityErrorEvent.SECURITY_ERROR,onLoaderSecurityError);
         try
         {
            loader.loadBytes(param1,lContext);
         }
         catch(error:Error)
         {
            onLoaderDecodeError(loader.contentLoaderInfo,error.message);
         }
         param1.clear();
         param1 = null;
         lContext = null;
      }
      
      private function handFz() : void
      {
         var _loc1_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:ByteArray = null;
         var _loc5_:Object = null;
         _loc6_ = 0;
         _loc9_ = 0;
         var _loc4_:ByteArray = null;
         _bytesLen = [];
         byte = _urlLoader.data as ByteArray;
         var _loc8_:ByteArray = new ByteArray();
         byte.readBytes(_loc8_,0,3);
         var _loc3_:String = "";
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc1_ = _loc8_.readByte();
            _loc3_ += String.fromCharCode(_loc1_);
            _loc9_++;
         }
         _loc8_.clear();
         if(_loc3_ == "mod")
         {
            _loc6_ = byte.readShort();
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _bytesLen.push(byte.readInt());
               _loc7_++;
            }
            parseFz();
         }
         else
         {
            _loc2_ = byte;
            _loc2_.position = 0;
            _loc5_ = _loc2_.readObject();
            _loc6_ = int(_loc5_.fn);
            _loc9_ = 0;
            while(_loc9_ < _loc6_)
            {
               _loc5_ = _loc2_.readObject();
               ByteArray(_loc5_).inflate();
               _loc5_ = ByteArray(_loc5_).readObject();
               if(_loc5_.ver == 2)
               {
                  _loc4_ = _loc5_.data;
                  _loc4_.uncompress("lzma");
                  AssetItem(this._queueList[0]).buildFZItem(_loc5_.name,_loc4_.readObject(),_loc5_.xmlObj);
                  AssetItem(this._queueList[0]).buildFZItem("version",2);
               }
               _loc9_++;
            }
         }
         handleComplete();
      }
      
      private function handBytes() : void
      {
         LocalHold.showMsg("BYTE_DONE " + this._queueList[0].url + " len=" + ByteArray(_urlLoader.data).length);
         AssetItem(this._queueList[0]).data = _urlLoader.data;
         handleComplete();
      }
      
      public function removeCache(param1:String) : void
      {
         _list[param1] = null;
      }
      
      private function parseFz() : void
      {
         var _loc1_:ByteArray = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:ByteArray = null;
         var _loc2_:ByteArray = null;
         _loc7_ = 0;
         var arr:Array = [];
         while(_loc7_ < _bytesLen.length)
         {
            _loc1_ = new ByteArray();
            _loc3_ = int(_bytesLen[_loc7_]);
            byte.readBytes(_loc1_,0,_loc3_);
            _loc1_.inflate();
            _loc5_ = _loc1_.readShort();
            _loc4_ = new ByteArray();
            _loc1_.readBytes(_loc4_,0,_loc5_);
            _loc6_ = _loc4_.readUTF();
            _loc4_.clear();
            _loc2_ = new ByteArray();
            _loc1_.readBytes(_loc2_);
            _loc1_.clear();
            AssetItem(this._queueList[0]).buildFZItem(_loc6_,_loc2_.toString());
            LocalHold.write(_loc2_.toString(),_loc6_);
            arr.push(_loc6_);
            _loc7_++;
         }
         LocalHold.read(AssetItem(this._queueList[0]),arr);
         _bytesLen.splice(0,_bytesLen.length);
         _loc1_ = null;
      }
      
      private function onLoaderComplete(param1:Event) : void
      {
         var info:LoaderInfo = LoaderInfo(param1.currentTarget);
         info.removeEventListener("complete",onLoaderComplete);
         info.removeEventListener(IOErrorEvent.IO_ERROR,onLoaderIoError);
         info.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,onLoaderSecurityError);
         // 取消后旧解码事件不能推进新队首，即便两次请求的 URL 相同。
         if(!loader || info !== loader.contentLoaderInfo || !_queueList.length || textureItem !== _queueList[0])
         {
            return;
         }
         var item:AssetItem = textureItem;
         clearAssetTimeout();
         textureItem = null;
         loader = null;
         LocalHold.showMsg("SWF_LOADER_DONE " + item.url);
         var _loc3_:String = item.type;
         item.data = info.content;
         try
         {
            if(_loc3_ == "pic")
            {
               item.buildPic();
               // 只取消本地图标的主动 GC 提示。宿主仍持有 Bitmap，正常卸载及缓存生命周期不变。
               var iconPath:String = item.url;
               var localIcon:Boolean = iconPath.indexOf("assets/icon/") == 0 && iconPath.substr(-4) == ".png";
               info.loader.unloadAndStop(!localIcon);
            }
            else if(_loc3_ == "atlas")
            {
               item.buildTextureAltas();
            }
            else
            {
               item.buildSwf(info);
            }
            handleComplete();
         }
         catch(error:Error)
         {
            failCurrentAsset("解码完成处理异常 " + error.errorID + ":" + error.message);
         }
      }

      private function onLoaderIoError(param1:IOErrorEvent) : void
      {
         onLoaderDecodeError(LoaderInfo(param1.currentTarget),param1.text);
      }

      private function onLoaderSecurityError(param1:SecurityErrorEvent) : void
      {
         onLoaderDecodeError(LoaderInfo(param1.currentTarget),param1.text);
      }

      private function onLoaderDecodeError(param1:LoaderInfo, param2:String) : void
      {
         if(!loader || param1 !== loader.contentLoaderInfo || !_queueList.length || textureItem !== _queueList[0])
         {
            return;
         }
         param1.removeEventListener("complete",onLoaderComplete);
         param1.removeEventListener(IOErrorEvent.IO_ERROR,onLoaderIoError);
         param1.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,onLoaderSecurityError);
         SimpleTextLog.getIns().log("素材解码失败，重试或跳过当前资源：",textureItem.url + "_" + param2);
         clearAssetTimeout();
         textureItem = null;
         loader = null;
         handleError();
      }

      private function armAssetTimeout(item:IQueueVO, phase:String) : void
      {
         clearAssetTimeout();
         _assetTimeoutId = AssetItem(item).id;
         _assetTimeoutPhase = phase;
         _assetTimeout = setTimeout(onAssetTimeout,ASSET_TIMEOUT_MS,_assetTimeoutId,phase);
      }

      private function clearAssetTimeout() : void
      {
         if(_assetTimeout)
         {
            clearTimeout(_assetTimeout);
         }
         _assetTimeout = 0;
         _assetTimeoutId = -1;
         _assetTimeoutPhase = null;
      }

      private function onAssetTimeout(itemId:int, phase:String) : void
      {
         _assetTimeout = 0;
         if(!_queueList.length || !_isLoading || AssetItem(_queueList[0]).id != itemId ||
            _assetTimeoutId != itemId || _assetTimeoutPhase != phase)
         {
            return;
         }
         SimpleTextLog.getIns().log("资源加载阶段超时，将按既有策略重试：",AssetItem(_queueList[0]).url + " phase=" + phase);
         failCurrentAsset("阶段超时 phase=" + phase);
      }

      private function failCurrentAsset(reason:String) : void
      {
         if(!_queueList.length)
         {
            return;
         }
         SimpleTextLog.getIns().log("资源加载失败收敛：",AssetItem(_queueList[0]).url + "_" + reason);
         stopLoadCurren();
         handleError();
      }
      
      override protected function handleComplete() : void
      {
         clearAssetTimeout();
         if(_bytesLen.length > 0)
         {
            return;
         }
         if(byte)
         {
            byte.clear();
            byte = null;
         }
         _bytesLen.length = 0;
         _urlLoader.data = null;
         super.handleComplete();
      }
      
      override public function showReadyItemFromSame(param1:IQueueVO, param2:IQueueVO) : void
      {
         var _loc3_:String = AssetItem(this._queueList[0]).type;
         if(AssetItem(param1).type == "bytes")
         {
            LocalHold.showMsg("BYTE_CACHE " + param1.url);
         }
         switch(_loc3_)
         {
            case "swf":
            case "sound":
               AssetItem(param1).loaderInfo = AssetItem(param2).loaderInfo;
               break;
            case "pic":
               AssetItem(param1).bitmap = AssetItem(param2).bitmap;
         }
         AssetItem(param1).data = AssetItem(param2).data;
         AssetItem(param1).setClassLink(AssetItem(param2).classLink);
         handleSameComplete();
      }
      
      public function getCache(param1:String) : AssetItem
      {
         return _list[param1];
      }
      
      public function removeDestroyed() : void
      {
         for each(var _loc1_ in _list)
         {
            if(_loc1_.isRemove)
            {
               _list[_loc1_.url] = null;
               delete _list[_loc1_.url];
            }
         }
      }
      
      public function push(param1:AssetItem) : void
      {
         stopLoadCurren();
         add(param1);
      }
      
      public function unloadByUrl(param1:String) : void
      {
         var _loc2_:int = 0;
         if(_queueList.length > 0 && _queueList[0].url == param1)
         {
            stopLoadCurren();
            this.start();
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < _queueList.length)
            {
               if(_queueList[_loc2_].url == param1)
               {
                  _queueList.splice(_loc2_,1);
                  break;
               }
               _loc2_++;
            }
         }
      }
      
      public function stopLoadCurren() : void
      {
         clearAssetTimeout();
         _urlLoader.removeEventListener("ioError",onIoError);
         _urlLoader.removeEventListener("securityError",onSecurityError);
         _urlLoader.removeEventListener("progress",onLoadProgress);
         _urlLoader.removeEventListener("complete",onUrlLoaderComplete);
         _urlLoader.removeEventListener("open",onOpen);
         try
         {
            _urlLoader.close();
         }
         catch(error:Error)
         {
         }
         initUrlLoader();
         textureItem = null;
         if(loader)
         {
            loader.contentLoaderInfo.removeEventListener("complete",onLoaderComplete);
            loader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,onLoaderIoError);
            loader.contentLoaderInfo.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,onLoaderSecurityError);
            try
            {
               loader.close();
            }
            catch(error:Error)
            {
            }
         }
         loader = null;
         _isLoading = false;
      }
      
      public function unload() : void
      {
         stopLoadCurren();
         _queueList.splice(0,_queueList.length);
      }
      
      override protected function checkCache(param1:IQueueVO) : IQueueVO
      {
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(param1.url);
         if(_loc2_ && _loc2_.isRemove == false && _loc2_.isReady)
         {
            return _loc2_;
         }
         return null;
      }
   }
}

