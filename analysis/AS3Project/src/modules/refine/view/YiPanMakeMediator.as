package modules.refine.view
{
   import flash.display.Sprite;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import modules.refine.utils.RefineConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class YiPanMakeMediator extends Mediator
   {
      
      private var _viewer:YiPanMakeView;
      
      private var container:Sprite;
      
      private var proxy:RequestProxy = new RequestProxy();
      
      public function YiPanMakeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new YiPanMakeView();
         _viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("DELETE_BAG_PROP",onSendMessage);
         _viewer.newAddEventListener("CLICK_STRENGTHEN",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         trace(param1.data);
         if(param1.type == "CLICK_NO_BAG_PROPBODY")
         {
            facade.sendNotification("CLICK_NO_BAG_PROPBODY",param1.data);
         }
         else if(param1.type == "DELETE_BAG_PROP")
         {
            facade.sendNotification("DELETE_BAG_PROP",param1.data);
         }
         else if(param1.type == "CLICK_STRENGTHEN")
         {
            proxy.sendMessage("scene.equipSecondHandler.transformYipan",backFunction,param1.data);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         param1["items"] = [param1.newPan];
         proxy.updateSaveData(param1);
         facade.sendNotification(RefineConst.REFRESH_BAG);
         _viewer.devLocal_removePropAll();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_YIPAN_MAKE","CLOSE_VIEW_REFINE","CLICK_BAG_PROPBODY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ItemVo = null;
         switch(param1.getName())
         {
            case "OPEN_YIPAN_MAKE":
               container.addChild(_viewer);
               break;
            case "CLOSE_VIEW_REFINE":
               _viewer.removeFromParent();
               _viewer.clearPropBody();
               break;
            case "CLICK_BAG_PROPBODY":
               if(_viewer.parent)
               {
                  _loc2_ = param1.getBody() as ItemVo;
                  _viewer.addPropBody(_loc2_);
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

