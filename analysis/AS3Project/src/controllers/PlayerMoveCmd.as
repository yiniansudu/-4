package controllers
{
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.entitys.man.RoleEntity;
   
   public class PlayerMoveCmd extends SimpleCommand
   {
      
      private var en:RoleEntity;
      
      public function PlayerMoveCmd()
      {
         super();
         "CMD_RoleMove";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         en = param1.getBody() as RoleEntity;
         if(BattleModelManager.getIns().levelInfo.CanSeeOtherPlayerMove() == false)
         {
            return;
         }
         if(BattleModelManager.getIns().levelInfo.isXuMiS())
         {
            if(param1.getType() == "server2")
            {
               _loc2_ = param1.getBody().message;
               _loc2_.ps = 1;
               _loc2_.ex = _loc2_.pos.x;
               _loc2_.ey = _loc2_.pos.y;
               facade.sendNotification("NF_PLAYER_MOVE",_loc2_);
            }
            else if(en.userVo.userId == UserModelManager.getIns().getCurretPlayerInfo().userId)
            {
               facade.sendNotification("cmdMutilplayerOperation",{
                  "uid":en.userVo.userId,
                  "pos":{
                     "x":en.position.x,
                     "y":en.position.y
                  },
                  "ps":en.userVo.ps,
                  "ac":en.currentActionState,
                  "op":1
               });
            }
            return;
         }
         if(param1.getType() == "server")
         {
            _loc2_ = param1.getBody().message;
            facade.sendNotification("NF_PLAYER_MOVE",_loc2_);
            return;
         }
         if(en.userVo.userId != UserModelManager.getIns().getCurretPlayerInfo().userId)
         {
            return;
         }
         _loc2_ = {};
         _loc2_.uid = en.userVo.userId;
         _loc2_.ex = en.position.x;
         _loc2_.ey = en.position.y;
         _loc2_.ps = en.userVo.ps;
         _loc2_.ac = en.currentActionState;
         var _loc3_:RequestVO = new RequestVO("league.leagueHandler.roleMove",{"data":_loc2_});
         _loc3_.callBackFunc = onComplete;
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onComplete(param1:Object) : void
      {
      }
   }
}

