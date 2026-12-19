package modules.union.view
{
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionMemberMediator extends UnionBasicMediator
   {
      
      private var data:Object;
      
      public function UnionMemberMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new UnionMemberView();
         _viewer.newAddEventListener("change",onSendMessage);
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var obj:Object;
         var rvo:RequestVO;
         var leagueId:String;
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         super.onSendMessage(e);
         obj = e.data;
         trace(obj.type);
         leagueId = UnionModelManager.getIns().unionId;
         switch(obj.type)
         {
            case "rm":
               rvo = new RequestVO("league.leagueHandler.appointViceLeader",{
                  "viceLeaderId":e.data.uid,
                  "post":e.data.post
               },rmFunction);
               break;
            case "cz":
               rvo = new RequestVO("league.leagueHandler.appointViceLeader",{
                  "viceLeaderId":e.data.uid,
                  "post":0
               },czFunction);
               break;
            case "tg":
               _viewer.addCover(1);
               rvo = new RequestVO("scene.leagueHandler.applyJoinLeagueReply",{
                  "leagueId":leagueId,
                  "applicantId":obj.uid,
                  "reply":1
               },tgFunction);
               rvo.allwayCallBack = function(param1:Object):void
               {
                  UnionMemberView(_viewer).removeOneData();
               };
               break;
            case "jj":
               _viewer.addCover(1);
               rvo = new RequestVO("scene.leagueHandler.applyJoinLeagueReply",{
                  "leagueId":leagueId,
                  "applicantId":obj.uid,
                  "reply":0
               },jjFunction);
               break;
            case "getList":
               if(obj.num == 0)
               {
                  rvo = new RequestVO("league.leagueHandler.getLeagueMemberInfoList",{},memberListFunction);
               }
               else
               {
                  rvo = new RequestVO("league.leagueHandler.getLeagueApplyList",{},applyListFunction);
               }
               break;
            case "tc":
               if(UnionMemberView(_viewer).tcNum == 0)
               {
                  CreateComponent.createAutoWarnBar("",3,88);
                  return;
               }
               data = obj;
               if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
               {
                  facade.sendNotification("CMD_SECOND_PASSWORD",{},"input");
                  return;
               }
               sendSecondMessage();
               return;
            case "qbjj":
               if(UnionMemberView(_viewer).hasApplyList)
               {
                  warnBar = CreateComponent.createWarnBar("是否全部拒绝?");
                  warnBar.dataObj = obj;
                  warnBar.dataObj.type = "qbjj";
                  warnBar.newAddEventListener("sure",onWanrBar);
               }
               return;
            case "sqsz":
               facade.sendNotification("OPEN_SETAPPLY");
               return;
         }
         facade.sendNotification("cmdRequestServer",rvo);
      }
      
      private function sendSecondMessage() : void
      {
         var _loc1_:WarnBar = null;
         if(data)
         {
            _loc1_ = CreateComponent.createWarnBar("是否踢出此人?");
            _loc1_.dataObj = data;
            _loc1_.dataObj.type = "tc";
            _loc1_.newAddEventListener("sure",onWanrBar);
         }
      }
      
      private function onWanrBar(param1:MoonEvent) : void
      {
         var _loc4_:RequestVO = null;
         var _loc5_:WarnBar = param1.currentTarget as WarnBar;
         var _loc3_:Object = _loc5_.dataObj;
         _loc5_.newRemoveEventListener("sure",onWanrBar);
         _loc5_.dispose();
         _loc5_ = null;
         var _loc2_:String = UnionModelManager.getIns().unionId;
         if(_loc3_.type == "tc")
         {
            _loc4_ = new RequestVO("scene.leagueHandler.kickMember",{
               "leagueId":_loc2_,
               "kickedUserId":_loc3_.uid
            },tcFunction);
         }
         else if(_loc3_.type == "qbjj")
         {
            _loc4_ = new RequestVO("scene.leagueHandler.cancelAllJoinLeague",{
               "leagueId":_loc2_,
               "type":_loc3_.refuseType,
               "uids":_loc3_.uids
            },qbjjFunction);
         }
         facade.sendNotification("cmdRequestServer",_loc4_);
      }
      
      private function rmFunction(param1:Object) : void
      {
         UnionMemberView(_viewer).setPost(param1.viceLeaderId,param1.post);
      }
      
      private function czFunction(param1:Object) : void
      {
         UnionMemberView(_viewer).setPost(param1.viceLeaderId,param1.post);
      }
      
      private function tcFunction(param1:Object) : void
      {
         if(param1.kickNum)
         {
            UnionModelManager.getIns().unionData.userNum--;
            UnionModelManager.getIns().unionData.kickNum = param1.kickNum;
            facade.sendNotification("UPDATE_UNION");
         }
         if(param1.error)
         {
            CreateComponent.createAutoWarnBar(param1.error);
         }
         UnionMemberView(_viewer).removeOneData();
      }
      
      private function tgFunction(param1:Object) : void
      {
         if(param1.error)
         {
            CreateComponent.createAutoWarnBar(param1.error);
         }
         UnionMemberView(_viewer).removeOneData();
      }
      
      private function jjFunction(param1:Object) : void
      {
         if(param1.error)
         {
            CreateComponent.createAutoWarnBar(param1.error);
         }
         UnionMemberView(_viewer).removeOneData();
      }
      
      private function qbjjFunction(param1:Object) : void
      {
         _viewer.setData(param1);
      }
      
      private function memberListFunction(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         trace(param1);
         if(_viewer)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.memberInfoList.length)
            {
               _loc2_ = param1.memberInfoList[_loc3_];
               if(_loc2_.uid == UnionModelManager.getIns().unionData.leaderId)
               {
                  _loc2_.leaguePost = 2;
                  if(GameData.uid == _loc2_.uid)
                  {
                     UnionModelManager.getIns().unionPost = 2;
                  }
               }
               _loc3_++;
            }
            _viewer.setData(param1);
         }
      }
      
      private function applyListFunction(param1:Object) : void
      {
         trace(param1);
         _viewer.setData(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_UNION_MEMBER","CLOSE_MY_UNION_CHILD","NF_SECOND_PASSWORD_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_UNION_MEMBER":
               container.addChild(_viewer);
               UnionMemberView(_viewer).updateTabbar();
               break;
            case "CLOSE_MY_UNION_CHILD":
               _viewer.removeFromParent();
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               sendSecondMessage();
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

