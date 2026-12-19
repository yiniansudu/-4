package modules.neZhaNew.view
{
   import modules.mall.view.MallBasicMediator;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NZShopMediator extends MallBasicMediator
   {
      
      protected var proxy:NeZhaNewProxy;
      
      public function NZShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         _viewer = new NZShopView();
         _viewer.setModuleName(param3);
         super(param1,param2);
         _viewer.renderComplete = renderComplete;
      }
      
      protected function renderComplete() : void
      {
         initBuyItemEvent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NZ_SHOP_OPEN","CLOSE_VIEW","UPDATE_POINT_TICKET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "NZ_SHOP_OPEN":
               container.addChild(_viewer);
               break;
            case "UPDATE_POINT_TICKET":
               NZShopView(_viewer).updateCurrPage();
         }
      }
   }
}

