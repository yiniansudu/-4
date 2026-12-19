package controllers.battle.qc
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import models.net.SocketPKProxy;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class QCBattleExitCmd extends SimpleCommand
   {
      
      public function QCBattleExitCmd()
      {
         super();
         "qcCmdBattleExit";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:SocketPKProxy = null;
         var _loc5_:int = 0;
         var _loc3_:UserVO = null;
         if(BattleModelManager.getIns().isP2Pk == false)
         {
            _loc4_ = facade.retrieveProxy("pkLoginSocketProxy") as SocketPKProxy;
            if(!_loc4_ && BattleModelManager.getIns().isTeam)
            {
               facade.sendNotification("cmdGoToTown");
               return;
            }
            _loc4_.request("copy.copyHandler.battleExit",{"battleResult":param1.getBody().res},onC);
            if(BattleModelManager.getIns().lasetLevel && BattleModelManager.getIns().lasetLevel.isMutilPlayerMap())
            {
               _loc4_.request("map.mainlandHandler.endPk",null,null);
            }
         }
         _loc5_ = 0;
         while(_loc5_ < BattleModelManager.getIns().pkUser1.length)
         {
            _loc3_ = BattleModelManager.getIns().pkUser1[_loc5_];
            SimpleTextLog.getIns().log(_loc3_.name,_loc3_.hp);
            _loc5_++;
         }
         BattleModelManager.getIns().isOnLine = false;
         var _loc2_:int = int(param1.getBody().res);
         if(_loc2_ == 5)
         {
            _loc2_ = 1;
         }
         else if(_loc2_ == 4)
         {
            _loc2_ = 0;
         }
         else if(_loc2_ == 2)
         {
            _loc2_ = 2;
         }
         trace("res=====================" + _loc2_);
         facade.sendNotification("cmdMissionComplete",{
            "result":_loc2_,
            "uvo1":BattleModelManager.getIns().pkUser1[0],
            "uvo2":BattleModelManager.getIns().pkUser1[1]
         });
      }
      
      private function onC(param1:Object) : void
      {
      }
   }
}

