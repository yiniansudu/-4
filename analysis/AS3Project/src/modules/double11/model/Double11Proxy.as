package modules.double11.model
{
   import models.proxys.RequestProxy;
   import modules.utils.Unify;
   
   public class Double11Proxy extends RequestProxy
   {
      
      public static const NAME:String = "Double11Proxy";
      
      public function Double11Proxy(param1:String = null, param2:Object = null)
      {
         super("Double11Proxy",param2);
      }
      
      public function feed(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.feedDog",feedBack,param1);
      }
      
      private function feedBack(param1:Object) : void
      {
         var _loc3_:int = int(param1.addLike);
         var _loc2_:String = Unify.tip(_loc3_ < 6 ? 210 : 211,_loc3_);
         alert(0,_loc2_);
         param1["removeItems"] = [{
            "id":param1.subItemId,
            "num":1
         }];
         updateSaveData(param1);
         Double11Manager.getIns().initData(param1.feedDog);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function buy(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.unlockFeedDogReward1",buyBack,param1);
      }
      
      private function buyBack(param1:Object) : void
      {
         updateSaveData(param1);
         Double11Manager.getIns().initData(param1.feedDog);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.getFeedDogReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         updateSaveData(param1);
         Double11Manager.getIns().initData(param1.feedDog);
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

