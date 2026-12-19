package modules.wardRobe.view
{
   import flash.display.Sprite;
   import models.managers.ClickRoleHead;
   import modules.EventMediator;
   import modules.wardRobe.model.WardRobeProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WRBagMediator extends EventMediator
   {
      
      private var viewer:WRBagView = new WRBagView();
      
      private var proxy:WardRobeProxy;
      
      public function WRBagMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("WardRobeProxy") as WardRobeProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc2_:Object = null;
         if(param1.dataType == "TRY_ON")
         {
            facade.sendNotification("TRY_ON",param1.data);
         }
         else
         {
            _loc3_ = param1.data;
            _loc4_ = _loc3_.vo;
            _loc2_ = {
               "id":_loc4_.id,
               "entityId":_loc4_.id,
               "pNum":ClickRoleHead.pNum,
               "type":"wardrobe",
               "part":_loc4_.wardRobePart
            };
            if(_loc3_.type == 0)
            {
               proxy.active(_loc2_);
            }
            else if(_loc3_.type == 1)
            {
               proxy.putOn(_loc2_);
            }
            else if(_loc3_.type == 2)
            {
               proxy.takeOff(_loc2_);
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WR_BAG","UPDATE_BAG","REFRESH_DATA","UPDATE_ACTIVE_BAG","CHANGE_ROLE_HEAD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WR_BAG":
               container.addChild(viewer);
               break;
            case "UPDATE_BAG":
               viewer.updateBag(param1.getBody());
               break;
            case "REFRESH_DATA":
            case "UPDATE_ACTIVE_BAG":
               viewer.refreshBag();
               break;
            case "CHANGE_ROLE_HEAD":
               viewer.updateBag(viewer.devGetBagIndex());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

