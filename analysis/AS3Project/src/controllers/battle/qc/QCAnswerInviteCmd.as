package controllers.battle.qc
{
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCAnswerInviteCmd extends SimpleCommand
   {
      
      public function QCAnswerInviteCmd()
      {
         super();
         "qcAnswerinvite";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.leagueHandler.answerInvitePlayer",{
            "inviteUserId":param1.getBody().inviteUserId,
            "isAgree":param1.getBody().isAgree
         });
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
   }
}

