package controllers
{
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EnterLeagueRoomCmd extends SimpleCommand
   {
      
      public function EnterLeagueRoomCmd()
      {
         super();
         "CMD_EnterLeagueRoom";
      }
      
      override public function execute(param1:INotification) : void
      {
         if(param1.getType() == "server")
         {
            onComplete({"userList":[param1.getBody().message]});
            return;
         }
         var _loc2_:RequestVO = new RequestVO("scene.leagueHandler.enterLeagueRoom2",null);
         _loc2_.callBackFunc = onComplete;
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onComplete(param1:Object) : void
      {
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc3_:UserVO = null;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param1.userList.length)
         {
            _loc5_ = param1.userList[_loc6_].p1Info;
            if(param1.userList[_loc6_].userId != UserModelManager.getIns().getCurretPlayerInfo().userId)
            {
               _loc3_ = UserVO.buildFromPinfo(_loc5_,param1.userList[_loc6_].userId,param1.userList[_loc6_].name);
               _loc3_.ps = 1;
               _loc3_.rid = _loc5_.recordId;
               if(_loc5_.hasOwnProperty("ex"))
               {
                  _loc3_.x = _loc5_.ex;
                  _loc3_.y = _loc5_.ey;
               }
               else
               {
                  _loc3_.x = -1;
                  _loc3_.y = -1;
               }
               BattleModelManager.getIns().League_add(_loc3_);
               _loc5_ = param1.userList[_loc6_].p2Info;
               if(_loc5_)
               {
                  _loc3_ = UserVO.buildFromPinfo(_loc5_,param1.userList[_loc6_].userId,param1.userList[_loc6_].name);
                  _loc3_.ps = 2;
                  if(_loc5_.hasOwnProperty("ex"))
                  {
                     _loc3_.x = _loc5_.ex;
                     _loc3_.y = _loc5_.ey;
                  }
                  else
                  {
                     _loc3_.x = -1;
                     _loc3_.y = -1;
                  }
                  BattleModelManager.getIns().League_add(_loc3_);
               }
            }
            _loc6_++;
         }
         if(param1.hasOwnProperty("curDecoration"))
         {
            BattleModelManager.getIns().CurrentDecor = param1.curDecoration;
            if(BattleModelManager.getIns().CurrentDecor == null)
            {
               BattleModelManager.getIns().CurrentDecor = [];
            }
            _loc2_ = BattleModelManager.getIns().CurrentDecor;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               facade.sendNotification("nfDecor",_loc2_[_loc4_].itemId,"add");
               _loc4_++;
            }
         }
      }
   }
}

