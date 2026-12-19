package modules.petCollect
{
   import com.ywxgame.models.manager.PetCollectManager;
   import modules.BasicMediator;
   import modules.petCollect.model.PetCollectProxy;
   import modules.petCollect.view.PCollectMediator;
   import modules.petCollect.view.PSelectPetMediator;
   import modules.petCollect.view.PSelectPropMediator;
   import modules.petCollect.view.PShopMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetCollectMediator extends BasicMediator
   {
      
      private var devLocal_viewer:PetCollectModule;
      
      private var proxy:PetCollectProxy;
      
      private var param:Object;
      
      public function PetCollectMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as PetCollectModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_P_COLLECT");
         }
         else
         {
            facade.sendNotification("OPEN_P_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         PetCollectManager.getIns().init();
         proxy = new PetCollectProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new PCollectMediator("P_COLLECT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PShopMediator("P_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PSelectPetMediator("P_SEL_PET_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new PSelectPropMediator("P_SEL_PROP_MEDIATOR",viewComponent,moduleName));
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
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","petCollect");
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PetElfProxy");
         facade.removeMediator("P_COLLECT_MEDIATOR");
         facade.removeMediator("P_SHOP_MEDIATOR");
         facade.removeMediator("P_SEL_PET_MEDIATOR");
         facade.removeMediator("P_SEL_PROP_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

