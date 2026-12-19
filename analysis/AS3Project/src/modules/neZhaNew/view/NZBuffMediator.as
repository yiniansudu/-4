package modules.neZhaNew.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NZBuffMediator extends EventMediator
   {
      
      protected var viewer:NZBuffView = new NZBuffView();
      
      protected var proxy:NeZhaNewProxy;
      
      public function NZBuffMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("NeZhaNewProxy") as NeZhaNewProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_getReward")
         {
            proxy.getBuff({});
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NZ_BUFF_OPEN","CLOSE_VIEW","NF_UPDATE_BUFF_SCENE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "NZ_BUFF_OPEN":
               container.addChild(viewer);
               break;
            case "NF_UPDATE_BUFF_SCENE":
               viewer.update();
         }
      }
   }
}

