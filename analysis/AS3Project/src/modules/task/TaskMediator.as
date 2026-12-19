package modules.task
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.task.controller.TaskRewardCmd;
   import modules.task.model.TaskModelManager;
   import modules.task.model.TaskProxy;
   import modules.task.view.TaskChildMediator;
   import modules.task.view.TaskWantedMediator;
   import modules.task.view.TaskWeatherMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TaskMediator extends MediatorBasic
   {
      
      private var _viewer:TaskModule;
      
      private var _type:int = 0;
      
      public function TaskMediator(param1:String = null, param2:Object = null)
      {
         NAME = "TaskMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as TaskModule;
         super.onRegister();
         if(_type == 0)
         {
            _viewer.open();
            _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
            _viewer.backFunction = backFunction;
            _viewer.showMainTask();
            facade.sendNotification("OPEN_TASK_CHILD");
         }
         else if(_type == 1)
         {
            facade.sendNotification("OPEN_TASK_WANTED");
         }
         else if(_type == 2)
         {
            facade.sendNotification("OPEN_TASK_WEATHER");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new TaskProxy("TaskProxy"));
         facade.registerCommand("REFRESH_TASK_REWARD",TaskRewardCmd);
         facade.registerMediator(new TaskChildMediator("TASK_CHILD_MEDIATOR",_viewer));
         facade.registerMediator(new TaskWantedMediator("TASK_WANTED_MEDIATOR",_viewer));
         facade.registerMediator(new TaskWeatherMediator("TASK_WEATHER_MEDIATOR",_viewer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         loop1:
         switch(param1.getName())
         {
            case "REFRESH_TASK":
               switch(param1.getBody())
               {
                  case 0:
                     _viewer.showMainTask();
                     break loop1;
                  case 3:
                  case 4:
                     break;
                  case 2:
                     _loc2_ = int(param1.getType());
                     if(_loc2_ == -2)
                     {
                        _viewer.showMainTask(TaskModelManager.getIns().dayTaskVos);
                     }
                     else
                     {
                        _viewer.updateIconBtn(_loc2_);
                     }
                     _viewer.updateDayText();
                     break loop1;
                  case 1:
                     _loc2_ = int(param1.getType());
                     if(_loc2_ == -2)
                     {
                        _viewer.showMainTask(TaskModelManager.getIns().getBranchTaskVos());
                        break loop1;
                     }
                     _viewer.updateIconBtn(_loc2_);
                     break loop1;
               }
               _viewer.checkHasWanted();
               _viewer.showMainTask(TaskModelManager.getIns().getWantedTaskVos());
               break;
            case Const.CLOSE_MODULE:
               removeMySelf();
               break;
            case "UPDATE_TIME_REPEAT":
               _viewer.updateDayText();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["REFRESH_TASK",Const.CLOSE_MODULE,"UPDATE_TIME_REPEAT"];
      }
      
      private function backFunction(param1:Object) : void
      {
         facade.sendNotification("UPDATE_TASK_CHILD",param1);
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:* = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      public function set type(param1:int) : void
      {
         _type = param1;
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("TaskProxy");
         facade.removeMediator("TASK_CHILD_MEDIATOR");
         facade.removeMediator("TASK_WANTED_MEDIATOR");
         facade.removeMediator("TASK_WEATHER_MEDIATOR");
         facade.removeMediator("REFRESH_TASK_REWARD");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

