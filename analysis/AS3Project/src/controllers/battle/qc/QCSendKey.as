package controllers.battle.qc
{
   import models.managers.BattleModelManager;
   import models.net.SocketPKProxy;
   import models.net.SocketTeamProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCSendKey extends SimpleCommand
   {
      
      public function QCSendKey()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:int = int(param1.getBody().keyCode);
         var _loc5_:int = int(param1.getBody().down);
         if(_loc5_ == 0)
         {
            _loc3_ += 300;
         }
         _loc2_ = facade.retrieveProxy("pkLoginSocketProxy") as SocketPKProxy;
         if(BattleModelManager.getIns().isTeam)
         {
            _loc2_ = facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
         }
         var _loc4_:Array = [];
         _loc4_[0] = {"key":_loc3_};
         if(BattleModelManager.getIns().isTeam)
         {
            _loc2_.request("copy.copyHandler.teamKeyOperation",{
               "keys":_loc4_,
               "playerIndex":param1.getBody().playerIndex,
               "ctime":new Date().time,
               "pv":param1.getBody().pv
            },null);
         }
         else
         {
            _loc2_.request("copy.copyHandler.keyOperation",{"keys":_loc4_},null);
         }
      }
   }
}

