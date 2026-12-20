package modules.vip2
{
   import controllers.OfflineRechargeRewards;
   import modules.MediatorBasic;
   import modules.vip2.model.Vip2Proxy;
   import modules.vip2.view.Vip2ContentMediator;
   import modules.vip2.view.Vip2LookRewardMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Vip2Mediator extends MediatorBasic
   {
      
      private var devLocal_viewer:Vip2Module;
      
      private var proxy:Vip2Proxy;
      
      private var param:Object;
      
      public function Vip2Mediator(param1:String = null, param2:Object = null)
      {
         NAME = "vip2";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         devLocal_viewer = viewComponent as Vip2Module;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
         this.addSimpleteButtonEvent();
         super.onRegister();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_VIP2_CONTENT",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new Vip2Proxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new Vip2ContentMediator("VIP2_CONTENT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new Vip2LookRewardMediator("VIP2_LOOK_REWARD_MEDIATOR",viewComponent,moduleName));
         devLocal_viewer.sendItemTabbar();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_cz":
               OfflineRechargeRewards.grantTickets();
               break;
            case "btn_yl":
               facade.sendNotification("OPEN_LOOK_REWARD");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_VIP");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_VIP" === _loc2_)
         {
            devLocal_viewer.updateRed();
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","btn_vip");
         facade.removeProxy("Vip2Proxy");
         facade.removeMediator("VIP2_CONTENT_MEDIATOR");
         facade.removeMediator("VIP2_LOOK_REWARD_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

