package modules.propExchange
{
   import modules.BasicMediator;
   import modules.propExchange.model.PropExchProxy;
   import modules.propExchange.view.PropExchMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PropExchangeMediator extends BasicMediator
   {
      
      private var devLocal_viewer:PropExchangeModule;
      
      public function PropExchangeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as PropExchangeModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new PropExchProxy());
         facade.registerMediator(new PropExchMediator("PROP_EXCH",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CLOSE_PROP_EXCHANGE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("CLOSE_PROP_EXCHANGE" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PropExchProxy");
         facade.removeMediator("PROP_EXCH");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

