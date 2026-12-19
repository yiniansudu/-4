package modules.redPacket.model
{
   import models.proxys.RequestProxy;
   
   public class RedPacketProxy extends RequestProxy
   {
      
      public static const NAME:String = "RedPacketProxy";
      
      public var isMoreOpen:Boolean = false;
      
      public function RedPacketProxy(param1:String = null, param2:Object = null)
      {
         super("RedPacketProxy",param2);
      }
      
      public function getRedGift(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.getHolidayRedPacketReward",getRedGiftBack,param1);
      }
      
      private function getRedGiftBack(param1:Object) : void
      {
         RedPacketManager.getIns().initData(param1);
         this.updateSaveData(param1);
      }
      
      public function getInfo() : void
      {
         sendMessage("scene.holidayHandler.getHolidayRedPacketData",getInfoBack,{});
      }
      
      private function getInfoBack(param1:Object) : void
      {
         if(param1.error)
         {
            this.alert(0,param1.error);
            facade.sendNotification("CLOSE_MY");
            return;
         }
         RedPacketManager.getIns().initData(param1);
         facade.sendNotification("UPDATE_RED_DATA");
      }
   }
}

