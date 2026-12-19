package controllers.battle.teams
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.net.SocketTeamProxy;
   import org.idream.pomelo.Pomelo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TeamLoginServerCmd extends SimpleCommand
   {
      
      private var _server:Pomelo;
      
      public function TeamLoginServerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BattleModelManager.getIns().isTeam = true;
         var _loc2_:Object = param1.getBody().message;
         "cmdLoginServerTeam";
         _loc2_.myId = UserModelManager.getIns().getCurretPlayerInfo().userId;
         facade.registerProxy(new SocketTeamProxy(_loc2_.ip,_loc2_.port,_loc2_));
         SimpleTextLog.getIns().log(UserModelManager.getIns().getCurretPlayerInfo().userId + "->TeamLoginServerCmd");
      }
   }
}

