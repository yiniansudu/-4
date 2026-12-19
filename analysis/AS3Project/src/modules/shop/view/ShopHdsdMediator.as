package modules.shop.view
{
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShopHdsdMediator extends ShopArenaMediator
   {
      
      public function ShopHdsdMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function initView() : void
      {
         _viewer = new ShopHdsdView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("BUY",onSendMessage);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP_HDSD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SHOP_HDSD" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
   }
}

