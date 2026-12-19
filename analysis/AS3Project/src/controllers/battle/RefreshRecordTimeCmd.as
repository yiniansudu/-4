package controllers.battle
{
   import models.managers.DateModelManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.vo.RecordVO;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RefreshRecordTimeCmd extends SimpleCommand
   {
      
      public function RefreshRecordTimeCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc4_:RecordVO = null;
         "CMD_REFRESH_RECORD_TIME";
         var _loc2_:Object = param1.getBody();
         if(_loc2_ && _loc2_["isNewPlayer"])
         {
            _loc3_ = int(_loc2_.rid);
            _loc4_ = UserModelManager.getIns().getRecord()[_loc3_];
            _loc4_.active = 1;
            _loc4_.p1 = new UserVO();
            _loc4_.p1.level = 1;
            _loc4_.p1.kindName = ManModelManager.getIns().getManById(_loc2_.roleId1,"role").name;
            if(_loc2_.roleId2)
            {
               _loc4_.p2 = new UserVO();
               _loc4_.p2.level = 1;
               _loc4_.p2.kindName = ManModelManager.getIns().getManById(_loc2_.roleId2,"role").name;
            }
            _loc4_.logoutTime = DateModelManager.getIns().getLocalDate().getTime() / 1000;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().rootRecordIndex;
            _loc4_ = UserModelManager.getIns().getRecord()[_loc3_];
            _loc4_.p1.level = UserModelManager.getIns().getCurretPlayerInfo().p1.level;
            if(_loc4_.p2)
            {
               _loc4_.p2.level = UserModelManager.getIns().getCurretPlayerInfo().p2.level;
            }
            else if(UserModelManager.getIns().getCurretPlayerInfo().p2)
            {
               _loc4_.p2 = new UserVO();
               _loc4_.p2.level = UserModelManager.getIns().getCurretPlayerInfo().p2.level;
               _loc4_.p2.kindName = UserModelManager.getIns().getCurretPlayerInfo().p2.roleName;
            }
            _loc4_.logoutTime = DateModelManager.getIns().getLocalDate().getTime() / 1000;
         }
      }
   }
}

