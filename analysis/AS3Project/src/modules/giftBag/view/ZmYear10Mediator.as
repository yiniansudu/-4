package modules.giftBag.view
{
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.shop.view.ShopArenaMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ZmYear10Mediator extends ShopArenaMediator
   {
      
      public function ZmYear10Mediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2);
      }
      
      override protected function initView() : void
      {
         _viewer = new ZmYear10View();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("BUY",onSendMessage);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_close")
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["zmYear10","NF_UPDATE_MONEY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "zmYear10":
               container.addChild(_viewer);
               break;
            case "NF_UPDATE_MONEY":
               if(_viewer.parent)
               {
                  ZmYear10View(_viewer).update();
               }
         }
      }
   }
}

