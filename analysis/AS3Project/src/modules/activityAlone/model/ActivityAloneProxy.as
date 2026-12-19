package modules.activityAlone.model
{
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   
   public class ActivityAloneProxy extends RequestProxy
   {
      
      public static const NAME:String = "ActivityAloneProxy";
      
      public function ActivityAloneProxy(param1:String = null, param2:Object = null)
      {
         super("ActivityAloneProxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.playerHandler.rewardGiftByFree",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         var _loc2_:Object = JSON.parse(param1.error);
         RecordNewManager.getIns().activeList[_loc2_.activeId] = 1;
         this.updateSaveData(_loc2_);
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("NF_UPDATE_SHOUCHONG_BTN");
      }
   }
}

