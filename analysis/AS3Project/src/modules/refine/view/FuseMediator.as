package modules.refine.view
{
   import flash.display.Sprite;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.refine.utils.RefineConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class FuseMediator extends Mediator
   {
      
      private var _viewer:FuseView;
      
      private var container:Sprite;
      
      public function FuseMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new FuseView();
         _viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("DELETE_BAG_PROP",onSendMessage);
         _viewer.newAddEventListener("CLICK_COMPOUND",onSendMessage);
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
            facade.sendNotification("DELETE_BAG_PROP");
         }
         else if(param1.type == "CLICK_COMPOUND")
         {
            _loc2_ = new RequestVO("scene.equipSecondHandler.fuseEquip",param1.data,backFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FUSE","CLOSE_VIEW_REFINE","CLICK_BAG_PROPBODY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_FUSE":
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
                  trace("现在是融合");
                  _viewer.addPropBody(param1.getBody() as ItemVo);
               }
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         var _loc2_:String = ResourceManager.getIns().getAssetURLByName("sound");
         var _loc3_:UpdateVo = new UpdateVo();
         _loc3_.itemVo = new ItemVo();
         _loc3_.itemVo.buildFromObject(param1.newEquip);
         _loc3_.itemVo.isNew = true;
         _loc3_.type = 0;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
         facade.sendNotification(RefineConst.REFRESH_BAG);
         MusicManager.getIns().playSoundEffect(_loc2_,"strengthenCompound");
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s12",
            "effect":_viewer.getMovieClip("effect_mc")
         });
         _viewer.clearPropBody(true);
         _loc3_ = new UpdateVo();
         _loc3_.setItemId(param1.itemId,param1.num,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

