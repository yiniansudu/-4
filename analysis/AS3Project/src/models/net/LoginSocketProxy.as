package models.net
{
   import com.ywxgame.models.manager.EventManager;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.constants.Const;
   import models.managers.PlatformManager;
   import modules.utils.CreateComponent;
   import org.idream.pomelo.Pomelo;
   import utils.BrowserInfo;
   
   public class LoginSocketProxy extends SocketProxy
   {
      
      public static const NAME:String = "LoginSocketProxy";
      
      private var _server:Pomelo;
      
      private var _connected:Boolean;
      
      public function LoginSocketProxy(param1:String, param2:int, param3:String = null)
      {
         if(!param3)
         {
            param3 = "LoginSocketProxy";
         }
         super(param3,param1,param2);
      }
      
      override protected function onConnet(param1:Object) : void
      {
         super.onConnet(param1);
         request("connector.entryHandler.auth",{
            "token":GameData.token,
            "userAgent":BrowserInfo.info
         },handReceiveOnRequest);
      }
      
      override protected function onClose(param1:Event) : void
      {
         if(isKicked == false)
         {
            GameData.isReconnection = true;
            EventManager.emit("onServerClose");
            PlatformManager.getIns().resetToke();
            reConnect();
         }
      }
      
      private function reConnect() : void
      {
         var _loc1_:int = 0;
         if(isKicked == false)
         {
            if(GameData.token.split("|").length < 4)
            {
               CreateComponent.createAutoWarnBar("错误token" + GameData.token + ",请刷新游戏再进入");
               return;
            }
            connectNum = connectNum + 1;
            if(connectNum < 10)
            {
               CreateComponent.createAutoWarnBar("与服务器断开，正在尝试重新连接请稍等...",-1,36,true);
            }
            else
            {
               CreateComponent.createAutoWarnBar("多次尝试连接失败，如果不想继续等待重连接请刷新游戏。",-1,44,true);
            }
            _loc1_ = (int(Math.random() * 10 + 5)) * 1000;
            setTimeout(reConnet,_loc1_);
            facade.sendNotification(Const.CMD_START_RECONNECT_SERVER);
         }
      }
      
      override protected function onIoError(param1:IOErrorEvent) : void
      {
         super.onIoError(param1);
         if(GameData.isReconnection)
         {
            reConnect();
         }
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         facade.sendNotification("cmdLoginInServer",param1.user);
         if(GameData.isReconnection)
         {
            facade.sendNotification(Const.CMD_RECONNECT_SERVER);
         }
         GameData.isActivate = 1;
      }
      
      private function onCheckIsActivate(param1:Object) : void
      {
         GameData.isActivate = param1.isActivate;
         if(param1.isActivate == 1)
         {
            request("connector.entryHandler.auth",{"token":GameData.token},handReceiveOnRequest);
         }
         else
         {
            facade.sendNotification(Const.OPNE_ACTIVATE_ACCOUNT_VIEW);
         }
      }
   }
}

