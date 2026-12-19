package modules.mall.view
{
   import org.puremvc.as3.interfaces.INotification;
   
   public class MallRecommendMediator extends MallBasicMediator
   {
      
      public function MallRecommendMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new MallRecommendView();
         initBuyItemEvent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_MALL_RECOMMEND","OPEN_MALL_SEEK"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_MALL_RECOMMEND":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "OPEN_MALL_SEEK":
               container.addChild(_viewer);
               _viewer.updateSeek(String(param1.getBody()));
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

