package modules.oldPlayer.view
{
   import org.puremvc.as3.interfaces.INotification;
   
   public class OPBigGiftMediator extends OPShopMediator
   {
      
      public function OPBigGiftMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(OPBigGiftView(viewer).maxNum <= 0)
         {
            viewer.alert(0,"购买次数不足");
            return;
         }
         this.buy(OPBigGiftView(viewer).param);
      }
      
      override protected function initShopView() : void
      {
         viewer = new OPBigGiftView();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BIGGIFT","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_BIGGIFT" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
   }
}

