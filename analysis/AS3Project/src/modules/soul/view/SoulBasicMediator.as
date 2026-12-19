package modules.soul.view
{
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import modules.EventMediator;
   import modules.soul.model.SoulProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulBasicMediator extends EventMediator
   {
      
      protected var viewer:SoulBasicView;
      
      protected var proxy:SoulProxy;
      
      protected var listNames:Array = [];
      
      public function SoulBasicMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("soul") as SoulProxy;
         viewer.newAddEventListener("event-click",sendMessage);
         viewer.newAddEventListener("DELETE_BAG_PROP",sendMessage);
         viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",sendMessage);
         this.setListNames();
      }
      
      protected function sendMessage(param1:MoonEvent = null) : void
      {
         if(param1.type == "event-click")
         {
            this.onClick(param1);
         }
         else if(param1.type == "DELETE_BAG_PROP")
         {
            facade.sendNotification(param1.type,param1.data);
         }
         else if(param1.type == "CLICK_NO_BAG_PROPBODY")
         {
            facade.sendNotification(param1.type,param1.data);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
      }
      
      protected function setListNames() : void
      {
         listNames = ["CLOSE_VIEW","CLICK_BAG_PROPBODY","UPDATE_SOUL_AND_BAG"];
      }
      
      override public function listNotificationInterests() : Array
      {
         return listNames;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ItemVo = null;
         switch(param1.getName())
         {
            case "CLICK_BAG_PROPBODY":
               if(viewer.parent)
               {
                  _loc2_ = param1.getBody() as ItemVo;
                  viewer.addPropBody(_loc2_);
               }
               break;
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "UPDATE_SOUL_AND_BAG":
               if(viewer.parent)
               {
                  viewer.updateItem(param1.getBody());
               }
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

