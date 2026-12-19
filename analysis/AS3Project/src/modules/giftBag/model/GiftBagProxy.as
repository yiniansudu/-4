package modules.giftBag.model
{
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   
   public class GiftBagProxy extends RequestProxy
   {
      
      public static const NAME:String = "GiftBagProxy";
      
      public static var schoolOpenVo:ActivityVo;
      
      public static var isShare:Boolean;
      
      public function GiftBagProxy(param1:String = null, param2:Object = null)
      {
         super("GiftBagProxy",param2);
         schoolOpenVo = ItemVoManager.getIns().getActivityById(CommonConfig.schoolOpenId);
      }
      
      public static function get hasGet() : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:ActivityVo = null;
         var _loc1_:Array = schoolOpenVo.childIds;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = ItemVoManager.getIns().getActivityById(_loc1_[_loc3_]);
            if(DateModelManager.getIns().isTimeWithinByActivityId(_loc2_.id))
            {
               if(RecordNewManager.getIns().activeList[_loc2_.id] != 1)
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      public function getRewardFree(param1:Object) : void
      {
         sendMessage("scene.playerHandler.rewardGiftByFree",getRewardBack,param1);
      }
      
      public function getRewardTicket(param1:Object) : void
      {
         sendMessage("scene.playerHandler.rewardGiftByTicket",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:UpdateVo = null;
         this.alert(0,"领取成功");
         var _loc2_:Object = JSON.parse(param1.error);
         RecordNewManager.getIns().activeList[_loc2_.activeId] = 1;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.items.length)
         {
            _loc3_ = _loc2_.items[_loc5_];
            _loc4_ = new UpdateVo();
            _loc4_.itemVo = new ItemVo(_loc3_.id,_loc3_.count);
            _loc4_.type = 0;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc4_);
            _loc5_++;
         }
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

