package
{
   import devlocal.OnlyLocal;
   import com.game.engine.utils.SimpleTextLog;
   import com.greensock.TweenLite;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.MouseEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.TextEvent;
   import flash.events.UncaughtErrorEvent;
   import flash.external.ExternalInterface;
   import flash.geom.Rectangle;
   import flash.media.SoundMixer;
   import flash.media.SoundTransform;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.system.Security;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import platforms.PlatformModelManager;
   import platforms.Statistics;
   import utils.BrowserInfo;
   
   public class Zm4Preload extends Sprite
   {
      
      private static const recEdge:Rectangle = new Rectangle(0,100,35,76);
      
      private static const recLogin:Rectangle = new Rectangle(0,100,175,76);
      
      private var loadingBar:MovieClip;
      
      private var adsLoader:Loader;
      
      private var _playAdving:Boolean;
      
      private var mainLoader:*;
      
      private var userBannerc:Class = zmpreloadswc2_swf;
      
      private var userBanner:MovieClip;
      
      private var _interHide:uint;
      
      private var _interEdge:uint;
      
      private var _interShow:uint;
      
      private var mc4399:MovieClip;
      
      private var _logoutSureMc:MovieClip;
      
      private var _hideX:int = 140;
      
      public function Zm4Preload()
      {
         super();
         Security.allowDomain("*");
         mc4399 = new loading4399gif();
         mc4399.mouseChildren = mc4399.mouseEnabled = false;
         this.addChild(mc4399);
         mc4399.x = 470 - mc4399.width / 2;
         mc4399.y = 295 - mc4399.height / 2;
         loadingBar = new loading4399bar();
         this.addChild(loadingBar);
         loadingBar.y = 590 - this.loadingBar.height;
         loadingBar.mc_mask.scaleX = 0;
         load();
         this.stage.addEventListener("##adv_start_show##",onadv_start_show);
         this.stage.addEventListener(PlatformModelManager.LOGIN_SUCCESS,onLoginSuccess);
         if(this.loaderInfo.uncaughtErrorEvents)
         {
            this.root.loaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",uncaughtErrorHandler);
         }
         var _loc2_:Loader = new Loader();
         _loc2_.loadBytes(new userBannerc());
         _loc2_.contentLoaderInfo.addEventListener("complete",onc1);
         if(ExternalInterface.available)
         {
            ExternalInterface.addCallback("loginCallback",onloginCallback);
            ExternalInterface.addCallback("logoutCallback",onlogoutCallback);
            ExternalInterface.addCallback("closeLogRegWindow",oncloseLogRegWindowCallback);
            ExternalInterface.addCallback("toggleSound",ontoggleSound);
         }
         PlatformModelManager.getIns().setStage(this.stage);
         BrowserInfo.getBrowserInfo();
         SimpleTextLog.getIns().log("BrowserInfo.info=" + BrowserInfo.info);
         var _loc3_:String = BrowserInfo.info || "";
         var _loc1_:Array = _loc3_.split("|");
         if(_loc1_[_loc1_.length - 1] == "4399.zm5.air")
         {
            PlatformModelManager.air = true;
         }
      }
      
      private function ontoggleSound(param1:Number) : void
      {
         SoundMixer.soundTransform = new SoundTransform(param1 > 0 ? 1 : param1,0);
      }
      
      protected function onLoginSuccess(param1:Event) : void
      {
         this.showUserBanner();
         this.onRollOut(null);
         var _loc3_:String = PlatformModelManager.getIns().GetNickName();
         _loc3_ = "<u><a href=\"event:https://u.4399.com/user/info\" target=\"_blak\">" + _loc3_ + "</a></u>";
         userBanner.txt_userName.autoSize = "left";
         userBanner.txt_userName.htmlText = "欢迎你：" + _loc3_ + "";
         var _loc2_:int = 8 + userBanner.txt_userName.width + 8 + 35;
         if(_loc2_ < 160)
         {
            _loc2_ = 160;
         }
         userBanner.mc_bg.width = _loc2_;
         userBanner.mc_show.x = _loc2_ - 28;
         userBanner.btn_show.x = _loc2_ - 35;
         var _loc4_:int = (_loc2_ - 35) / 2 - 62.5;
         userBanner.btn_into_forum.x = _loc4_;
         _loc4_ += 67;
         userBanner.btn_out.x = _loc4_;
         this._hideX = _loc2_ - 35;
         this.stage.addChild(userBanner);
         userBanner.txt_userName.addEventListener("link",this.onLink);
      }
      
      private function onLink(param1:TextEvent) : void
      {
         var _loc2_:String = param1.text;
         if(PlatformModelManager.air)
         {
            PlatformModelManager.openUrl(_loc2_);
         }
         else
         {
            OnlyLocal.offline(OnlyLocal.request(_loc2_));
         }
      }
      
      protected function onc1(param1:Event) : void
      {
         var self:*;
         var event:Event = param1;
         var l:LoaderInfo = event.currentTarget as LoaderInfo;
         var userBannerUI:Class = l.applicationDomain.getDefinition("userBannerUI") as Class;
         userBanner = new userBannerUI();
         userBanner.mc_show.gotoAndStop(1);
         userBanner.y = 100;
         userBanner.btn_show.addEventListener("click",onShowHideLoginUI);
         userBanner.addEventListener("rollOver",onRollOver);
         userBanner.addEventListener("rollOut",onRollOut);
         userBanner.btn_into_forum.addEventListener("click",function(param1:*):void
         {
            var _loc2_:String = "https://stat.api.4399.com/group.php?gameid=100036512";
            if(PlatformModelManager.air)
            {
               PlatformModelManager.openUrl(_loc2_);
            }
            else
            {
               OnlyLocal.offline(OnlyLocal.request(_loc2_));
            }
         });
         self = this;
         userBanner.btn_out.addEventListener("click",function(param1:*):void
         {
            var logoutSurec:Class;
            var e:* = param1;
            if(!_logoutSureMc)
            {
               logoutSurec = l.applicationDomain.getDefinition("logoutSure") as Class;
               _logoutSureMc = new logoutSurec();
               _logoutSureMc.x = 470 - _logoutSureMc.width / 2;
               _logoutSureMc.y = 295 - _logoutSureMc.height / 2;
               _logoutSureMc.graphics.beginFill(0,0);
               _logoutSureMc.graphics.drawRect(-470,-295,940,590);
               _logoutSureMc.graphics.endFill();
               _logoutSureMc.sure.addEventListener("click",function(param1:*):void
               {
                  PlatformModelManager.getIns().Logout();
                  _logoutSureMc.parent.removeChild(_logoutSureMc);
               });
               _logoutSureMc.cancel.addEventListener("click",function(param1:*):void
               {
                  _logoutSureMc.parent.removeChild(_logoutSureMc);
               });
            }
            self.stage.addChild(_logoutSureMc);
         });
         stage.addEventListener("mouseMove",onMouseMove);
      }
      
      protected function onProgress(param1:ProgressEvent) : void
      {
         loadingBar.mc_mask.scaleX = param1.bytesLoaded / param1.bytesTotal;
      }
      
      protected function onIOError(param1:IOErrorEvent) : void
      {
      }
      
      private function oncloseLogRegWindowCallback() : void
      {
      }
      
      private function onloginCallback() : void
      {
         SimpleTextLog.getIns().log("onloginCallback");
         PlatformModelManager.getIns().OnLogin();
      }
      
      private function onlogoutCallback() : void
      {
         PlatformModelManager.getIns().OnLogout();
         this.edgeHideUserBanner();
      }
      
      protected function uncaughtErrorHandler(param1:UncaughtErrorEvent) : void
      {
         param1.preventDefault();
      }
      
      private function load() : void
      {
         var _loc2_:URLRequest = OnlyLocal.request("https://stat.api.4399.com/flash_ctrl_version.xml?ran=" + int(Math.random() * 10000));
         var _loc1_:URLLoader = new URLLoader(_loc2_);
         _loc1_.addEventListener("complete",onctrlLoadComplete);
         _loc1_.addEventListener("ioError",onctrlIoerror);
         _loc1_.addEventListener("securityError",onctrlError);
      }
      
      protected function onctrlError(param1:SecurityErrorEvent) : void
      {
         trace("onctrlError");
         loadAds("http://cdn.comment.4399pk.com/control/A4399dv_base.swf?20150512");
      }
      
      private function loadAds(param1:String) : void
      {
         adsLoader = new Loader();
         adsLoader.load(OnlyLocal.request(param1));
         this.addChild(adsLoader);
         adsLoader.contentLoaderInfo.addEventListener("complete",onadsLoadComplete);
         adsLoader.contentLoaderInfo.addEventListener("ioError",onadsIoerr);
      }
      
      protected function onctrlIoerror(param1:IOErrorEvent) : void
      {
         startLoadMain();
      }
      
      private function startLoadMain() : void
      {
         mainLoader = new Preload();
      }
      
      protected function onctrlLoadComplete(param1:Event) : void
      {
         var _loc3_:XML = null;
         var _loc4_:String = null;
         var _loc2_:Object = param1.currentTarget.data;
         if(_loc2_)
         {
            _loc3_ = new XML(_loc2_);
            _loc4_ = _loc3_.info.(@resName == "ads");
            if(_loc4_)
            {
               this.loadAds(_loc4_);
            }
         }
      }
      
      protected function onadsLoadComplete(param1:Event) : void
      {
         trace("onadsLoadComplete");
         setTimeout(playAdv,10000);
         var _loc2_:Object = adsLoader.content;
         _loc2_.base = <adstore><gameid>100036512</gameid><styleid>default</styleid><gameName></gameName><gameWidth>940</gameWidth><gameHeight>590</gameHeight><adSetX>0</adSetX><adSetY>0</adSetY><id_4399>0</id_4399></adstore>;
         _loc2_.gameid = "100036512";
         startLoadMain();
      }
      
      private function playAdv() : void
      {
         trace("playAdv");
         if(!_playAdving)
         {
            playGame(-1);
         }
      }
      
      protected function onadsIoerr(param1:IOErrorEvent) : void
      {
         setTimeout(playAdv,10000);
         startLoadMain();
      }
      
      protected function onadv_start_show(param1:Event) : void
      {
         trace("onadv_start_show");
         _playAdving = true;
         setTimeout(playGame,10000,999);
      }
      
      private function playGame(param1:*) : void
      {
         trace("playGame");
         Statistics.SubmitAdvStatistics(this.stage,"100036512",param1);
         if(mc4399)
         {
            mc4399.parent.removeChild(mc4399);
         }
         mc4399 = null;
         if(loadingBar)
         {
            loadingBar.parent.removeChild(loadingBar);
         }
         loadingBar = null;
         if(adsLoader)
         {
            adsLoader.contentLoaderInfo.removeEventListener("complete",onadsLoadComplete);
            adsLoader.contentLoaderInfo.removeEventListener("ioError",onadsIoerr);
            this.removeChild(adsLoader);
            adsLoader = null;
         }
         this.addChild(mainLoader);
      }
      
      private function showUserBanner() : void
      {
         if(_interEdge > 0)
         {
            clearTimeout(_interEdge);
         }
         userBanner["show"] = 1;
         userBanner.mc_show.gotoAndStop(1);
         TweenLite.to(userBanner,0.1,{"x":0});
      }
      
      private function hideUserBanner() : void
      {
         var self:*;
         userBanner["show"] = 0;
         userBanner.mc_show.gotoAndStop(2);
         TweenLite.to(userBanner,0.1,{"x":-this._hideX});
         if(_interEdge > 0)
         {
            clearTimeout(_interEdge);
         }
         self = this;
         _interEdge = setTimeout(function():void
         {
            self.edgeHideUserBanner();
         },2000);
      }
      
      private function edgeHideUserBanner() : void
      {
         clearTimeout(_interHide);
         userBanner["show"] = -1;
         TweenLite.to(userBanner,0.1,{"x":-(this._hideX + 36)});
      }
      
      private function onShowHideLoginUI(param1:MouseEvent) : void
      {
         if(userBanner["show"] == 1)
         {
            this.hideUserBanner();
         }
         else if(userBanner["show"] == 0)
         {
            this.showUserBanner();
         }
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         clearTimeout(_interHide);
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         var _loc2_:Zm4Preload = this;
         if(userBanner["show"] == 1)
         {
            _interHide = setTimeout(hideUserBanner,2000);
         }
         else if(userBanner["show"] != 0)
         {
         }
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         if(PlatformModelManager.getIns().HasLogin() == false)
         {
            return;
         }
         if(recEdge.contains(param1.stageX,param1.stageY))
         {
            if(userBanner["show"] == -1)
            {
               this.hideUserBanner();
            }
         }
      }
   }
}

