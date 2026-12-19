package modules.task.model
{
   import models.managers.EveryWeekManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   
   public class TaskProxy extends RequestProxy
   {
      
      public static const NAME:String = "TaskProxy";
      
      public function TaskProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function getShenYuWantedTask(param1:Object) : void
      {
         if(param1.force == 1)
         {
            sendMessageSPW("scene.taskHandler.lookupShenYuWantedTask",syWantedTaskBack,param1);
         }
         else
         {
            sendMessage("scene.taskHandler.lookupShenYuWantedTask",syWantedTaskBack,param1);
         }
      }
      
      private function syWantedTaskBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         facade.sendNotification("UPDATE_SY_TASK",param1);
         EveryWeekManager.getIns().initData(param1);
      }
      
      public function buyTaskNum(param1:Function) : void
      {
         sendMessageSPW("scene.taskHandler.buyWantedTaskNum",param1,{});
      }
      
      public function buyShenyuTaskNum(param1:Object) : void
      {
         sendMessageSPW("scene.taskHandler.buyShenyuTaskNum",buyShenyuTaskNumBack,param1);
      }
      
      private function buyShenyuTaskNumBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         facade.sendNotification("UPDATE_SY_TASK",param1);
      }
      
      public function commit(param1:Object) : void
      {
         sendMessage("scene.taskHandler.handoverTask",commitBack,param1);
      }
      
      protected function commitBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_GET_REWARD",param1);
      }
   }
}

