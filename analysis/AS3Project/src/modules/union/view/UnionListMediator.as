package modules.union.view
{
   import flash.utils.setTimeout;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionListMediator extends UnionBasicMediator
   {
      
      public function UnionListMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new UnionListView();
         _viewer.newAddEventListener("BTN_SQJL",onSendMessage);
         _viewer.newAddEventListener("BTN_CXSQ",onSendMessage);
         _viewer.newAddEventListener("update",onUpdateMessage);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      private function onUpdateMessage(param1:Object) : void
      {
         CreateComponent.createAutoWarnBar("获取联盟数据中,请稍等片刻.",-1);
         _viewer.addCover(-1);
         var _loc3_:RequestProxy = new RequestProxy();
         var _loc2_:int = Number(param1.data);
         if(_loc2_ == 0)
         {
            _loc3_.sendMessage("scene.leagueHandler.getRecommendLeagueList",recommendListFunction,{});
         }
         else if(_loc2_ == 1)
         {
            _loc3_.sendMessage("scene.leagueHandler.getLeagueVitalityRank",activeListFunction,{});
         }
         else if(_loc2_ == 2)
         {
            _loc3_.sendMessage("scene.leagueHandler.getLeagueList",listFunction,{"type":2});
         }
      }
      
      private function requestData() : void
      {
         onUpdateMessage({"data":0});
      }
      
      private function recommendListFunction(param1:Object) : void
      {
         UnionListView(_viewer).setRecommendDataList(param1);
         this.setData(param1);
      }
      
      private function activeListFunction(param1:Object) : void
      {
         UnionListView(_viewer).setActiveDataList(param1);
         this.setData(param1);
      }
      
      private function listFunction(param1:Object) : void
      {
         UnionListView(_viewer).setUnionDataList(param1);
         this.setData(param1);
      }
      
      private function setData(param1:Object) : void
      {
         CreateComponent.closeAutoWarnBar();
         _viewer.removeCover();
         if(_viewer)
         {
            _viewer.setData(param1);
            _viewer.visible = true;
         }
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         super.onSendMessage(param1);
         if(param1.type != "CLOSE_MAIN")
         {
            if(param1.type == "BTN_SQJL")
            {
               _loc2_ = new RequestVO("scene.leagueHandler.applyJoinLeague",param1.data,sqjlHandler);
            }
            else
            {
               _loc2_ = new RequestVO("scene.leagueHandler.cancelLeagueApply",param1.data,cxsqHandler);
            }
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function sqjlHandler(param1:Object) : void
      {
         var data:Object = param1;
         if(data.isok)
         {
            facade.sendNotification("CLOSE_MAIN");
            setTimeout(function():void
            {
               facade.sendNotification("CMD_CREATE_UNION",2);
            },500);
            return;
         }
         UnionListView(_viewer).setShowBtn(1,data.leagueId);
      }
      
      private function cxsqHandler(param1:Object) : void
      {
         trace(param1);
         UnionListView(_viewer).setShowBtn(0,param1.leagueId);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_UNION_LIST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_UNION_LIST" === _loc2_)
         {
            container.addChild(_viewer);
            requestData();
            _viewer.visible = false;
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("BTN_SQJL",onSendMessage);
         _viewer.newRemoveEventListener("BTN_CXSQ",onSendMessage);
         super.onRemove();
      }
   }
}

