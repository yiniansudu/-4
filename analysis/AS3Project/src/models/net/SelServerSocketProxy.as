package models.net
{
   import com.game.engine.utils.SimpleTextLog;
   import models.GameData;
   import models.managers.PlatformManager;
   import modules.utils.CreateComponent;
   
   public class SelServerSocketProxy extends SocketProxy
   {
      
      public static const NAME:String = "SelServerSocketProxy";
      
      public function SelServerSocketProxy()
      {
         super("SelServerSocketProxy",GameData.ip,GameData.port);
      }
      
      override protected function onConnet(param1:Object) : void
      {
         super.onConnet(param1);
         request("gate.gateHandler.queryEntry",{"uid":GameData.uid},handReceiveOnRequest);
         CreateComponent.createAutoWarnBar("正在选服",-1,41,true);
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         facade.removeProxy("SelServerSocketProxy");
         PlatformManager.getIns().response = param1;
         SimpleTextLog.getIns().log("host,post,uid",param1.host,param1.port,GameData.uid);
         CreateComponent.closeAutoWarnBar();
         PlatformManager.getIns().resetToke();
      }
   }
}

