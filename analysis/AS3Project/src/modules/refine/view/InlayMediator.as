package modules.refine.view
{
   import flash.display.Sprite;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.refine.utils.RefineConst;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class InlayMediator extends Mediator
   {
      
      private var _viewer:InlayView;
      
      private var container:Sprite;
      
      public function InlayMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new InlayView();
         _viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("DELETE_BAG_PROP",onSendMessage);
         _viewer.newAddEventListener("INLAY_UP",onSendMessage);
         _viewer.newAddEventListener("INLAY_DOWN",onSendMessage);
         _viewer.newAddEventListener("scene.equipSecondHandler.equipYiPan",onSendMessage);
         _viewer.newAddEventListener("scene.equipSecondHandler.unequipYiPan",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         trace(param1.data);
         _viewer.addCover(0.5);
         if(param1.type == "CLICK_NO_BAG_PROPBODY")
         {
            facade.sendNotification("CLICK_NO_BAG_PROPBODY",param1.data);
         }
         else if(param1.type == "DELETE_BAG_PROP")
         {
            facade.sendNotification("DELETE_BAG_PROP",param1.data);
         }
         else if(param1.type == "INLAY_UP")
         {
            _loc2_ = new RequestVO("scene.equipHandler.inlayEquip",param1.data,backUpFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else if(param1.type == "INLAY_DOWN")
         {
            _loc2_ = new RequestVO("scene.equipHandler.peelInlayEquip",param1.data,backDownFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else if(param1.type == "scene.equipSecondHandler.equipYiPan")
         {
            _loc2_ = new RequestVO(param1.type,param1.data,backUpFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else if(param1.type == "scene.equipSecondHandler.unequipYiPan")
         {
            _loc2_ = new RequestVO(param1.type,param1.data,backDownFunction);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function backUpFunction(param1:Object) : void
      {
         trace(param1);
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.buildFromObject(param1.equip);
         if(param1.hasOwnProperty("part"))
         {
            _loc3_.data = {
               "part":param1.part,
               "pNum":param1.pNum
            };
         }
         _viewer.update(_loc3_);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.itemVo = new ItemVo();
         _loc2_.itemVo.buildFromObject(param1.equip);
         _loc2_.type = 6;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _loc2_ = new UpdateVo();
         _loc2_.num = 1;
         if(param1.panEntityId)
         {
            _loc2_.entityId = param1.panEntityId;
            _loc2_.type = 1;
         }
         else
         {
            _loc2_.itemId = param1.itemId;
            _loc2_.type = 2;
         }
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         this.checkOldPan(param1);
         if(param1.oldPan)
         {
            facade.sendNotification("OPEN_EFFECT",{
               "label":"s15",
               "effect":_viewer.getMovieClip("effect_mc")
            });
         }
         facade.sendNotification(RefineConst.REFRESH_BAG);
      }
      
      private function backDownFunction(param1:Object) : void
      {
         trace(param1);
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.buildFromObject(param1.equip);
         if(param1.hasOwnProperty("part"))
         {
            _loc3_.data = {
               "part":param1.part,
               "pNum":param1.pNum
            };
         }
         _viewer.update(_loc3_);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.itemVo = new ItemVo();
         _loc2_.itemVo.buildFromObject(param1.equip);
         _loc2_.type = 6;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         if(param1.itemId)
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemId = param1.itemId;
            _loc2_.num = 1;
            _loc2_.type = 0;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         this.checkOldPan(param1);
         facade.sendNotification(RefineConst.REFRESH_BAG);
      }
      
      protected function checkOldPan(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         if(param1.oldPan)
         {
            _loc2_ = new UpdateVo();
            _loc2_.itemVo = new ItemVo();
            _loc2_.itemVo.buildFromObject(param1.oldPan);
            _loc2_.type = 0;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_INLAY","CLOSE_VIEW_REFINE","CLICK_BAG_PROPBODY","onOpenYiPan"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_INLAY":
               container.addChild(_viewer);
               break;
            case "CLOSE_VIEW_REFINE":
               _viewer.removeFromParent();
               _viewer.clearPropBody();
               break;
            case "CLICK_BAG_PROPBODY":
               if(_viewer.parent)
               {
                  trace("现在是镶嵌");
                  _viewer.addPropBody(param1.getBody() as ItemVo);
               }
               break;
            case "onOpenYiPan":
               _viewer.alert(351,"恭喜开启易盘功能");
               _viewer.setYiPanShow();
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

