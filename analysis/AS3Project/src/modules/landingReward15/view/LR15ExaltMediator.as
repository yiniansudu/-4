package modules.landingReward15.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.landingReward15.model.LR15Manager;
   import modules.landingReward15.model.LR15Proxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LR15ExaltMediator extends EventMediator
   {
      
      private var viewer:LR15ExaltView = new LR15ExaltView();
      
      private var proxy:LR15Proxy;
      
      public function LR15ExaltMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("LR15Proxy") as LR15Proxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var tip:String;
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(btnName == "btnBuy")
         {
            tip = LR15Manager.getIns().helpVo.tips2.replace("num",LR15Manager.getIns().helpVo.open_ticket);
            proxy.againSure(0,tip).backFunction = function():void
            {
               proxy.sendMessageSPW("scene.holidayHandler.openSummerHighLvLogin",proxy.exaltBack,{});
            };
         }
         else if(btnName == "btnRecharge")
         {
            Unify.goTopUp();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_EXALT","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_EXALT":
               container.addChild(viewer);
               viewer.update();
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         container = null;
      }
   }
}

