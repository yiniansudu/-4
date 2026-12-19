package modules.refine.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import modules.refine.utils.RefineConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PromoteMediator extends Mediator
   {
      
      private var _viewer:PromoteView;
      
      private var container:Sprite;
      
      private var param:Object;
      
      public function PromoteMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PromoteView();
         _viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("DELETE_BAG_PROP",onSendMessage);
         _viewer.newAddEventListener("CLICK_PROMOTE",onSendMessage);
         _viewer.getBtn("btn_handbook").addEventListener("click",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         facade.sendNotification("OPEN_HANDBOOK_EQUIP");
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         trace(param1.data);
         if(param1.type == "CLICK_NO_BAG_PROPBODY")
         {
            facade.sendNotification("CLICK_NO_BAG_PROPBODY",param1.data);
         }
         else if(param1.type == "DELETE_BAG_PROP")
         {
            facade.sendNotification("DELETE_BAG_PROP",param1.data);
         }
         else if(param1.type == "CLICK_PROMOTE")
         {
            _loc2_ = new RequestVO("scene.equipHandler.equipRecast",param1.data,backFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         _viewer.clearPropBody();
         facade.sendNotification("CMD_ADD_REMOVE_ITEM",param1);
         facade.sendNotification(RefineConst.REFRESH_BAG);
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s13",
            "effect":_viewer.getMovieClip("effect_mc")
         });
         var _loc2_:String = ResourceManager.getIns().getAssetURLByName("sound");
         MusicManager.getIns().playSoundEffect(_loc2_,"strengthenCompound");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PROMOTE","CLOSE_VIEW_REFINE","CLICK_BAG_PROPBODY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PROMOTE":
               container.addChild(_viewer);
               break;
            case "CLOSE_VIEW_REFINE":
               _viewer.removeFromParent();
               _viewer.clearPropBody();
               _viewer.removeComPropBody();
               break;
            case "CLICK_BAG_PROPBODY":
               if(_viewer.parent)
               {
                  _viewer.addPropBody(param1.getBody() as ItemVo);
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_handbook").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

