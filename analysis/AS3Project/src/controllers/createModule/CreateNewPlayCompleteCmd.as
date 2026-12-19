package controllers.createModule
{
   import controllers.UICommnd;
   import models.GameData;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateNewPlayCompleteCmd extends UICommnd
   {
      
      public function CreateNewPlayCompleteCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_NEW_PLAY_COMPLETE";
         var _loc2_:Object = param1.getBody();
         GameData.isNewPlayer = true;
         facade.sendNotification("cmdEnterScene");
         facade.sendNotification("CMD_REFRESH_RECORD_TIME",_loc2_);
      }
   }
}

