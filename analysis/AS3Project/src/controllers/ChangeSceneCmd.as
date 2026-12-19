package controllers
{
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChangeSceneCmd extends SimpleCommand
   {
      
      public function ChangeSceneCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         if(UserModelManager.getIns().townID == 300)
         {
            return;
         }
         var _loc3_:Object = {"areaId":UserModelManager.getIns().townID};
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.changeArea",_loc3_);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
   }
}

