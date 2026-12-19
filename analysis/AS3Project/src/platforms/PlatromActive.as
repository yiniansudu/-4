package platforms
{
   import devlocal.OnlyLocal;
   import com.adobe.crypto.MD5;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import devlocal.SessionStore;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLVariables;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import utils.BrowserInfo;
   
   public class PlatromActive extends BasicView
   {
      
      public static const localName:String = "active-zmxy4";
      
      private const GameID:String = "100036512";
      
      private var father:DisplayObjectContainer;
      
      private var views:Array = [];
      
      public function PlatromActive(param1:DisplayObjectContainer)
      {
         super();
         this.father = param1;
         if(BrowserInfo.info.indexOf("870Game") >= 0)
         {
            Unify.log("870上不显示弹窗");
            return;
         }
         openActive();
      }
      
      public static function get dayTime() : String
      {
         var _loc2_:Date = new Date();
         return _loc2_.fullYear + "/" + (int(_loc2_.month + 1)) + "/" + _loc2_.date;
      }
      
      public function getPlatformTime(param1:Function) : void
      {
         var urlLoader:URLLoader;
         var callBack:Function = param1;
         var url:String = "https://save.api.4399.com/?ac=get_time";
         var request:URLRequest = OnlyLocal.request(url);
         var urlV:URLVariables = new URLVariables();
         request.method = "GET";
         urlLoader = new URLLoader();
         urlLoader.load(request);
         urlLoader.addEventListener("ioError",onadsIoerr);
         urlLoader.addEventListener("securityError",onSecurityError);
         urlLoader.addEventListener("complete",function(param1:Event):void
         {
            var _loc4_:String = null;
            var _loc5_:Date = null;
            var _loc2_:Number = NaN;
            var _loc3_:String = String(param1.currentTarget.data);
            try
            {
               _loc4_ = JSON.parse(_loc3_).time;
               _loc4_ = _loc4_.replace(/-/g,"/");
               _loc5_ = new Date(_loc4_);
               _loc2_ = Math.floor(_loc5_.time / 1000);
               Unify.log("平台时间:" + _loc4_ + ",平台时间戳:" + _loc2_);
               callBack && callBack(_loc2_);
            }
            catch(error:Error)
            {
               trace("JSON 格式错误");
            }
         });
      }
      
      public function openActive() : void
      {
         getPlatformTime(function(param1:*):void
         {
            var _loc10_:String = "https://h.api.4399.com/intermodal/activity/pop/flash";
            var _loc9_:URLRequest = OnlyLocal.request(_loc10_);
            var _loc8_:URLVariables = new URLVariables();
            var _loc7_:String = "100036512";
            var _loc6_:String = "game_id=" + _loc7_ + "&" + "time=" + param1 + "&";
            var _loc3_:String = "292acb69cbcb391bcd89ae4c999b8346";
            var _loc5_:String = _loc6_ + _loc3_;
            var _loc2_:String = MD5.hash(_loc5_);
            Unify.log("signStr:" + _loc5_);
            Unify.log("sign:" + _loc2_);
            _loc8_.game_id = _loc7_;
            _loc8_.sign = _loc2_;
            _loc8_.time = param1;
            _loc9_.method = "GET";
            _loc9_.data = _loc8_;
            var _loc4_:URLLoader = new URLLoader();
            _loc4_.addEventListener("complete",completeActive);
            _loc4_.addEventListener("ioError",onadsIoerr);
            _loc4_.addEventListener("securityError",onSecurityError);
            _loc4_.load(_loc9_);
         });
      }
      
      private function onSecurityError(param1:SecurityErrorEvent) : void
      {
         Unify.log("SecurityErrorEvent",param1);
      }
      
      private function onadsIoerr(param1:IOErrorEvent) : void
      {
         Unify.log("加载出错");
      }
      
      private function completeActive(param1:Event) : void
      {
         var _loc4_:Object = null;
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Object = null;
         var _loc6_:ViewActive = null;
         Unify.log("活动广告");
         var _loc5_:String = String((param1.currentTarget as URLLoader).data);
         try
         {
            _loc4_ = JSON.parse(_loc5_);
            Unify.log("data.code=" + _loc4_.code + ",gameId=" + "100036512");
            if(_loc4_.code === 50000)
            {
               _loc3_ = _loc4_.data;
               if(_loc3_ is Array)
               {
                  _loc7_ = 0;
                  for(; _loc7_ < _loc3_.length; _loc7_++)
                  {
                     _loc2_ = _loc3_[_loc7_];
                     if(_loc2_.pop_rule === 1)
                     {
                        if(noCanLoad)
                        {
                           continue;
                        }
                     }
                     _loc6_ = new ViewActive();
                     _loc6_.setData(_loc2_);
                     _loc6_.visible = false;
                     views.push(_loc6_);
                     _loc6_.newAddEventListener("remove",onRemoveView);
                     this.father.addChild(_loc6_);
                  }
                  this.showNext();
               }
            }
         }
         catch(error:Error)
         {
            trace("JSON 格式错误");
         }
      }
      
      private function onRemoveView(param1:MoonEvent) : void
      {
         views.pop();
         this.showNext();
      }
      
      private function showNext() : void
      {
         if(views.length > 0)
         {
            views[views.length - 1].visible = true;
         }
      }
      
      private function get noCanLoad() : Boolean
      {
         var _loc1_:SessionStore = SessionStore.getLocal("active-zmxy4","/");
         Unify.log(_loc1_.data.day + "=日期相同=" + dayTime);
         return _loc1_.data.day === dayTime;
      }
   }
}

import devlocal.OnlyLocal;
import flash.display.Loader;
import flash.display.Sprite;
import flash.events.Event;
import flash.events.IOErrorEvent;
import flash.events.MouseEvent;
import devlocal.SessionStore;
import flash.net.URLRequest;
import models.GameData;
import modules.basic.BasicView;
import modules.utils.Unify;
import platforms.PlatromActive;

class ViewActive extends BasicView
{
   
   private var url:String;
   
   private var adsLoader:Loader;
   
   public function ViewActive()
   {
      super();
   }
   
   public function setData(param1:Object) : void
   {
      if(param1 && param1.banner)
      {
         adsLoader = new Loader();
         adsLoader.load(OnlyLocal.request(param1.banner));
         adsLoader.addEventListener("click",onClick);
         adsLoader.contentLoaderInfo.addEventListener("complete",onadsLoadComplete);
         adsLoader.contentLoaderInfo.addEventListener("ioError",onadsIoerr);
         adsLoader.contentLoaderInfo.addEventListener("securityError",onadsIoerr2);
         this.url = param1.pc_link;
      }
   }
   
   private function setLocalSave() : void
   {
      var _loc1_:SessionStore = SessionStore.getLocal("active-zmxy4","/");
      _loc1_.data.day = PlatromActive.dayTime;
      _loc1_.flush();
   }
   
   private function onadsIoerr(param1:IOErrorEvent) : void
   {
      Unify.log("加载出错");
   }
   
   private function onadsIoerr2(param1:IOErrorEvent) : void
   {
      Unify.log("安全沙箱问题");
   }
   
   private function onadsLoadComplete(param1:Event) : void
   {
      var _loc2_:Number = Number(adsLoader.width);
      var _loc3_:Number = Number(adsLoader.height);
      adsLoader.x = GameData.stage.stageWidth - _loc2_ >> 1;
      adsLoader.y = GameData.stage.stageHeight - _loc3_ >> 1;
      cover = new Sprite();
      cover.graphics.beginFill(0,0.5);
      cover.graphics.drawRect(0,0,this.stage.stageWidth,this.stage.stageHeight);
      this.addChild(cover);
      cover.addEventListener("click",onClose);
      this.addChild(adsLoader);
      this.createCloseBtn();
      this.setLocalSave();
   }
   
   private function createCloseBtn() : void
   {
      var _loc4_:int = 0;
      var _loc2_:Sprite = null;
      var _loc5_:Number = adsLoader.x + adsLoader.width / 2;
      var _loc3_:Number = adsLoader.y + adsLoader.height + 30;
      var _loc1_:Sprite = new Sprite();
      _loc1_.graphics.lineStyle(2,26112);
      _loc1_.graphics.beginFill(16777215);
      _loc1_.graphics.drawCircle(_loc5_,_loc3_,25);
      _loc1_.graphics.endFill();
      _loc4_ = 0;
      while(_loc4_ < 2)
      {
         _loc2_ = new Sprite();
         _loc2_.graphics.beginFill(26112);
         _loc2_.graphics.drawRect(-20,-1.5,40,3);
         _loc2_.graphics.endFill();
         _loc2_.rotation = _loc4_ === 0 ? 45 : -45;
         _loc2_.x = _loc5_;
         _loc2_.y = _loc3_;
         _loc1_.addChild(_loc2_);
         _loc4_++;
      }
      _loc1_.addEventListener("click",onClose);
      this.addChild(_loc1_);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      Unify.openWebByUrl(url);
      this.onClose();
   }
   
   private function onClose(param1:MouseEvent = null) : void
   {
      this.newDispatchEvent("remove");
      this.removeFromParent(true);
      Unify.log("删除活动页");
   }
}
