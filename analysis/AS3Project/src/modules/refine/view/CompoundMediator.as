package modules.refine.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.MusicManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.refine.utils.RefineConst;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CompoundMediator extends Mediator
   {
      
      private var _viewer:CompoundView;
      
      private var container:Sprite;
      
      public function CompoundMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new CompoundView();
         _viewer.newAddEventListener("CLICK_NO_BAG_PROPBODY",onSendMessage);
         _viewer.newAddEventListener("DELETE_BAG_PROP",onSendMessage);
         _viewer.newAddEventListener("CLICK_COMPOUND",onSendMessage);
         _viewer.btnBatch.addEventListener("click",onOpenBatch);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc5_:RequestVO = null;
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
            if(String(param1.data.itemId).substr(0,1) == "1")
            {
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemCount;
               _loc2_ = int(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.itemVos.length);
               if(_loc4_ == _loc2_)
               {
                  CreateComponent.createAutoWarnBar("",3,3);
                  return;
               }
            }
            _loc3_ = "scene.equipHandler.composite2";
            if(param1.data.itemId.toString().substr(0,1) == "6")
            {
               _loc3_ = "scene.equipHandler.compositeFeather";
            }
            _loc5_ = new RequestVO(_loc3_,param1.data,backFunction);
            facade.sendNotification("cmdRequestServer",_loc5_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_COMPOUND","CLOSE_VIEW_REFINE","CLICK_BAG_PROPBODY",RefineConst.BOOK_TO_COMPOUND];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ItemVo = null;
         switch(param1.getName())
         {
            case "OPEN_COMPOUND":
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
                  trace("现在是合成");
                  _loc2_ = param1.getBody() as ItemVo;
                  if(!_loc2_.isCanRefine)
                  {
                     return;
                  }
                  if(_viewer.isCanCheck)
                  {
                     facade.sendNotification("CMD_CHECK_COMPOUND",_loc2_);
                  }
                  else
                  {
                     _viewer.addPropBody(_loc2_);
                  }
               }
               break;
            case RefineConst.BOOK_TO_COMPOUND:
               _viewer.addPropBody(param1.getBody() as ItemVo);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc5_:UpdateVo = null;
         var _loc4_:int = 0;
         trace(param1);
         updateSpirit(param1.totalSpirit);
         var _loc3_:String = ResourceManager.getIns().getAssetURLByName("sound");
         if(param1.isSuccess == 1)
         {
            _loc5_ = new UpdateVo();
            _loc5_.itemVo = new ItemVo();
            _loc5_.itemVo.buildFromObject(param1.item);
            if(ItemVoManager.getIns().getPropItemType(_loc5_.itemVo.id) == "amulet")
            {
               _loc5_.itemVo.isNew = true;
            }
            _loc5_.type = 0;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc5_);
            facade.sendNotification(RefineConst.REFRESH_BAG);
            MusicManager.getIns().playSoundEffect(_loc3_,"strengthenCompound");
            facade.sendNotification("OPEN_EFFECT",{
               "label":"s1",
               "effect":_viewer.getMovieClip("effect_mc")
            });
         }
         else
         {
            MusicManager.getIns().playSoundEffect(_loc3_,"compoundLost");
            CreateComponent.createAutoWarnBar("小朋友你的合成失败了",3,40);
         }
         var _loc2_:int = _viewer.checkStone;
         if(_loc2_ > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < 3)
            {
               facade.sendNotification("DELETE_BAG_PROP",{"id":_loc2_});
               _loc4_++;
            }
            if(_viewer.succeedItem > 0)
            {
               facade.sendNotification("DELETE_BAG_PROP",{"id":_viewer.succeedItem});
            }
         }
         else
         {
            _viewer.clearPropBody(true);
         }
         if(_viewer.removeId > 0)
         {
            facade.sendNotification("CMD_PROPLIST_COLLECT",{
               "itemId":_viewer.removeId,
               "count":3
            },"USE_PROPLIST");
         }
      }
      
      public function get propItemVos() : Array
      {
         return _viewer.propItemVos;
      }
      
      public function removeAllProp() : void
      {
         _viewer.removeAllProp();
      }
      
      private function updateSpirit(param1:Number) : void
      {
         UserModelManager.getIns().totalSpirit = param1;
         facade.sendNotification("REFRESH_SPIRIT");
      }
      
      private function onOpenBatch(param1:MouseEvent) : void
      {
         var _loc2_:Object = _viewer.batchData;
         if(_loc2_.can)
         {
            _viewer.openClear();
            facade.sendNotification("CMD_CREATE_MODULE",_loc2_.propVo,"batch");
         }
      }
      
      override public function onRemove() : void
      {
         if(_viewer.btnBatch)
         {
            _viewer.btnBatch.removeEventListener("click",onOpenBatch);
         }
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

