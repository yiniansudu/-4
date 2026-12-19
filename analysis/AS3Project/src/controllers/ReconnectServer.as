package controllers
{
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.RecordVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ReconnectServer extends SimpleCommand
   {
      
      public function ReconnectServer()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RecordVO = null;
         if(GameData.playerIsInTown == false)
         {
         }
         if(UserModelManager.getIns().rootRecordIndex >= 0)
         {
            _loc2_ = UserModelManager.getIns().getRecord()[UserModelManager.getIns().rootRecordIndex];
            facade.sendNotification("cmdEnterRecord",_loc2_);
         }
      }
   }
}

