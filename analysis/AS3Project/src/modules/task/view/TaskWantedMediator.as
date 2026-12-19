package modules.task.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.EveryWeekManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TaskVo;
   import modules.task.model.TaskProxy;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TaskWantedMediator extends Mediator
   {
      
      private var container:Sprite;
      
      private var _viewer:TaskWantedView;
      
      private var warnBar:WarnBar;
      
      private var proxy:TaskProxy;
      
      public function TaskWantedMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new TaskWantedView();
      }
      
      private function initView() : void
      {
         proxy = facade.retrieveProxy("TaskProxy") as TaskProxy;
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_refresh").addEventListener("click",onClick);
         _viewer.getBtn("btn_add").addEventListener("click",onClick);
         _viewer.newAddEventListener("REFRESH_WANTED_TASK",autoRequest);
         _viewer.newAddEventListener("RECEIVE_TASK",onSendMessage);
         _viewer.newAddEventListener("GO_BATTLE",onSendMessage);
         _viewer.newAddEventListener("GET_REWARD",onSendMessage);
         _viewer.newAddEventListener("change",onChange);
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         autoRequest();
         _viewer.addCover(1);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:TaskVo = param1.data as TaskVo;
         if(param1.type == "RECEIVE_TASK")
         {
            _loc3_ = new RequestVO("scene.taskHandler.startTask",{"taskId":_loc2_.id},backFunReceiveTask);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
         else if(param1.type == "GET_REWARD")
         {
            _loc3_ = new RequestVO("scene.taskHandler.handoverTask",{"taskId":_loc2_.id},backFunGetReward);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
         else if(param1.type == "GO_BATTLE")
         {
            facade.sendNotification(Const.CLOSE_MODULE,"task");
            facade.sendNotification(Const.GO_TO_DUNGEON,{
               "dungeonId":_loc2_.dungeonId,
               "dungeonLevel":_loc2_.dungeonLevel
            });
         }
      }
      
      private function backFunReceiveTask(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("揭榜成功");
         var _loc2_:Object = param1.taskData[0];
         UserModelManager.getIns().getCurretPlayerInfo().taskListVo.add(_loc2_);
         _viewer.updateItem();
         if(_viewer.wantType == 0)
         {
            _viewer.updateNumber(-1);
            if(_viewer.isDoubleReward(_loc2_))
            {
               _viewer.updateNumber(-1);
            }
         }
      }
      
      private function backFunGetReward(param1:Object) : void
      {
         facade.sendNotification("REFRESH_TASK_REWARD",param1);
         _viewer.updateItem(param1["taskId"]);
         if(_viewer.wantType == 1)
         {
            _viewer.updateNumber(-1);
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var num:int;
         var ticket:int;
         var event:MouseEvent = param1;
         switch(event.currentTarget)
         {
            case _viewer.getBtn("btn_close"):
               facade.sendNotification(Const.CLOSE_MODULE);
               break;
            case _viewer.getBtn("btn_refresh"):
               if(EveryWeekManager.getIns().shenYuTaskdailyMax >= _viewer.syWantedVo.dailyMax)
               {
                  _viewer.alert(276);
                  return;
               }
               proxy.againSure(0,"是否花费" + _viewer.syWantedVo.shenyuRefreshTicket + "点券刷新神域悬赏任务？\n              （必出魂石任务）").backFunction = function():void
               {
                  proxy.getShenYuWantedTask({"force":1});
               };
               break;
            case _viewer.getBtn("btn_add"):
               num = _viewer.total;
               ticket = _viewer.wantType == 0 ? CommonConfig.wantedBuyPointTicket : _viewer.syWantedVo.ticket;
               if(_viewer.number < num)
               {
                  warnBar = CreateComponent.createWarnBar("是否消耗" + ticket + "点券增加任务次数？");
                  warnBar.newAddEventListener("sure",onWarnBar);
                  warnBar.dataObj = 2;
               }
               else
               {
                  CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(51));
               }
         }
      }
      
      private function onWarnBar(param1:MoonEvent = null) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:int = 1;
         if(warnBar != null)
         {
            _loc2_ = warnBar.dataObj as int;
            warnBar.newRemoveEventListener("sure",onWarnBar);
            warnBar.dispose();
            warnBar = null;
         }
         if(_loc2_ == 1)
         {
            _loc3_ = new RequestVO("scene.taskHandler.lookupWantedTask",{"isRefresh":2},backFunRefresh);
            facade.sendNotification("cmdRequestServer",_loc3_);
            return;
         }
         if(_viewer.wantType == 0)
         {
            proxy.buyTaskNum(backFunAdd);
            return;
         }
         proxy.buyShenyuTaskNum({});
      }
      
      private function autoRequest(param1:MoonEvent = null) : void
      {
         var _loc2_:RequestVO = null;
         if(_viewer.wantType == 0)
         {
            _loc2_ = new RequestVO("scene.taskHandler.lookupWantedTask",{"isRefresh":1},backFunRefresh);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else if(_viewer.wantType == 1)
         {
            proxy.getShenYuWantedTask({"force":0});
         }
      }
      
      private function backFunAdd(param1:Object) : void
      {
         trace(param1);
         _viewer.updateNumber(1);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
      }
      
      private function backFunRefresh(param1:Object) : void
      {
         trace(param1);
         if(param1.isRefresh == 2)
         {
            CreateComponent.createAutoWarnBar("刷新成功");
         }
         _viewer.setData(param1);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TASK_WANTED","UPDATE_SY_TASK","UPDATE_TIME_REPEAT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TASK_WANTED":
               container.addChild(_viewer);
               _viewer.initView();
               initView();
               autoRequest();
               break;
            case "UPDATE_SY_TASK":
               _viewer.setData(param1.getBody());
               break;
            case "UPDATE_TIME_REPEAT":
               if(_viewer.parent)
               {
                  _viewer.setNumber();
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

