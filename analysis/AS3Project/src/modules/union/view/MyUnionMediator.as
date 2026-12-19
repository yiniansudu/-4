package modules.union.view
{
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MyUnionMediator extends UnionBasicMediator
   {
      
      private var unionId:String;
      
      private var secondType:int;
      
      private var proxy:RequestProxy = new RequestProxy();
      
      public function MyUnionMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new MyUnionView();
         _viewer.newAddEventListener("change",onSendMessage);
         _viewer.newAddEventListener("BTN_TUICHU",onSendMessage);
         _viewer.newAddEventListener("BTN_GAIMING",onSendMessage);
         _viewer.newAddEventListener("BTN_ZHUANRANG",onSendMessage);
         _viewer.newAddEventListener("BTN_JIESAN",onSendMessage);
         _viewer.newAddEventListener("BTN_JIEDONG",onSendMessage);
         _viewer.newAddEventListener("BTN_XIUGAIGONGGAO",onSendMessage);
         _viewer.newAddEventListener("BTN_CONTRIBUTE",onSendMessage);
         _viewer.newAddEventListener("BTN_GET",onSendMessage);
         _viewer.newAddEventListener("BTN_SHOP",onSendMessage);
         _viewer.newAddEventListener("BTN_BOSS",onSendMessage);
         _viewer.newAddEventListener("BTN_TOGETHER",onSendMessage);
         _viewer.newAddEventListener("BTN_CAMP",onSendMessage);
         _viewer.newAddEventListener("BTN_PARK",onSendMessage);
         _viewer.newAddEventListener("BTN_STJ",onSendMessage);
         _viewer.newAddEventListener("BTN_LMJS",onSendMessage);
         _viewer.newAddEventListener("GET_UNION_NAME_LIST",onSendMessage);
         _viewer.newAddEventListener("BTN_TEAM",onSendMessage);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         var _loc3_:* = null;
         super.onSendMessage(param1);
         if(param1.type == "change")
         {
            facade.sendNotification("CLOSE_MY_UNION_CHILD");
            if(param1.data == 0)
            {
               MyUnionView(_viewer).addView();
            }
            else if(param1.data == 1)
            {
               facade.sendNotification("OPEN_UNION_MEMBER");
            }
            else if(param1.data == 2)
            {
               facade.sendNotification("OPEN_LOG");
            }
         }
         else if(param1.type == "BTN_TUICHU")
         {
            unionId = String(param1.data);
            secondType = 1;
            if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
            {
               facade.sendNotification("CMD_SECOND_PASSWORD",{},"input");
               return;
            }
            sendSecondMessage();
         }
         else if(param1.type == "BTN_ZHUANRANG")
         {
            unionId = String(param1.data.uid);
            secondType = 2;
            if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
            {
               facade.sendNotification("CMD_SECOND_PASSWORD",{},"input");
               return;
            }
            sendSecondMessage();
         }
         else if(param1.type == "BTN_JIESAN")
         {
            secondType = 3;
            if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
            {
               facade.sendNotification("CMD_SECOND_PASSWORD",{},"input");
               return;
            }
            sendSecondMessage();
         }
         else if(param1.type == "BTN_JIEDONG")
         {
            _loc2_ = new RequestVO("scene.leagueHandler.unfreezeLeague",{},jiedongFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else if(param1.type == "BTN_XIUGAIGONGGAO")
         {
            proxy.sendMessage("scene.leagueHandler.changeAnnouncement",xgggFunction,{"announcement":param1.data});
         }
         else if(param1.type == "BTN_CONTRIBUTE")
         {
            facade.sendNotification("OPEN_UNION_CONTRIBUTE");
         }
         else if(param1.type == "BTN_GET")
         {
            facade.sendNotification("OPEN_UNION_WELFARE");
         }
         else if(param1.type == "BTN_SHOP")
         {
            if(isOpenByLevel(2))
            {
               facade.sendNotification("CMD_CREATE_SHOP",3);
            }
         }
         else if(param1.type == "BTN_BOSS")
         {
            if(UnionModelManager.getIns().unionData.level < 4)
            {
               CreateComponent.createAutoWarnBar("联盟等级4级开放");
               return;
            }
            facade.sendNotification("CMD_CREATE_UNION_BOSS","new");
         }
         else if(param1.type == "BTN_TOGETHER")
         {
            facade.sendNotification("CLOSE_MAIN");
            facade.sendNotification("cmdCreateBattle",1007);
         }
         else if(param1.type == "BTN_CAMP")
         {
            if(isOpenByLevel(2))
            {
               facade.sendNotification("OPEN_UNION_CAMP");
            }
         }
         else if(param1.type == "BTN_PARK")
         {
            if(isOpenByLevel(2))
            {
               facade.sendNotification("CLOSE_MAIN");
               facade.sendNotification("cmdCreateBattle",1011);
            }
         }
         else if(param1.type == "BTN_STJ")
         {
            facade.sendNotification("OPEN_RECOMMEND");
         }
         else if(param1.type == "BTN_GAIMING")
         {
            proxy.sendMessage("scene.leagueHandler.updateLeagueName",renameFunction,param1.data);
         }
         else if(param1.type != "GET_UNION_NAME_LIST")
         {
            if(param1.type == "BTN_LMJS")
            {
               facade.sendNotification("OPEN_UNION_INTRODUCE");
            }
            else if(param1.type == "BTN_TEAM")
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().p2)
               {
                  CreateComponent.createAutoWarnBar("双人存档联机功能暂未开启");
                  return;
               }
               facade.sendNotification("cmdShowTeam");
               facade.sendNotification("CLOSE_MAIN");
            }
         }
      }
      
      private function sendSecondMessage() : void
      {
         var _loc2_:WarnBar = null;
         var _loc1_:RequestVO = null;
         if(secondType == 1)
         {
            _loc2_ = CreateComponent.createWarnBar("退出后联盟贡献将清零！是否确认退出？");
            _loc2_.newAddEventListener("sure",onWanrBar);
         }
         else if(secondType == 2)
         {
            _loc1_ = new RequestVO("league.leagueHandler.changeLeagueLeader",{"changeId":unionId},zhuanrangFunction);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
         else if(secondType == 3)
         {
            _loc1_ = new RequestVO("scene.leagueHandler.dissolveLeague",{},jiesanFunction);
            facade.sendNotification("cmdRequestServer",_loc1_);
         }
      }
      
      private function isOpenByLevel(param1:int) : Boolean
      {
         if(UnionModelManager.getIns().unionData.level >= param1)
         {
            return true;
         }
         if(param1 == 2)
         {
            CreateComponent.createAutoWarnBar("",3,71);
         }
         return false;
      }
      
      private function onWanrBar(param1:MoonEvent) : void
      {
         var _loc3_:WarnBar = param1.currentTarget as WarnBar;
         _loc3_.newRemoveEventListener("sure",onWanrBar);
         _loc3_.dispose();
         _loc3_ = null;
         var _loc2_:RequestVO = new RequestVO("scene.leagueHandler.leaveLeague",{"uinonId":unionId},tuichuFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function tuichuFunction(param1:Object) : void
      {
         trace(param1);
         UnionModelManager.getIns().setUnionData(null);
         UnionModelManager.getIns().unionId = "NONE";
         facade.sendNotification("CLOSE_MAIN");
      }
      
      private function zhuanrangFunction(param1:Object) : void
      {
         trace(param1);
      }
      
      private function jiesanFunction(param1:Object) : void
      {
         trace(param1);
         UnionModelManager.getIns().unionId = null;
         facade.sendNotification("CLOSE_MAIN");
      }
      
      private function jiedongFunction(param1:Object) : void
      {
         trace(param1);
         UnionModelManager.getIns().unionData.leagueStatus = 1;
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         MyUnionView(_viewer).update();
      }
      
      private function xgggFunction(param1:Object) : void
      {
         CreateComponent.createAutoWarnBar("修改成功");
         MyUnionView(_viewer).setNotice(param1.announcement);
      }
      
      private function recommendFunction(param1:Object) : void
      {
      }
      
      private function renameFunction(param1:Object) : void
      {
         trace(param1);
         UnionModelManager.getIns().unionData.name = param1.name;
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.itemId,1,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         MyUnionView(_viewer).updateName();
         CreateComponent.createAutoWarnBar("联盟名字修改成功");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_MY_UNION","CLOSE_MY_UNION_CHILD","UPDATE_UNION","UPDATE_CAMP","UPDATE_RECOMMEND","NF_SECOND_PASSWORD_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_MY_UNION":
               container.addChild(_viewer);
               _viewer.setData(UnionModelManager.getIns().unionData);
               break;
            case "CLOSE_MY_UNION_CHILD":
               MyUnionView(_viewer).removeView();
               break;
            case "UPDATE_UNION":
               MyUnionView(_viewer).update();
               break;
            case "UPDATE_CAMP":
               MyUnionView(_viewer).updateCamp();
               break;
            case "UPDATE_RECOMMEND":
               MyUnionView(_viewer).updateRecommend();
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               sendSecondMessage();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("change",onSendMessage);
         _viewer.newRemoveEventListener("BTN_TUICHU",onSendMessage);
         _viewer.newRemoveEventListener("BTN_GAIMING",onSendMessage);
         _viewer.newRemoveEventListener("BTN_ZHUANRANG",onSendMessage);
         _viewer.newRemoveEventListener("BTN_JIESAN",onSendMessage);
         _viewer.newRemoveEventListener("BTN_JIEDONG",onSendMessage);
         _viewer.newRemoveEventListener("BTN_XIUGAIGONGGAO",onSendMessage);
         _viewer.newRemoveEventListener("BTN_CONTRIBUTE",onSendMessage);
         _viewer.newRemoveEventListener("BTN_GET",onSendMessage);
         _viewer.newRemoveEventListener("BTN_SHOP",onSendMessage);
         _viewer.newRemoveEventListener("BTN_BOSS",onSendMessage);
         _viewer.newRemoveEventListener("BTN_TOGETHER",onSendMessage);
         _viewer.newRemoveEventListener("BTN_CAMP",onSendMessage);
         _viewer.newRemoveEventListener("BTN_PARK",onSendMessage);
         _viewer.newRemoveEventListener("BTN_STJ",onSendMessage);
         _viewer.newRemoveEventListener("GET_UNION_NAME_LIST",onSendMessage);
         super.onRemove();
      }
   }
}

