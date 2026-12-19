package modules.task.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.module.TaskVo;
   import models.vo.players.UpdateVo;
   import modules.task.model.TaskModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TaskWeatherMediator extends Mediator
   {
      
      private var _viewer:TaskWeatherView;
      
      private var container:Sprite;
      
      public function TaskWeatherMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _viewer = new TaskWeatherView();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = {"itemId":param1.data};
         var _loc3_:RequestVO = new RequestVO("scene.taskHandler.startSpecialTask",_loc2_,backUseItem);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function backUseItem(param1:Object) : void
      {
         var _loc3_:TaskVo = null;
         var _loc4_:UpdateVo = null;
         var _loc2_:PropVo = null;
         if(param1.taskData)
         {
            UserModelManager.getIns().getCurretPlayerInfo().taskListVo.add(param1.taskData);
            _loc3_ = TaskModelManager.getIns().getTaskVoById(param1.taskData.taskId);
            if(_loc3_)
            {
               CreateComponent.createAutoWarnBar("成功接受悬赏任务" + _loc3_.name);
            }
            _loc4_ = new UpdateVo();
            _loc4_.itemId = param1.itemId;
            _loc4_.num = 1;
            _loc4_.type = 2;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc4_);
            _loc2_ = ItemVoManager.getIns().getPropVoById(param1.itemId);
            if(_loc2_)
            {
               facade.sendNotification("NF_CHANGE_WEATHER",{"weather":_loc2_.rewardId});
            }
            _viewer.update();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TASK_WEATHER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_TASK_WEATHER" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
      }
   }
}

