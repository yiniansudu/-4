package controllers.battle.qc
{
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCStartCmd extends SimpleCommand
   {
      
      public function QCStartCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         trace("QCStartCmd");
         var _loc2_:Object = {
            "invitedRecordId":"71iNfM_H",
            "invitedUserId":10020
         };
         if(param1.getBody())
         {
            _loc2_ = {
               "invitedRecordId":param1.getBody().rid,
               "invitedUserId":param1.getBody().uid
            };
         }
         var _loc3_:RequestVO = new RequestVO("scene.leagueHandler.startPkPlayer",_loc2_,onc);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onc(param1:Object) : void
      {
         trace(param1);
      }
   }
}

