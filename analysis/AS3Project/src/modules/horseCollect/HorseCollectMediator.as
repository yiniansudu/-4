package modules.horseCollect
{
   import com.ywxgame.models.manager.HorseCollectManager;
   import modules.BasicMediator;
   import modules.horseCollect.model.HCollectProxy;
   import modules.horseCollect.view.HCollectMediator;
   import modules.horseCollect.view.HSelectHorseMediator;
   import modules.horseCollect.view.HSelectPropMediator;
   import modules.horseCollect.view.HShopMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HorseCollectMediator extends BasicMediator
   {
      
      private var devLocal_viewer:HorseCollectModule;
      
      private var proxy:HCollectProxy;
      
      private var param:Object;
      
      public function HorseCollectMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as HorseCollectModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_P_COLLECT",devLocal_viewer.container);
         }
         else
         {
            facade.sendNotification("OPEN_P_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         HorseCollectManager.getIns().init();
         proxy = new HCollectProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new HCollectMediator("P_COLLECT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new HShopMediator("P_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new HSelectHorseMediator("P_SEL_PET_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new HSelectPropMediator("P_SEL_PROP_MEDIATOR",viewComponent,moduleName));
         proxy.getInfo({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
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
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","horseCollect");
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("HorseElfProxy");
         facade.removeMediator("P_COLLECT_MEDIATOR");
         facade.removeMediator("P_SHOP_MEDIATOR");
         facade.removeMediator("P_SEL_PET_MEDIATOR");
         facade.removeMediator("P_SEL_PROP_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

