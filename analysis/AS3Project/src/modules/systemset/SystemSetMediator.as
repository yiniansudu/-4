package modules.systemset
{
   import controllers.GoToTownCmd;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.ApplicationFacade;
   import modules.systemset.view.DetailSetMediator;
   import modules.systemset.view.SoundSetMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SystemSetMediator extends MediatorBasic
   {
      
      private var _viewer:SystemSetModule;
      
      public function SystemSetMediator(param1:String = null, param2:Object = null)
      {
         NAME = "SystemSetMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as SystemSetModule;
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         super.onRegister();
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new SoundSetMediator("SOUND_SET_MEDIATOR",_viewer));
         facade.registerMediator(new DetailSetMediator("DETAIL_SET_MEDIATOR",_viewer));
      }
      
      private function backFunction(param1:int) : void
      {
         var _loc3_:* = null;
         var _loc2_:RequestVO = null;
         switch(param1 - 1)
         {
            case 0:
               facade.removeMediator(NAME);
               break;
            case 1:
               gotoTown(false);
               break;
            case 2:
               facade.sendNotification("OPEN_SOUND_SET");
               break;
            case 3:
               facade.sendNotification("OPEN_DETAIL_SET");
               break;
            case 4:
               facade.removeMediator(NAME);
               facade.sendNotification("CMD_CREATE_GAMEHELP");
               break;
            case 5:
               gotoTown(true);
               facade.sendNotification("CMD_REFRESH_RECORD_TIME");
               facade.sendNotification("nfShowGameMenu");
               _loc2_ = new RequestVO("connector.entryHandler.recordLeave",null);
               facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function gotoTown(param1:Boolean) : void
      {
         returnToMap(param1);
      }

      public static function returnToMap(param1:Boolean = false) : void
      {
         var facade:Object = ApplicationFacade.getInstance();
         GoToTownCmd.gotoMenu = param1;
         if(facade.hasMediator("SystemSetMediator")) facade.removeMediator("SystemSetMediator");
         if(!(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isQC()))
         {
            facade.sendNotification(Const.CMD_SYNC_DROP,{
               "must":true,
               "gotoTown":true,
               "gotoMenu":param1
            });
         }
         facade.sendNotification("cmdGoToTown",{"backToMenu":param1});
         if(param1)
         {
            facade.sendNotification("CMD_CLEAR_DATA");
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("btn_close" === _loc2_)
         {
            facade.removeMediator(NAME);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.CLOSE_MODULE];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            facade.removeMediator(NAME);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("SOUND_SET_MEDIATOR");
         facade.removeMediator("DETAIL_SET_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

