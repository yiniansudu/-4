package modules.refine.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.players.ItemVo;
   import modules.refine.utils.RefineConst;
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
         _viewer.getBtn("btn_handbook").addEventListener("click",onSendMessage2);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         trace(param1.data);
         facade.sendNotification("CLICK_BAG_PROPBODY",param1.data);
      }
      
      private function onSendMessage2(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_handbook" === _loc3_)
         {
            facade.sendNotification("OPEN_HANDBOOK");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BAG","CLICK_NO_BAG_PROPBODY","DELETE_BAG_PROP",RefineConst.REFRESH_BAG,"REFRESH_SPIRIT","OPEN_STRENGTHEN","OPEN_COMPOUND","OPEN_MAKE","OPEN_DISMANTLE","OPEN_INLAY","OPEN_FUSE","OPEN_PROMOTE","OPEN_PROMOTE_2","OPEN_YIPAN","OPEN_YIPAN_MAKE",RefineConst.BOOK_TO_COMPOUND,"UPDATE_ITEM_BAG"];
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
            case RefineConst.BOOK_TO_COMPOUND:
               if(_loc2_.entityId)
               {
                  _viewer.removeBagByEntityId(_loc2_.entityId);
               }
               else if(_loc2_.id)
               {
                  _viewer.removeBagItemById(_loc2_.id);
               }
               break;
            case RefineConst.REFRESH_BAG:
               _viewer.changeProp();
               break;
            case "REFRESH_SPIRIT":
               _viewer.updateSpirit();
               break;
            case "OPEN_STRENGTHEN":
               _viewer.update(1);
               break;
            case "OPEN_COMPOUND":
               _viewer.update(2);
               break;
            case "OPEN_MAKE":
               _viewer.update(3);
               break;
            case "OPEN_DISMANTLE":
               _viewer.update(4);
               break;
            case "OPEN_INLAY":
               _viewer.update(5);
               break;
            case "OPEN_FUSE":
               _viewer.update(6);
               break;
            case "OPEN_PROMOTE":
               _viewer.update(7);
               break;
            case "OPEN_PROMOTE_2":
               _viewer.update(8);
               break;
            case "OPEN_YIPAN":
               _viewer.update(9);
               break;
            case "OPEN_YIPAN_MAKE":
               _viewer.update(10);
               break;
            case "UPDATE_ITEM_BAG":
               if(_viewer.parent)
               {
                  _viewer.changeProp();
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

