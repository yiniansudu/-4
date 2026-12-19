package modules.oldPlayer.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.oldPlayer.model.OldPlayerProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OPGiftMediator extends EventMediator
   {
      
      protected var viewer:OPGiftView = new OPGiftView();
      
      protected var proxy:OldPlayerProxy;
      
      public function OPGiftMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("OldPlayerProxy") as OldPlayerProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_get")
         {
            proxy.getBuff({});
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_GIFT","CLOSE_VIEW","NF_UPDATE_BUFF_SCENE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_GIFT":
               container.addChild(viewer);
               break;
            case "NF_UPDATE_BUFF_SCENE":
               if(viewer.parent)
               {
                  viewer.update();
               }
         }
      }
   }
}

