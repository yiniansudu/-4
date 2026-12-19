package controllers.battle.qc
{
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCInvitePlayerCmd extends SimpleCommand
   {
      
      public function QCInvitePlayerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:RequestVO = new RequestVO("scene.leagueHandler.invitePlayer",{"inviteeUserId":param1.getBody().inviteeUserId});
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
   }
}

