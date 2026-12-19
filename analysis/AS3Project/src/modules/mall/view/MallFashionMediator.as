package modules.mall.view
{
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MallFashionMediator extends MallBasicMediator
   {
      
      public function MallFashionMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new MallFashionView();
         initBuyItemEvent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_MALL_FASHION","BUY_ITEM_MORE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_MALL_FASHION":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "BUY_ITEM_MORE":
               if(_viewer.parent)
               {
                  sendMessage(param1.getBody() as Array);
               }
         }
      }
      
      override protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("CLICK_FASHION",param1.data);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

