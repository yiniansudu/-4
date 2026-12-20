package modules.vip2.model
{
   import models.proxys.RequestProxy;
   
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
         facade.sendNotification("CMD_GET_REWARD",param1);
         LocalHold.saveDataAll();
      }
   }
}

