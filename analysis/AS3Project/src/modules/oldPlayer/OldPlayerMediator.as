package modules.oldPlayer
{
   import modules.BasicMediator;
   import modules.oldPlayer.model.OldPlayerProxy;
   import modules.oldPlayer.view.OPBigGiftMediator;
   import modules.oldPlayer.view.OPGiftMediator;
   import modules.oldPlayer.view.OPRewardMediator;
   import modules.oldPlayer.view.OPShopMediator;
   import modules.oldPlayer.view.OPWelcomeMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OldPlayerMediator extends BasicMediator
   {
      
      private var devLocal_viewer:OldPlayerModule;
      
      private var proxy:OldPlayerProxy;
      
      private var param:Object;
      
      public function OldPlayerMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as OldPlayerModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_GIFT");
               break;
            case 1:
               facade.sendNotification("OPEN_SHOP");
               break;
            case 2:
               facade.sendNotification("OPEN_REWARD");
               break;
            case 3:
               facade.sendNotification("OPEN_BIGGIFT");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new OldPlayerProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new OPShopMediator("SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new OPRewardMediator("REWARD_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new OPGiftMediator("GIFT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new OPBigGiftMediator("BIGGIFT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new OPWelcomeMediator("WELCOME_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         if(param1.paramData == 1)
         {
            devLocal_viewer.visible = false;
            facade.sendNotification("OPEN_WELCOME");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_MONEY");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_MONEY" === _loc2_)
         {
            devLocal_viewer.updateMoney();
         }
      }
      
      override public function removeMySelf() : void
      {
         super.removeMySelf();
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","oldPlayer");
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("OldPlayerProxy");
         facade.removeMediator("SHOP_MEDIATOR");
         facade.removeMediator("REWARD_MEDIATOR");
         facade.removeMediator("GIFT_MEDIATOR");
         facade.removeMediator("BIGGIFT_MEDIATOR");
         facade.removeMediator("WELCOME_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

