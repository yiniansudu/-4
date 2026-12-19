package modules.refine.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.players.ItemVo;
   import modules.refine.utils.RefineConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class YiPanMediator extends Mediator
   {
      
      private var _viewer:YiPanView;
      
      private var container:Sprite;
      
      private var proxy:RequestProxy;
      
      public function YiPanMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new YiPanView();
         _viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("DELETE_BAG_PROP",onSendMessage);
         _viewer.newAddEventListener("scene.equipSecondHandler.injectPan",onSendMessage);
         proxy = new RequestProxy();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         trace(e.data);
         if(e.type == "CLICK_NO_BAG_PROPBODY")
         {
            facade.sendNotification("CLICK_NO_BAG_PROPBODY",e.data);
         }
         else if(e.type == "DELETE_BAG_PROP")
         {
            facade.sendNotification("DELETE_BAG_PROP",e.data);
         }
         else if(e.type == "scene.equipSecondHandler.injectPan")
         {
            proxy.againSure(340).backFunction = function():void
            {
               proxy.sendMessageSPW("scene.equipSecondHandler.injectPan",backFunction,e.data);
            };
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:int = 0;
         _viewer.updateYiPan(param1.newPan);
         if(param1.removePan && param1.removePan.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.removePan.length)
            {
               param1.removeItems.push({"entityId":param1.removePan[_loc2_]});
               _loc2_++;
            }
         }
         proxy.updateSaveData(param1);
         facade.sendNotification(RefineConst.REFRESH_BAG);
      }
      
      private function updateSpirit(param1:Number) : void
      {
         UserModelManager.getIns().totalSpirit = param1;
         facade.sendNotification("REFRESH_SPIRIT");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_YIPAN","CLOSE_VIEW_REFINE","CLICK_BAG_PROPBODY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_YIPAN":
               container.addChild(_viewer);
               break;
            case "CLOSE_VIEW_REFINE":
               _viewer.removeFromParent();
               _viewer.clearPropBody();
               break;
            case "CLICK_BAG_PROPBODY":
               if(_viewer.parent)
               {
                  trace("现在是易盘");
                  _viewer.addPropBody(param1.getBody() as ItemVo);
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
         proxy = null;
      }
   }
}

