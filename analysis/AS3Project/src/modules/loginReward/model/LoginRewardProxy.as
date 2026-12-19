package modules.loginReward.model
{
   import models.managers.LoginRewardOtherManager;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.utils.Unify;
   
   public class LoginRewardProxy extends RequestProxy
   {
      
      public static const NAME:String = "LoginRewardProxy";
      
      public function LoginRewardProxy(param1:String = null, param2:Object = null)
      {
         super("LoginRewardProxy",param2);
      }
      
      public function getRewardOther(param1:Object) : void
      {
         sendMessage("scene.playerThirdHandler.getLandingRewardOther",getRewardOtherBack,param1);
      }
      
      private function getRewardOtherBack(param1:Object) : void
      {
         LoginRewardOtherManager.getIns().initData(param1.landingReward);
         getSameBack(param1);
      }
      
      public function getRewardOtherTicket(param1:Object) : void
      {
         sendMessage("scene.playerThirdHandler.getLandingRewardOther_ticket",getRewardOtherTicketBack,param1);
      }
      
      private function getRewardOtherTicketBack(param1:Object) : void
      {
         getRewardOtherBack(param1);
      }
      
      private function getSameBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("landingInfo"))
         {
            LoginRewardOtherManager.getIns().initData(param1.landingInfo);
         }
         facade.sendNotification("CMD_GET_REWARD",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
      
      public function buyMallItem(param1:Object) : void
      {
         buySpecialItem(param1,backBuyMall);
      }
      
      private function backBuyMall(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:UpdateVo = null;
         alert(0,"购买成功");
         Unify.updateLimit(param1);
         facade.sendNotification("UPDATE_POINT_TICKET");
         if(param1.itemList)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.itemList.length)
            {
               _loc2_ = new UpdateVo();
               _loc2_.itemVo = new ItemVo();
               _loc2_.itemVo.buildFromObject(param1.itemList[_loc3_]);
               _loc2_.type = 0;
               facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
               _loc3_++;
            }
         }
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

