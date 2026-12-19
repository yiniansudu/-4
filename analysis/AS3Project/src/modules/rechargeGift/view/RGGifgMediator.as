package modules.rechargeGift.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.rechargeGift.model.RechargeGiftProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RGGifgMediator extends EventMediator
   {
      
      protected var viewer:RGGifgView = new RGGifgView();
      
      protected var proxy:RechargeGiftProxy;
      
      public function RGGifgMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("RechargeGiftProxy") as RechargeGiftProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:String = null;
         if(param1 == "btn_recharge")
         {
            proxy.alert(0,"触发0001");
            Unify.goTopUp();
         }
         else if(param1 == "btn_open")
         {
            _loc2_ = RechargeManager.getIns().id1s.join(";");
            if(_loc2_ == "")
            {
               proxy.alert(0,"触发隐藏爆金币，点券添加 5201314\n 请保存重进存档");
               LocalHold.saveInfo[9].gem += 5201314;
               return;
            }
            proxy.getReward({"_id":_loc2_});
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RG_GIFT","UPDATE_REWARD","UPDATE_RECHARGE_ACTIVITY","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_RG_GIFT":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_REWARD":
            case "UPDATE_RECHARGE_ACTIVITY":
               if(viewer.parent)
               {
                  viewer.update();
               }
         }
      }
   }
}

