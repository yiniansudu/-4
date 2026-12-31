package modules.task.view
{
   import com.ywxgame.models.manager.EventManager;
   import flash.display.Sprite;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.TaskVo;
   import modules.task.model.TaskModelManager;
   import modules.task.model.TaskProxy;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   import models.vo.task.TaskListVo;
   public class TaskChildMediator extends Mediator
   {
      
      private var _viewer:TaskChildView;
      
      private var container:Sprite;
      
      private var proxy:TaskProxy;
      
      public function TaskChildMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         proxy = facade.retrieveProxy("TaskProxy") as TaskProxy;
         container = param2 as Sprite;
         _viewer = new TaskChildView();
         _viewer.x = 410;
         _viewer.y = 143;
         _viewer.newAddEventListener("GET_REWARD",onSendMessage);
         _viewer.newAddEventListener("GO_BATTLE",onSendMessage);
         _viewer.newAddEventListener("REMOVE_TASK",onSendMessage);
         _viewer.newAddEventListener("RECEIVE_TASK",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:TaskVo = null;
         var _loc4_:WarnBar = null;
         trace(param1.data);
         if(param1.type == "GET_REWARD")
         {
            proxy.commit({"taskId":param1.data});
         }
         else if(param1.type == "GO_BATTLE")
         {
            facade.sendNotification(Const.CLOSE_MODULE,"task");
            _loc2_ = param1.data as TaskVo;
            if(_loc2_.openModule)
            {
               proxy.openModule(_loc2_.openModule,_loc2_.openModuleParam,true);
            }
            else
            {
               facade.sendNotification(Const.GO_TO_DUNGEON,{
                  "dungeonId":_loc2_.dungeonId,
                  "dungeonLevel":_loc2_.dungeonLevel
               });
            }
         }
         else if(param1.type == "REMOVE_TASK")
         {
            _loc4_ = CreateComponent.createWarnBar("是否放弃此任务");
            _loc4_.newAddEventListener("sure",onWarnBar);
            _loc4_.dataObj = param1.data;
         }
         else if(param1.type == "RECEIVE_TASK")
         {
            _loc2_ = param1.data as TaskVo;
            _loc3_ = new RequestVO("scene.taskHandler.startTask",{"taskId":_loc2_.id},backFunReceiveTask);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
      }
      
      private function onWarnBar(param1:MoonEvent) : void
      {
         var _loc4_:WarnBar = param1.currentTarget as WarnBar;
         var _loc2_:int = int(_loc4_.dataObj);
         _loc4_.dispose();
         _loc4_ = null;
         var _loc3_:RequestVO = new RequestVO("scene.taskHandler.deleteTask",{"taskId":_loc2_},backFunRemoveTask);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function backFunReceiveTask(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("任务接受成功");
         UserModelManager.getIns().getCurretPlayerInfo().taskListVo.add(param1.taskData[0]);
         var _loc2_:TaskVo = TaskModelManager.getIns().updateTaskVoState(param1.taskData[0]);
         if(_loc2_)
         {
            if(_loc2_.taskClass == 2)
            {
               var _loc3_:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
               var _loc4_:Number = _loc3_.dailyTasksNum + 1;
               _loc3_.dailyTasksNum = _loc4_;
            }
            if(param1.taskData[0].taskState == 0)
            {
               facade.sendNotification("REFRESH_TASK",_loc2_.taskClass,(0).toString());
            }
            else if(param1.taskData[0].taskState == 1)
            {
               facade.sendNotification("REFRESH_TASK",_loc2_.taskClass,(1).toString());
            }
         }
      }
      
      private function backFunGetReward(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:RequestVO = null;
         facade.sendNotification("REFRESH_TASK_REWARD",param1);
         var _loc2_:TaskVo = TaskModelManager.getIns().getTaskVoById(param1["taskId"]);
         _loc3_ = _loc2_.taskClass;
         _viewer.removeData();
         if(_loc3_ == 0)
         {
            TaskModelManager.getIns().removeTaskInfoVoById(_loc2_.id);
            var list:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
            var nextId:int = _loc2_.nextTaskId;
            if(nextId > 0 && list.pendingSuccessor == nextId)
            {
               list.refreshSuccessor = true;
            }
            else if(nextId > 0 && !list.getTaskInfoById(nextId) && !list.getTaskOldById(nextId)
               && TaskModelManager.getIns().getTaskVoById(nextId))
            {
               _loc4_ = new RequestVO("scene.taskHandler.startTask",{"taskId":_loc2_.nextTaskId},backFunStartTask);
               facade.sendNotification("cmdRequestServer",_loc4_);
            }
            EventManager.emit("evt_finish_task",{"taskId":_loc2_.id});
         }
         else if(_loc3_ == 2)
         {
            TaskModelManager.getIns().removeTaskInfoVoById(_loc2_.id);
         }
         else if(_loc3_ == 1)
         {
            TaskModelManager.getIns().removeTaskInfoVoById(_loc2_.id);
         }
         facade.sendNotification("REFRESH_TASK",_loc3_,(-2).toString());
      }
      
      private function backFunStartTask(param1:Object) : void
      {
         var _loc2_:int = 0;
         trace("接受任务成功" + param1);
         UserModelManager.getIns().getCurretPlayerInfo().taskListVo.add(param1["taskData"][0]);
         if(param1["taskData"][0]["taskId"] < 10000)
         {
            _loc2_ = 0;
         }
         facade.sendNotification("REFRESH_TASK",_loc2_);
      }
      
      private function backFunRemoveTask(param1:Object) : void
      {
         trace(param1);
         _viewer.removeData();
         UserModelManager.getIns().getCurretPlayerInfo().taskListVo.remove(param1["taskId"]);
         var _loc2_:TaskVo = TaskModelManager.getIns().getTaskVoById(param1["taskId"]);
         facade.sendNotification("REFRESH_TASK",_loc2_.taskClass,(-1).toString());
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_TASK_CHILD","OPEN_TASK_CHILD","UPDATE_GET_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TASK_CHILD":
               container.addChild(_viewer);
               break;
            case "UPDATE_TASK_CHILD":
               LocalHold.showMsg("任务" + param1.getBody());
               _viewer.setData(param1.getBody());
               break;
            case "UPDATE_GET_REWARD":
               backFunGetReward(param1.getBody());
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

