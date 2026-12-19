package modules.petCollect.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.petCollect.model.PetCollectProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PSelectPetMediator extends EventMediator
   {
      
      protected var viewer:PSelectPetView = new PSelectPetView();
      
      protected var proxy:PetCollectProxy;
      
      public function PSelectPetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("PetElfProxy") as PetCollectProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("ADD_PET",param1.data);
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_P_SEL_PET","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_P_SEL_PET":
               container.addChild(viewer);
               viewer.update();
         }
      }
   }
}

