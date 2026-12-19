package modules.vip2.model
{
   import models.managers.EveryWeekManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import modules.utils.Unify;
   
   public class Vip2Proxy extends RequestProxy
   {
      
      public static const NAME:String = "Vip2Proxy";
      
      public function Vip2Proxy(param1:String = null, param2:Object = null)
      {
         super("Vip2Proxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.vipHandler.getOneActivityReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         var _loc2_:Object = {
            "rewardId":param1.rewardId,
            "vipLevel":param1.vip
         };
         VipModelManager.getIns().vipGiftList.push(_loc2_);
         facade.sendNotification("CMD_GET_REWARD",param1);
         facade.sendNotification("UPDATE_VIP");
      }
      
      public function getDailyReward(param1:Object) : void
      {
         sendMessage("scene.vipHandler.getDailyReward",getDailyRewardBack,param1);
      }
      
      private function getDailyRewardBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("collectPower"))
         {
            Unify.currPlayer.collectPower = param1.collectPower;
         }
         EveryWeekManager.getIns().initData(param1);
         facade.sendNotification("CMD_GET_REWARD",param1);
         facade.sendNotification("UPDATE_VIP");
      }
   }
}

