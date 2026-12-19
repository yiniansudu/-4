package modules.horseCollect.model
{
   import com.ywxgame.models.manager.HorseCollectManager;
   import controllers.SecondPassWordCmd;
   import models.GameData;
   import models.managers.EveryWeekManager;
   import models.proxys.RequestProxy;
   
   public class HCollectProxy extends RequestProxy
   {
      
      public static const NAME:String = "HorseElfProxy";
      
      public function HCollectProxy(param1:String = null, param2:Object = null)
      {
         super("HorseElfProxy",param2);
      }
      
      public function getInfo(param1:Object) : void
      {
         sendMessage("scene.playerFourthHandler.getHorseCollectData",getInfoBack,param1);
      }
      
      private function getInfoBack(param1:Object) : void
      {
         HorseCollectManager.getIns().initData(param1);
         if(param1.serverTime)
         {
            GameData.time = param1.serverTime;
         }
         facade.sendNotification("UPDATE_COLLECT");
      }
      
      public function collect(param1:Object) : void
      {
         var _loc2_:Object = {
            "data":param1,
            "pos":param1.index,
            "entityId":param1.horse.entityId,
            "index":param1.prop.index
         };
         sendMessage("scene.playerFourthHandler.horseCollectBegin",collectBack,_loc2_);
      }
      
      private function collectBack(param1:Object) : void
      {
         HorseCollectManager.getIns().init();
         EveryWeekManager.getIns().initData(param1);
         this.updateSaveData(param1);
         this.getInfoBack(param1);
         facade.sendNotification("UPDATE_COLLECT");
      }
      
      public function removeCd(param1:Object) : void
      {
         if(SecondPassWordCmd.doSecond("scene.playerFourthHandler.horseCollectRemoveCD",param1,getRewardBack))
         {
            sendMessage("scene.playerFourthHandler.horseCollectRemoveCD",getRewardBack,param1);
         }
      }
      
      private function removeCdBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         this.getInfoBack(param1);
         facade.sendNotification("UPDATE_COLLECT");
         facade.sendNotification("UPDATE_MONEY");
         getReward({"pos":param1.pos});
      }
      
      public function getReward(param1:Object) : void
      {
         if(param1.type == 0)
         {
            sendMessage("scene.playerFourthHandler.horseCollectEnd",getRewardBack,param1);
            return;
         }
         if(SecondPassWordCmd.doSecond("scene.playerFourthHandler.horseCollectEnd",param1,getRewardBack))
         {
            sendMessage("scene.playerFourthHandler.horseCollectEnd",getRewardBack,param1);
         }
      }
      
      private function getRewardBack(param1:Object) : void
      {
         this.updateSaveData(param1);
         this.getInfoBack(param1);
         facade.sendNotification("UPDATE_MONEY");
      }
   }
}

