package controllers.battle.qc
{
   import models.managers.UserModelManager;
   import models.net.SocketPKProxy;
   import org.idream.pomelo.Pomelo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCLoginServerCmd extends SimpleCommand
   {
      
      private var _server:Pomelo;
      
      public function QCLoginServerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody().message;
         _loc2_.myId = UserModelManager.getIns().getCurretPlayerInfo().userId;
         facade.registerProxy(new SocketPKProxy(_loc2_.ip,_loc2_.port,_loc2_));
         trace("QCLoginServerCmd");
      }
   }
}

