package modules.propExchange.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.propExchange.model.PropExchProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PropExchMediator extends EventMediator
   {
      
      private var viewer:PropExchView = new PropExchView();
      
      protected var proxy:PropExchProxy;
      
      public function PropExchMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("PropExchProxy") as PropExchProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
            facade.sendNotification("CLOSE_PROP_EXCHANGE");
         }
         else if(param1 == "btnMax")
         {
            viewer.setMax();
         }
         else if(param1 == "btnSure")
         {
            if(viewer.hasCanSure)
            {
               proxy.changeProp(viewer.param);
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["PROP_EXCHANGE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("PROP_EXCHANGE" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
   }
}

