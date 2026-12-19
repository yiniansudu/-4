package modules.refine
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.managers.RecordNewManager;
   import modules.MediatorBasic;
   import modules.refine.controller.CheckCompoundCmd;
   import modules.refine.controller.OpenCompoundCmd;
   import modules.refine.model.RefineTypeManager;
   import modules.refine.view.BagMediator;
   import modules.refine.view.CompoundMediator;
   import modules.refine.view.DismantleMediator;
   import modules.refine.view.FuseMediator;
   import modules.refine.view.HandbookEquipMediator;
   import modules.refine.view.HandbookMediator;
   import modules.refine.view.InlayMediator;
   import modules.refine.view.MakeMediator;
   import modules.refine.view.PromoteMediator;
   import modules.refine.view.PromoteMediator2;
   import modules.refine.view.StrengthenMediator;
   import modules.refine.view.YiPanMakeMediator;
   import modules.refine.view.YiPanMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RefineMediator extends MediatorBasic
   {
      
      private var _viewer:RefineModule;
      
      public function RefineMediator(param1:String = null, param2:Object = null)
      {
         NAME = "RefineMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as RefineModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.addEventListener("change",onSendMessage);
         _viewer.addEventListener("open",onSendMessage);
         _viewer.addEventListener("complete",onSendMessage);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new CompoundMediator("COMPOUND_MEDIATOR",_viewer));
         facade.registerMediator(new StrengthenMediator("STRENGTHEN_MEDIATOR",_viewer));
         facade.registerMediator(new MakeMediator("MAKE_MEDIATOR",_viewer));
         facade.registerMediator(new HandbookMediator("HANDBOOK_MEDIATOR",_viewer));
         facade.registerMediator(new HandbookEquipMediator("HANDBOOK_EQUIP_MEDIATOR",_viewer));
         facade.registerMediator(new BagMediator("BAG_MEDIATOR",_viewer));
         facade.registerMediator(new DismantleMediator("DISMANTLE_MEDIATOR",_viewer));
         facade.registerMediator(new InlayMediator("INLAY_MEDIATOR",_viewer));
         facade.registerMediator(new FuseMediator("FUSE_MEDIATOR",_viewer));
         facade.registerMediator(new PromoteMediator("PROMOTE_MEDIATOR",_viewer));
         facade.registerMediator(new PromoteMediator2("PROMOTE_MEDIATOR_2",_viewer));
         facade.registerMediator(new YiPanMediator("YIPAN_MEDIATOR",container));
         facade.registerMediator(new YiPanMakeMediator("YIPAN_MAKE_MEDIATOR",container));
         facade.registerCommand("CMD_OPEN_COMPOUND",OpenCompoundCmd);
         facade.registerCommand("CMD_CHECK_COMPOUND",CheckCompoundCmd);
         facade.sendNotification("OPEN_BAG");
      }
      
      protected function get container() : MovieClip
      {
         return _viewer.getMc("container");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = null;
         if(param1.type == "change")
         {
            if(_viewer.tabBarIndex == 7 && !RecordNewManager.getIns().openYiPan)
            {
               Unify.alert(339);
               _viewer.tabBarIndex = RefineTypeManager.getIns().type;
               return;
            }
            facade.sendNotification("CLOSE_VIEW_REFINE");
            RefineTypeManager.getIns().type = _viewer.tabBarIndex;
            switch(_viewer.tabBarIndex)
            {
               case 0:
                  facade.sendNotification("OPEN_STRENGTHEN");
                  break;
               case 1:
                  facade.sendNotification("OPEN_COMPOUND");
                  break;
               case 2:
                  facade.sendNotification("OPEN_MAKE");
                  break;
               case 3:
                  facade.sendNotification("OPEN_DISMANTLE");
                  break;
               case 4:
                  facade.sendNotification("OPEN_INLAY");
                  break;
               case 5:
                  facade.sendNotification("OPEN_FUSE");
                  break;
               case 6:
                  facade.sendNotification("OPEN_PROMOTE");
                  break;
               case 7:
                  facade.sendNotification("OPEN_YIPAN");
            }
         }
         else if(param1.type == "open")
         {
            facade.sendNotification("CLOSE_VIEW_REFINE");
            switch(_viewer.szQhIndex)
            {
               case 0:
                  facade.sendNotification("OPEN_PROMOTE");
                  break;
               case 1:
                  facade.sendNotification("OPEN_PROMOTE_2");
            }
         }
         else if(param1.type == "complete")
         {
            facade.sendNotification("CLOSE_VIEW_REFINE");
            switch(_viewer.tabBarIndex2)
            {
               case 0:
                  facade.sendNotification("OPEN_YIPAN");
                  break;
               case 1:
                  facade.sendNotification("OPEN_YIPAN_MAKE");
            }
         }
         else
         {
            _loc2_ = param1.currentTarget as SimpleButton;
            var _loc3_:String = _loc2_.name;
            if("btn_close" === _loc3_)
            {
               removeMySelf();
            }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.removeEventListener("change",onSendMessage);
         _viewer.removeEventListener("open",onSendMessage);
         facade.removeMediator("COMPOUND_MEDIATOR");
         facade.removeMediator("STRENGTHEN_MEDIATOR");
         facade.removeMediator("MAKE_MEDIATOR");
         facade.removeMediator("HANDBOOK_MEDIATOR");
         facade.removeMediator("HANDBOOK_EQUIP_MEDIATOR");
         facade.removeMediator("DISMANTLE_MEDIATOR");
         facade.removeMediator("INLAY_MEDIATOR");
         facade.removeMediator("FUSE_MEDIATOR");
         facade.removeMediator("PROMOTE_MEDIATOR");
         facade.removeMediator("PROMOTE_MEDIATOR_2");
         facade.removeMediator("YIPAN_MEDIATOR");
         facade.removeMediator("YIPAN_MAKE_MEDIATOR");
         facade.removeMediator("BAG_MEDIATOR");
         facade.removeCommand("CMD_OPEN_COMPOUND");
         facade.removeCommand("CMD_CHECK_COMPOUND");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

