package controllers
{
   import models.managers.BattleModelManager;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LeaveLeagueRoomCmd extends SimpleCommand
   {
      
      public function LeaveLeagueRoomCmd()
      {
         super();
         "cmdleaveLeagueRoom";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         if(param1.getType() == "server")
         {
            _loc2_ = {"uid":param1.getBody().message};
            facade.sendNotification("NF_REMOVE_PLAYER",_loc2_);
            BattleModelManager.getIns().League_remove(_loc2_.uid);
            return;
         }
         var _loc3_:RequestVO = new RequestVO("league.leagueHandler.leaveLeagueRoom",null);
         _loc3_.callBackFunc = onComplete;
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onComplete(param1:Object) : void
      {
         trace(param1);
      }
   }
}

