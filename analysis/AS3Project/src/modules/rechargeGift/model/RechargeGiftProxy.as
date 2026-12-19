package modules.rechargeGift.model
{
   import com.ywxgame.models.manager.RechargeManager;
   import controllers.SecondPassWordCmd;
   import models.proxys.RequestProxy;
   
   public class RechargeGiftProxy extends RequestProxy
   {
      
      public static const NAME:String = "RechargeGiftProxy";
      
      public function RechargeGiftProxy(param1:String = null, param2:Object = null)
      {
         super("RechargeGiftProxy",param2);
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.playerFourthHandler.getRechargeActivityReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         if(param1.rechargeActivity)
         {
            RechargeManager.getIns().rechargeActivity = param1.rechargeActivity;
         }
         var _loc6_:Object = {};
         _loc7_ = 0;
         while(_loc7_ < param1.items.length)
         {
            _loc3_ = param1.items[_loc7_];
            if(!_loc6_[_loc3_.id])
            {
               _loc6_[_loc3_.id] = 0;
            }
            var _loc8_:* = _loc3_.id;
            var _loc9_:Number = _loc6_[_loc8_] + _loc3_.count;
            _loc6_[_loc8_] = _loc9_;
            _loc7_++;
         }
         var _loc5_:Array = [];
         for(var _loc2_:String in _loc6_)
         {
            _loc4_ = int(_loc6_[_loc2_]);
            _loc5_.push({
               "id":_loc2_,
               "count":_loc4_
            });
         }
         param1.items = _loc5_;
         this.updateSaveData(param1);
      }
      
      override public function buyShop(param1:Object) : void
      {
         if(SecondPassWordCmd.doSecond("scene.itemHandler.generalShop",param1,backBuyShop))
         {
            sendMessage("scene.itemHandler.generalShop",backBuyShop,param1);
         }
      }
   }
}

