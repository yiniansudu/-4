package controllers
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.UserModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CloseServerCmd extends SimpleCommand
   {
      
      public function CloseServerCmd()
      {
         super();
         SimpleTextLog.getIns().log("CloseServerCmd");
      }
      
      override public function execute(param1:INotification) : void
      {
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            facade.sendNotification("cmdGoToTown");
            facade.sendNotification("nfShowGameMenu");
         }
         facade.removeProxy("LoginSocketProxy");
      }
   }
}

