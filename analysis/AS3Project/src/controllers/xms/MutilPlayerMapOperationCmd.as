package controllers.xms
{
   import controllers.GoToTownCmd;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.net.LoginSocketProxy;
   import models.vo.RequestVO;
   import models.vo.SameMapRelationVo;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MutilPlayerMapOperationCmd extends SimpleCommand
   {
      
      public static const Enter:int = 0;
      
      public static const Move:int = 1;
      
      public static const EXIT:int = 3;
      
      public static const BROADCASET:int = 4;
      
      public static const GET_SERVRE_TIME:int = 5;
      
      public static const KICK:int = 6;
      
      public static var NeedSendMove:Boolean;
      
      private var route:String;
      
      private var op:int;
      
      private var callBack:Function;
      
      private var requ:RequestVO;
      
      public function MutilPlayerMapOperationCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         if(param1.getType() == "server")
         {
            if(param1.getBody().type == "onEnterMap")
            {
               _loc2_ = param1.getBody().message;
               if(_loc2_.hasOwnProperty("length"))
               {
                  addPlayer(_loc2_ as Array);
               }
               else
               {
                  addPlayer([param1.getBody().message]);
               }
            }
            else if(param1.getBody().type == "onMoveMap")
            {
               facade.sendNotification("CMD_RoleMove",param1.getBody(),"server2");
            }
            else if(param1.getBody().type == "onExitMap")
            {
               _loc3_ = param1.getBody().message;
               facade.sendNotification("NF_REMOVE_PLAYER",_loc3_);
               BattleModelManager.getIns().League_remove(_loc3_.uid);
            }
            facade.sendNotification("UPDATE_PLAYER_LIST");
            return;
         }
         op = param1.getBody().op;
         callBack = param1.getBody().back;
         var _loc4_:Object = null;
         switch(op)
         {
            case 0:
               route = "scene.mapHandler.enter";
               _loc4_ = param1.getBody();
               break;
            case 1:
               route = "scene.mapHandler.move";
               _loc4_ = param1.getBody();
               break;
            case 3:
               if(GoToTownCmd.gotoMenu)
               {
                  return;
               }
               route = "scene.mapHandler.exit";
               break;
            case 4:
               route = "map.mainlandHandler.broadcast";
         }
         requ = new RequestVO(route,_loc4_,handReceiveOnRequest);
         facade.sendNotification("cmdRequestServer",requ);
      }
      
      private function getProxy() : LoginSocketProxy
      {
         return facade.retrieveProxy("LoginSocketProxy") as LoginSocketProxy;
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         if(param1.error)
         {
            facade.sendNotification("CMD_CODE_ERROR",param1.error);
         }
         if(param1.code == 200)
         {
            if(op == 0)
            {
               NeedSendMove = param1.enter;
               addPlayer(param1.users);
               UserModelManager.getIns().getCurretPlayerInfo().p1.sameMapRelation = new SameMapRelationVo(param1.me);
               facade.sendNotification("UPDATE_PLAYER_LIST");
            }
            else if(op != 3)
            {
               if(op != 1)
               {
                  if(op == 4)
                  {
                     trace("进入");
                  }
               }
            }
            if(callBack != null)
            {
               callBack.call();
            }
         }
      }
      
      private function addPlayer(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:UserVO = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = param1[_loc4_];
            if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.id == _loc2_.mapId)
            {
               if(!_loc2_.name)
               {
                  _loc2_.name = _loc2_.uid;
               }
               _loc3_ = UserVO.buildFromPinfo(_loc2_.p1,_loc2_.uid,_loc2_.name);
               _loc3_.campId = 0;
               _loc3_.rid = _loc2_.rid;
               _loc3_.leagueId = _loc2_.leagueId;
               _loc3_.sameMapRelation = new SameMapRelationVo(_loc2_);
               _loc3_.isTown = true;
               _loc3_.ps = 1;
               _loc3_.x = _loc2_.pos.x;
               _loc3_.y = _loc2_.pos.y;
               BattleModelManager.getIns().League_add(_loc3_);
            }
            _loc4_++;
         }
      }
   }
}

