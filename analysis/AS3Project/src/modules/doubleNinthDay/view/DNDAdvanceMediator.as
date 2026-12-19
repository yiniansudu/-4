package modules.doubleNinthDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.doubleNinthDay.model.DNDProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DNDAdvanceMediator extends EventMediator
   {
      
      protected var viewer:DNDAdvanceView = new DNDAdvanceView();
      
      protected var proxy:DNDProxy;
      
      public function DNDAdvanceMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("PetElfProxy") as DNDProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:String = null;
         var _loc2_:String = null;
         if(param1 == "btn_zz")
         {
            _loc3_ = viewer.entityId;
            _loc2_ = viewer.evolveEquipmentId;
            if(_loc3_)
            {
               proxy.evolve({
                  "entityId":_loc3_,
                  "evolveEquipmentId":_loc2_
               });
            }
            else
            {
               proxy.alert(0,"背包中没有" + viewer.eName);
            }
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ADVANCE","CLOSE_VIEW","UPDATE_ADVANCE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_ADVANCE":
               container.addChild(viewer);
               break;
            case "UPDATE_ADVANCE":
               viewer.playEffect();
         }
      }
   }
}

