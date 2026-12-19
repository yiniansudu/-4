package modules.soul.view
{
   import flash.display.Sprite;
   import models.vo.players.ItemVo;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class BagMediator extends Mediator
   {
      
      private var _viewer:BagView;
      
      private var container:Sprite;
      
      public function BagMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new BagView();
         _viewer.newAddEventListener("CLICK_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("CLICK_BODY_PROPBODY",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLICK_BAG_PROPBODY",param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BAG","CLICK_NO_BAG_PROPBODY","DELETE_BAG_PROP","UPDATE_SOUL_AND_BAG","UPDATE_TABBAR","UPDATE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "OPEN_BAG":
               container.addChild(_viewer);
               break;
            case "CLICK_NO_BAG_PROPBODY":
               _viewer.addPropBody(param1.getBody() as ItemVo);
               break;
            case "DELETE_BAG_PROP":
               if(_loc2_)
               {
                  if(_loc2_.itemVo)
                  {
                     _viewer.addPropBody(_loc2_.itemVo as ItemVo);
                  }
                  if(_loc2_.entityId)
                  {
                     _viewer.removeBagByEntityId(_loc2_.entityId);
                  }
                  else if(_loc2_.id)
                  {
                     _viewer.removeBagItemById(_loc2_.id);
                  }
               }
               else
               {
                  _viewer.removePropBody();
               }
               break;
            case "UPDATE_SOUL_AND_BAG":
               if(_viewer.parent)
               {
                  _viewer.updateItem();
               }
               break;
            case "UPDATE_VIEW":
               if(_viewer.parent)
               {
                  _viewer.updateCompose();
               }
               break;
            case "UPDATE_TABBAR":
               if(_viewer.parent)
               {
                  _viewer.updateTabbar(_loc2_);
               }
         }
      }
      
      public function removeClickPropBody() : void
      {
         _viewer.removeClickPropBody();
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

