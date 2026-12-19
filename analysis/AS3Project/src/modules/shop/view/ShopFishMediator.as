package modules.shop.view
{
   import flash.events.MouseEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShopFishMediator extends ShopArenaMediator
   {
      
      public function ShopFishMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function initView() : void
      {
         _viewer = new ShopFishView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("BUY",onSendMessage);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FISH"];
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_close")
         {
            facade.sendNotification("CLOSE_SHOPMAIN","no");
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_FISH" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
   }
}

