package modules.dailyTask.model
{
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   
   public class DailyTaskProxy extends RequestProxy
   {
      
      public static const NAME:String = "DailyTaskProxy";
      
      public function DailyTaskProxy(param1:String = null, param2:Object = null)
      {
         super("DailyTaskProxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.dailyTaskHandler.getTaskReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         updateSaveData(param1);
         DailyTaskManager.getIns().initTaskData(param1.dailyTaskInfo);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function getProgressReward(param1:Object) : void
      {
         sendMessage("scene.dailyTaskHandler.getProgressReward",getProgressRewardBack,param1);
      }
      
      protected function getProgressRewardBack(param1:Object) : void
      {
         updateSaveData(param1);
         DailyTaskManager.getIns().initTaskData(param1.dailyTaskInfo);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      override public function updateSaveData(param1:Object) : void
      {
         var _loc5_:Object = null;
         var _loc6_:ItemVo = null;
         var _loc4_:UpdateVo = null;
         CreateComponent.createAutoWarnBar("领取成功");
         var _loc2_:Number = 0;
         var _loc3_:int = 1;
         if(param1.hasOwnProperty("items") && param1.items.length > 0)
         {
            _loc2_ = Number(param1.items[0].id);
            _loc3_ = int(param1.items[0].count);
         }
         else if(param1.hasOwnProperty("fashions") && param1.fashions.length > 0)
         {
            _loc2_ = Number(param1.fashions[0].id);
            _loc5_ = param1.fashions[0];
         }
         if(_loc2_ > 0)
         {
            _loc6_ = new ItemVo();
            _loc6_.setItemIdNum(_loc2_,_loc3_);
            if(_loc5_)
            {
               _loc6_.buildFromObject(_loc5_);
            }
            _loc4_ = new UpdateVo();
            _loc4_.itemVo = _loc6_;
            _loc4_.type = 0;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc4_);
         }
      }
   }
}

