package modules.refine.view
{
   import flash.display.Sprite;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MakeVo;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.refine.utils.RefineConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MakeMediator extends Mediator
   {
      
      private var _viewer:MakeView;
      
      private var container:Sprite;
      
      public function MakeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new MakeView();
         _viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("DELETE_BAG_PROP",onSendMessage);
         _viewer.newAddEventListener("CLICK_MAKE",onSendMessage);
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
         else if(param1.type == "CLICK_MAKE")
         {
            _loc2_ = new RequestVO("scene.equipHandler.makingItem",param1.data,backFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc4_:int = 0;
         trace(param1);
         updateSpirit(param1.totalSpirit);
         var _loc2_:MakeVo = ItemVoManager.getIns().getMakeVoById(param1.makeId);
         var _loc5_:UpdateVo = new UpdateVo();
         _loc5_.itemVo = new ItemVo();
         _loc5_.itemVo.buildFromObject(param1.item);
         _loc5_.itemVo.isNew = true;
         _loc5_.type = 0;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
         var _loc3_:String = ResourceManager.getIns().getAssetURLByName("sound");
         MusicManager.getIns().playSoundEffect(_loc3_,"strengthenCompound");
         facade.sendNotification("OPEN_EFFECT",{
            "label":"s" + (int(_loc2_.itemIds.length + 3)),
            "effect":_viewer.getMovieClip("effect_mc")
         });
         _loc4_ = 1;
         while(_loc4_ < _loc2_.itemIds.length)
         {
            _loc5_ = new UpdateVo();
            _loc5_.itemId = _loc2_.itemIds[_loc4_];
            _loc5_.num = _loc2_.nums[_loc4_];
            _loc5_.type = 2;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
            _loc4_++;
         }
         if(_viewer.checkPropNum)
         {
            _viewer.updatePropNum();
         }
         _loc5_ = new UpdateVo();
         _loc5_.setItemId(_loc2_.itemIds[0],1,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
         if(_viewer.checkPropNum == false)
         {
            _viewer.clearPropBody(true);
         }
         facade.sendNotification(RefineConst.REFRESH_BAG);
         facade.sendNotification("CMD_ADD_PROP");
      }
      
      private function updateSpirit(param1:Number) : void
      {
         UserModelManager.getIns().totalSpirit = param1;
         facade.sendNotification("REFRESH_SPIRIT");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MAKE","CLOSE_VIEW_REFINE","CLICK_BAG_PROPBODY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MAKE":
               container.addChild(_viewer);
               break;
            case "CLOSE_VIEW_REFINE":
               _viewer.removeFromParent();
               _viewer.clearPropBody();
               break;
            case "CLICK_BAG_PROPBODY":
               if(_viewer.parent)
               {
                  trace("现在是打造");
                  _viewer.addPropBody(param1.getBody() as ItemVo);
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

