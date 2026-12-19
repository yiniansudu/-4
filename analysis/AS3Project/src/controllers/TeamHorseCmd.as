package controllers
{
   import com.game.engine.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EventManager;
   import controllers.team2.TeamHorseModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TeamHorseCmd extends SimpleCommand
   {
      
      public function TeamHorseCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_TEAM_HORSE";
         var _loc2_:Object = param1.getBody();
         if(_loc2_.type != "onPingAwaitRoom")
         {
            SimpleTextLog.getIns().log2("Const.CMD_TEAM_HORSE=" + _loc2_.type);
         }
         facade.sendNotification(_loc2_.type,_loc2_.message);
         switch(_loc2_.type)
         {
            case "onPlayerJoinAwaitRoom":
               break;
            case "onTeamHorseStart":
               if(!_loc2_ || !_loc2_.message)
               {
                  SimpleTextLog.getIns().log("返回数据为空");
                  return;
               }
               TeamHorseModelManager.getIns().Start(_loc2_.message.roomId);
               break;
            case "onTeamHorseDungeonFinish":
               if(!_loc2_ || !_loc2_.message)
               {
                  SimpleTextLog.getIns().log("返回数据为空");
                  return;
               }
               TeamHorseModelManager.getIns().onTeamHorseDungeonFinish(_loc2_.message);
               break;
            case "onTeamHorseFail":
               TeamHorseModelManager.getIns().onTeamHorseFail(_loc2_.message);
               break;
            case "onTeamHorseBossFail":
               TeamHorseModelManager.getIns().onTeamHorseBossFail(_loc2_.message);
               break;
            case "onTeamHorseBossBegin":
               TeamHorseModelManager.getIns().onTeamHorseBossBegin(_loc2_.message);
               break;
            case "onTeamHorseBossHP":
               TeamHorseModelManager.getIns().onTeamHorseBossHP(_loc2_.message);
               break;
            case "onTeamHorseBossSuccess":
               TeamHorseModelManager.getIns().onTeamHorseBossSuccess(_loc2_.message);
               break;
            case "onPlayerLeaveAwaitRoom":
               TeamHorseModelManager.getIns().onPlayerLeaveAwaitRoom(_loc2_.message);
               break;
            case "onPingAwaitRoom":
               EventManager.emit("onPingAwaitRoom",_loc2_.message);
               break;
            case "onTeamHorseTeamHp":
               EventManager.emit("onTeamHorseTeamHp",_loc2_.message);
               break;
            case "onPlayerDead":
               TeamHorseModelManager.getIns().onPlayerDead(_loc2_.message);
         }
      }
   }
}

