package
{
   import devlocal.OnlyLocal;
   import com.bit101.components.Style;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.ContextMenuEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.UncaughtErrorEvent;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.system.Security;
   import flash.system.System;
   import flash.ui.ContextMenu;
   import flash.ui.ContextMenuItem;
   import flash.utils.getTimer;
   import flash.utils.getQualifiedClassName;
   import models.GameData;
   import models.TestUserManager;
   import models.managers.PlatformManager;
   import models.managers.RecordNewManager;
   import modules.ApplicationFacade;
   import modules.utils.Open4399Filter;
   import modules.utils.Unify;
   import open4399Tools.Open4399ToolsApi;
   import open4399Tools.events.Open4399ToolsEvent;
   import org.idream.pomelo.LocalData;
   import platforms.PlatformModelManager;
   import utils.BrowserInfo;
   import viewers.component.ProgressBarFlash;
   
   [SWF(width="940",height="590",backgroundColor="#000000",frameRate="30")]
   public class Preload extends MovieClip
   {
      
      public static var edit:Boolean;
      
      private var t:Number;
      
      public var loadingBar:ProgressBarFlash;
      
      public var _4399_function_store_id:String = "3885799f65acec467d97b4923caebaae";
      
      public var _4399_function_shop_id:String = "30ea6b51a23275df624b781c3eb43ac6";
      
      public var _4399_function_payMoney_id:String = "10f73c09b41d9f41e761232f5f322f38";
      
      private var localData:LocalData;
      
      private var open4399ToolsApi:Open4399ToolsApi;
      
      private var pathUrl:String = "";
      
      public function Preload()
      {
         LocalHold.showMsg("11231");
         localData = new LocalData("protos");
         open4399ToolsApi = Open4399ToolsApi.getInstance();
         super();
         try
         {
            Security.allowDomain("*");
         }
         catch(error:Error)
         {
         }
         if(stage)
         {
            init();
         }
         else
         {
            addEventListener("addedToStage",init);
         }
      }
      
      public function init(param1:Event = null) : void
      {
         var _loc2_:* = this.parent is Loader;
         if(_loc2_ == false)
         {
            this.initCan();
         }
         Unify.log("-----");
         Unify.log(_loc2_);
         Unify.log("-----");
      }
      
      private function getPathUrl(param1:String) : String
      {
         return pathUrl != "" ? pathUrl : param1;
      }
      
      private function initCan() : void
      {
         var bd:BitmapData;
         var bp:Bitmap;
         var params:Object;
         var portArr:Array;
         var ipArr:Array;
         var c:ContextMenu;
         var c1:ContextMenuItem;
         var c2:ContextMenuItem;
         var l:URLLoader;
         var info:String;
         var barr:Array;
         GameData.stage = this.stage;
         localData.delSo();
         bd = new BitmapData(10,1,false,0);
         bp = new Bitmap(bd);
         bp.width = 940;
         bp.height = 590;
         addChild(bp);
         t = getTimer();
         Style.fontName = "宋体";
         Style.embedFonts = false;
         Style.fontSize = 12;
         Style.setStyle("dark");
         SimpleTextLog.getIns().init(this.stage);
         params = this.root.loaderInfo.parameters;
         LocalHold.showMsg("params: " + JSON.stringify(params));
         if(params.hasOwnProperty("path"))
         {
            AssetsURL.PATH = getPathUrl(params.path);
            GameData.uid = Number(params.uid);
            GameData.token = params.token;
            GameData.port = params.port;
            GameData.ip = params.ip;
         }
         else
         {
            AssetsURL.PATH = getPathUrl("../");
            AssetsURL.PATH = getPathUrl("");
            portArr = new Array(3010,3011,3012);
            ipArr = new Array("42.62.106.2","42.62.106.3","42.62.106.6","42.62.106.7");
            ipArr = new Array("g1-zm4.4399zmxy.com","g2-zm4.4399zmxy.com","g3-zm4.4399zmxy.com","g4-zm4.4399zmxy.com","g5-zm4.4399zmxy.com","g6-zm4.4399zmxy.com");
            GameData.ip = ipArr[Math.floor(Math.random() * ipArr.length)];
            GameData.port = portArr[Math.floor(Math.random() * portArr.length)];
         }
         GameData.uid = 999;
         SimpleTextLog.getIns().log("AssetsURL.PATH=",AssetsURL.PATH);
         SimpleTextLog.getIns().log("uid",GameData.uid);
         SimpleTextLog.getIns().log("token",GameData.token);
         SimpleTextLog.getIns().log("port",GameData.port);
         SimpleTextLog.getIns().log("ip",GameData.ip);
         this.tabEnabled = false;
         this.tabChildren = false;
         GameData.STAGE_HEIGHT = 590;
         GameData.STAGE_WIDTH = 940;
         loadingBar = new ProgressBarFlash();
         addChild(loadingBar);
         loadingBar.x = GameData.STAGE_WIDTH / 2;
         loadingBar.y = GameData.STAGE_HEIGHT / 2;
         c = new ContextMenu();
         c1 = new ContextMenuItem(GameData.verTime);
         c.customItems = [c1];
         this.contextMenu = c;
         this.contextMenu = null;
         ApplicationFacade.getInstance().startUp(this);
         PlatformManager.getIns().setStage(this.stage);
         c2 = new ContextMenuItem("报告错误1");
         c2.addEventListener("menuItemSelect",onSelectErr);
         if(this.root && this.root.loaderInfo.uncaughtErrorEvents)
         {
            LocalHold.showMsg("Preload: this.root");
            c.customItems.push(c2);
            this.root.loaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",uncaughtErrorHandler);
         }
         else if(this.loaderInfo.loader && this.loaderInfo.loader.uncaughtErrorEvents)
         {
            LocalHold.showMsg("Preload: this.loaderInfo.loader");
            c.customItems.push(c2);
            this.loaderInfo.loader.uncaughtErrorEvents.addEventListener("uncaughtError",uncaughtErrorHandler);
         }
         if(this.loaderInfo.url.indexOf("http://www.4399api.com/game") == 0 || this.loaderInfo.url.indexOf("https://www.4399api.com/game") == 0 || this.loaderInfo.url.indexOf("https://open.4399.cn") == 0 || this.loaderInfo.url.indexOf("http://open.4399.cn") == 0)
         {
            LocalHold.showMsg("Preload: TestUserManager.IsAPI");
            TestUserManager.IsAPI = true;
            l = new URLLoader(OnlyLocal.request(AssetsURL.getAssetsUrl("testUser.xml")));
            l.addEventListener("complete",onTestOk);
         }
         Unify.log("造4 init() 初始  this.open4399ToolsApiInt(); ");
         Unify.log("造4 init() 初始完成");
         if(ExternalInterface.available)
         {
            ExternalInterface.addCallback("sndToAS",rcvdFmJS);
         }
         BrowserInfo.getBrowserInfo();
         SimpleTextLog.getIns().log("BrowserInfo.info=" + BrowserInfo.info);
         info = String(BrowserInfo.info || "");
         barr = info.split("|");
         PlatformModelManager.air = false;
         stage.showDefaultContextMenu = false;
         stage.addEventListener("rightClick",function(param1:MouseEvent):void
         {
         });
         setHold(new LocalHold());
         // Observe the first sequence after a focus transition without changing
         // focus, dispatching UI events or collecting key/text content.
         stage.addEventListener(Event.ACTIVATE,observeFocus);
         stage.addEventListener(Event.DEACTIVATE,observeFocus);
         if(stage.nativeWindow)
         {
            stage.nativeWindow.addEventListener(Event.RESIZE,fitDirectClient);
            fitDirectClient(null);
            stage.nativeWindow.addEventListener(Event.ACTIVATE,observeFocus);
            stage.nativeWindow.addEventListener(Event.DEACTIVATE,observeFocus);
         }
      }

      // Windowed HD temporarily hands a same-size client to AIR. Keep the
      // logical stage and all game coordinates intact, including hit testing.
      private function fitDirectClient(event:Event) : void
      {
         if(!stage || !stage.nativeWindow || stage.displayState != "normal") return;
         var sx:Number = stage.stageWidth / 940;
         var sy:Number = stage.stageHeight / 590;
         if(sx <= 0 || sy <= 0) return;
         var ratio:Number = Math.min(sx,sy);
         scaleX = scaleY = ratio;
         x = Math.floor((stage.stageWidth - 940 * ratio) / 2);
         y = Math.floor((stage.stageHeight - 590 * ratio) / 2);
      }

      private var inputBudget:int;

      private function observeFocus(event:Event) : void
      {
         if(!stage) return;
         inputBudget = 4;
         stage.addEventListener(MouseEvent.MOUSE_DOWN,observePointer,true,1000);
         stage.addEventListener(MouseEvent.MOUSE_UP,observePointer,true,1000);
         stage.addEventListener(MouseEvent.CLICK,observePointer,true,1000);
         noteInput((event.currentTarget == stage ? "stage " : "window ") + event.type);
      }

      private function observePointer(event:MouseEvent) : void
      {
         noteInput(event.type + " " + getQualifiedClassName(event.target));
         if(--inputBudget <= 0 || event.type == MouseEvent.CLICK)
         {
            stage.removeEventListener(MouseEvent.MOUSE_DOWN,observePointer,true);
            stage.removeEventListener(MouseEvent.MOUSE_UP,observePointer,true);
            stage.removeEventListener(MouseEvent.CLICK,observePointer,true);
         }
      }

      private function noteInput(message:String) : void
      {
         try
         {
            LocalHold.fileHandler.note("air-input " + getTimer() + " " + message +
               " mouseChildren=" + stage.mouseChildren);
         }
         catch(ignored:Error) {}
      }
      
      public function rcvdFmJS(param1:*) : void
      {
         var _loc2_:Array = null;
         try
         {
            Unify.log("----sndToAs-----",param1);
            if(param1 is String)
            {
               _loc2_ = param1.split(",");
               if(_loc2_[0] == "xml")
               {
                  Unify.checkConfig(_loc2_[1]);
               }
               else if(_loc2_[0] == "RecordNew")
               {
                  RecordNewManager.getIns().showData();
               }
            }
         }
         catch(e:*)
         {
            Unify.log("参数有错");
         }
      }
      
      private function open4399ToolsApiInt() : void
      {
         open4399ToolsApi.addEventListener("init_service",onServiceInitComplete);
         open4399ToolsApi.addEventListener("check_bad_words_error",onCheckBadWordsError);
         open4399ToolsApi.init();
      }
      
      private function onServiceInitComplete(param1:Open4399ToolsEvent) : void
      {
         Unify.log("在工具类初始化完成后，进行接口的调用工作");
         Open4399Filter.getIns().init();
      }
      
      private function onCheckBadWordsError(param1:Open4399ToolsEvent) : void
      {
         Unify.log("接口调用出问题了！");
         Unify.log(param1);
      }
      
      private function onTestOk(param1:Event) : void
      {
         var _loc4_:URLLoader = param1.target as URLLoader;
         var _loc2_:String = _loc4_.data;
         var _loc3_:Array = _loc2_.split(";");
         for each(var _loc5_ in _loc3_)
         {
            TestUserManager.getIns().add(Number(_loc5_));
         }
      }
      
      protected function onSelectErr(param1:ContextMenuEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = "";
         _loc3_ = 0;
         while(_loc3_ < SimpleTextLog.getIns().message.length)
         {
            _loc2_ += SimpleTextLog.getIns().message[_loc3_] + "\n";
            _loc3_++;
         }
         System.setClipboard(_loc2_);
         _loc2_ = null;
      }
      
      private function uncaughtErrorHandler(param1:UncaughtErrorEvent) : void
      {
         var errorStack:String;
         var err:Error;
         var errorMsg:String;
         if(param1.error == null)
         {
            SimpleTextLog.getIns().logErr("Preload 捕获到空错误（无具体信息）");
            return;
         }
         errorStack = "";
         if(param1.error is Error)
         {
            err = param1.error as Error;
            errorStack = err.getStackTrace() || "无堆栈信息";
         }
         else
         {
            errorStack = "非 Error 类型错误";
         }
         errorMsg = "";
         try
         {
            errorMsg = param1.error.toString();
         }
         catch(e:Error)
         {
            errorMsg = "无法获取错误描述";
         }
         SimpleTextLog.getIns().logErr("Preload 捕获错误：");
         SimpleTextLog.getIns().logErr("错误描述：" + errorMsg);
         SimpleTextLog.getIns().logErr("错误堆栈：" + errorStack);
      }
      
      public function setHold(param1:*) : void
      {
         PlatformManager.serviceHold = param1;
      }
      
      public function showPlayGame(param1:String) : void
      {
         Unify.log("造4加载好了");
         GameData.onlyShowRecord = true;
         this.pathUrl = param1;
         this.initCan();
      }
   }
}

