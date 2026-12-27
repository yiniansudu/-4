package controllers
{
   import devlocal.OnlyLocal;
   import com.game.engine.utils.SimpleTextLog;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import utils.BrowserInfo;
   
   public class LoginInCmd extends SimpleCommand
   {
      
      public function LoginInCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:Date = null;
         var _loc3_:Object = param1.getBody();
         if(_loc3_ == null)
         {
            SimpleTextLog.getIns().log("数据为空");
            return;
         }
         UserModelManager.getIns().init(_loc3_);
         if(_loc3_.time && _loc3_.time > 0)
         {
            GameData.time = _loc3_.time;
         }
         else
         {
            _loc7_ = new Date();
            GameData.time = _loc7_.getTime();
         }
         UserModelManager.getIns().serverTime = GameData.time;
         facade.sendNotification("nfGetPlayerInfoComplete");
         var _loc5_:String = BrowserInfo.info;
         if(_loc5_ == "")
         {
            _loc5_ = "flashplayer";
         }
         var _loc8_:String = "https://tjapi.rzxt.4399doc.com/zmweb_zm_uaLogin.gif?gameId=100036512&uid=" + GameData.uid + "&ua=" + _loc5_;
         SimpleTextLog.getIns().log("url",_loc8_);
         var _loc2_:RequestVO = new RequestVO(_loc8_,{});
         // User-agent reporting is optional telemetry. A synchronous offline
         // policy rejection must not unwind successful local user initialization.
         try
         {
            var _loc4_:URLRequest = OnlyLocal.request(_loc8_);
            var _loc6_:URLLoader = new URLLoader(_loc4_);
            _loc6_.addEventListener("ioError",__ioerr);
            _loc6_.addEventListener("securityError",__serr);
            _loc6_.addEventListener("complete",__onc);
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log("离线模式跳过登录遥测: " + error.message);
         }
      }
      
      protected function __onc(param1:Event) : void
      {
         SimpleTextLog.getIns().log("e",param1);
      }
      
      protected function __serr(param1:SecurityErrorEvent) : void
      {
         SimpleTextLog.getIns().log("e",param1);
      }
      
      protected function __ioerr(param1:IOErrorEvent) : void
      {
         SimpleTextLog.getIns().log("e",param1);
      }
   }
}

