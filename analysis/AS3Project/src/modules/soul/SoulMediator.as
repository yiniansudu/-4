package modules.soul
{
   import models.managers.BuffSceneManager;
   import modules.MediatorBasic;
   import modules.soul.model.SoulModelManager;
   import modules.soul.model.SoulProxy;
   import modules.soul.view.BagMediator;
   import modules.soul.view.SoulChaiJieMediator;
   import modules.soul.view.SoulChangeMediator;
   import modules.soul.view.SoulComposeMediator;
   import modules.soul.view.SoulFenJieMediator;
   import modules.soul.view.SoulHandbookMediator;
   import modules.soul.view.SoulInlayMediator;
   import modules.soul.view.SoulTaoHunMediator;
   import modules.soul.view.SoulXiLingMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:SoulModule;
      
      private var proxy:SoulProxy;
      
      private var param:Object;
      
      public function SoulMediator(param1:String = null, param2:Object = null)
      {
         NAME = "soul";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         devLocal_viewer = viewComponent as SoulModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
         this.addSimpleteButtonEvent();
         super.onRegister();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         SoulModelManager.getIns().currIndex = Number(param1.data);
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_TAO_HUN");
               break;
            case 1:
               facade.sendNotification("OPEN_XI_LING");
               break;
            case 2:
               facade.sendNotification("OPEN_CHAI_JIE");
               break;
            case 3:
               facade.sendNotification("OPEN_FEN_JIE");
               break;
            case 4:
               facade.sendNotification("OPEN_COMPOSE");
               break;
            case 5:
               facade.sendNotification("OPEN_INLAY");
               break;
            case 6:
               facade.sendNotification("OPEN_CHANGE");
         }
         facade.sendNotification("UPDATE_TABBAR",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         SoulModelManager.getIns().setData(null);
         proxy = new SoulProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new SoulTaoHunMediator("TAO_HUN_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SoulChaiJieMediator("CHAI_JIE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SoulFenJieMediator("FEN_JIE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SoulXiLingMediator("XI_LING_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SoulComposeMediator("COMPOSE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SoulHandbookMediator("HANDBOOK_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SoulInlayMediator("INLAY_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new SoulChangeMediator("CHANGE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new BagMediator("BAG_MEDIATOR",viewComponent));
         facade.sendNotification("OPEN_BAG");
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
         else if(param1 == "btn_handbook")
         {
            facade.sendNotification("OPEN_HANDBOOK");
         }
         else if(param1 == "btn_bb")
         {
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("ADD_Cover");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         devLocal_viewer.addCover(0.5);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("soul");
         facade.removeMediator("TAO_HUN_MEDIATOR");
         facade.removeMediator("CHAI_JIE_MEDIATOR");
         facade.removeMediator("FEN_JIE_MEDIATOR");
         facade.removeMediator("XI_LING_MEDIATOR");
         facade.removeMediator("COMPOSE_MEDIATOR");
         facade.removeMediator("HANDBOOK_MEDIATOR");
         facade.removeMediator("INLAY_MEDIATOR");
         facade.removeMediator("CHANGE_MEDIATOR");
         facade.removeMediator("BAG_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
         BuffSceneManager.getIns().updateBuff({});
      }
   }
}

