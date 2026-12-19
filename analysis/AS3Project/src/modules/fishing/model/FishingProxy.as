package modules.fishing.model
{
   import models.GameData;
   import models.constants.Const;
   import models.managers.ActivityTaskManager;
   import models.managers.EveryWeekManager;
   import models.proxys.RequestProxy;
   import models.vo.module.FishVo;
   import modules.utils.Unify;
   
   public class FishingProxy extends RequestProxy
   {
      
      public static const NAME:String = "PetElfProxy";
      
      public static var data:Object;
      
      private static var _config:FishVo;
      
      public function FishingProxy(param1:String = null, param2:Object = null)
      {
         super("PetElfProxy",param2);
      }
      
      public static function get cdTime() : Number
      {
         if(FishingProxy.data)
         {
            return FishingProxy.data.cd;
         }
         return 0;
      }
      
      public static function get logs() : Array
      {
         if(FishingProxy.data)
         {
            return FishingProxy.data.logs;
         }
         return [];
      }
      
      public static function get task() : Array
      {
         return ActivityTaskManager.getIns().getTasksByTaskClass(100);
      }
      
      public static function get config() : FishVo
      {
         if(!_config)
         {
            _config = Unify.vo(1,"Fish.xml");
         }
         return _config;
      }
      
      public static function getFishConfig(param1:int) : Object
      {
         var _loc2_:String = config["fish" + param1];
         return JSON.parse(_loc2_);
      }
      
      public function getInfo(param1:Object) : void
      {
         sendMessage("scene.playerFourthHandler.getFishInfo",getInfoBack,param1,allwayCBInfo);
      }
      
      private function getInfoBack(param1:Object) : void
      {
         updateInfo(param1);
         facade.sendNotification("FISH_INIT_DATA");
      }
      
      private function allwayCBInfo(param1:Object) : void
      {
         if(param1.code != 200)
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      private function updateInfo(param1:Object) : void
      {
         FishingProxy.data = param1.fish;
         if(param1.serverTime)
         {
            GameData.time = param1.serverTime;
         }
         var _loc2_:Number = Math.ceil((FishingProxy.data.cdTime - GameData.time) / 1000);
         Unify.log("CD时间：" + _loc2_);
         FishingProxy.data["cd"] = _loc2_;
      }
      
      public function getFish(param1:Object) : void
      {
         sendMessage("scene.playerFourthHandler.fishing",getFishBack,param1,allWayCallBack);
      }
      
      private function getFishBack(param1:Object) : void
      {
         var _loc2_:Object = null;
         param1["showTips"] = false;
         if(param1.addItem)
         {
            _loc2_ = JSON.parse(JSON.stringify(param1.addItem));
            param1["items"] = [_loc2_];
            delete param1.addItem;
         }
         if(param1.useItems)
         {
            param1["removeItems"] = param1.useItems;
         }
         this.updateSaveData(param1);
         if(param1.fish)
         {
            updateInfo(param1);
         }
         facade.sendNotification("GET_FISH",param1);
      }
      
      private function allWayCallBack(param1:Object) : void
      {
         if(param1.code == 500)
         {
            facade.sendNotification("CLOSE_OVER_WIN");
         }
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.taskHandler.commitActivityTask",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         ActivityTaskManager.getIns().updateStatus(param1.qId,2);
         progressRewardBack(param1);
      }
      
      public function progressReward(param1:Object) : void
      {
         sendMessage("scene.playerFourthHandler.getFishProgressReward",progressRewardBack,param1);
      }
      
      private function progressRewardBack(param1:Object) : void
      {
         EveryWeekManager.getIns().initData(param1);
         this.updateSaveData(param1);
      }
   }
}

