package controllers
{
   import models.managers.ClickRoleHead;
   import modules.achieve.model.AchieveComManager;
   import modules.achieve.model.AchieveModelManager;
   import modules.bodyStrong.model.BodyStrongModelManager;
   import modules.dailyTask.model.DailyTaskManager;
   import modules.personalShow.model.PSDataManager;
   import modules.sword.model.SwordModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ClearDataCmd extends SimpleCommand
   {
      
      public function ClearDataCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CLEAR_DATA";
         PSDataManager.getIns().clear();
         SwordModelManager.getIns().clear();
         BodyStrongModelManager.getIns().clear();
         DailyTaskManager.getIns().clear();
         AchieveComManager.getIns().clear();
         AchieveModelManager.getIns().initData();
         ClickRoleHead.playerInfo = null;
      }
   }
}

