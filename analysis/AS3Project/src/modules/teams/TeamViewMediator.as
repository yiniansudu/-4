package modules.teams
{
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.vo.TeamVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TeamViewMediator extends Mediator
   {
      
      public static const NAME:String = "TeamViewMediator";
      
      private var _inter:uint;
      
      public function TeamViewMediator(param1:Object = null)
      {
         super("TeamViewMediator",param1);
      }
      
      public function get mcc() : TeamView
      {
         return viewComponent as TeamView;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "onPlayerJoinWaitingRoom":
               mcc.updateTeamVO(param1.getBody() as TeamVO);
               break;
            case "onPlayerKickOutWaitingRoom":
               mcc.updateTeamVO(param1.getBody() as TeamVO);
               break;
            case "onPlayerLeaveWaitingRoom":
               mcc.updateTeamVO(param1.getBody() as TeamVO);
               break;
            case "onPingWaitingRoom":
               mcc.onPingWaitingRoom(param1.getBody());
         }
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _inter = setInterval(ping,10000);
      }
      
      private function ping() : void
      {
         facade.sendNotification("cmdTeamOperate",{
            "op":10,
            "roomId":getViewComponent().obj.team.roomId
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["onPlayerJoinWaitingRoom","onPlayerKickOutWaitingRoom","onPlayerLeaveWaitingRoom","onPingWaitingRoom"];
      }
      
      override public function onRemove() : void
      {
         clearInterval(_inter);
         this.mcc.destroy();
         super.onRemove();
      }
   }
}

