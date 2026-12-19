package modules.shop.view
{
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShopShareMediator extends ShopArenaMediator
   {
      
      public function ShopShareMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function initView() : void
      {
         _viewer = new ShopShareView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("BUY",onSendMessage);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP_SHARE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SHOP_SHARE" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setType(int(param1.getBody()));
         }
      }
   }
}

