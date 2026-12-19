package modules.double11
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.MediatorBasic;
   import modules.double11.model.Double11Proxy;
   import modules.double11.view.DB11BuyMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Double11Mediator extends MediatorBasic
   {
      
      private var _viewer:Double11Module;
      
      private var proxy:Double11Proxy;
      
      public function Double11Mediator(param1:String = null, param2:Object = null)
      {
         NAME = "double11";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:int = 0;
         _viewer = viewComponent as Double11Module;
         super.onRegister();
         _loc1_ = 0;
         while(_loc1_ < viewer.simpleteButtons.length)
         {
            viewer.simpleteButtons[_loc1_].addEventListener("click",onSendMessage);
            _loc1_++;
         }
         _viewer.backFunction = backFunction;
      }
      
      private function backFunction(param1:Object) : void
      {
         proxy.getReward(param1);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new Double11Proxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new DB11BuyMediator("DB11_BUY_MEDIATOR",viewComponent,moduleName));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            _viewer.update();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ITEM"];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_buy":
               facade.sendNotification("OPEN_DB11_BUY");
               break;
            case "btn_feed":
               viewer.addCover(1);
               proxy.feed({});
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:int = 0;
         facade.sendNotification("UPDATE_LIGHT_BY_NAME",NAME);
         _loc1_ = 0;
         while(_loc1_ < viewer.simpleteButtons.length)
         {
            viewer.simpleteButtons[_loc1_].removeEventListener("click",onSendMessage);
            _loc1_++;
         }
         facade.removeMediator("DB11_BUY_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

