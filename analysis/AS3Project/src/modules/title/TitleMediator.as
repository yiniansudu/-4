package modules.title
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.utils.setTimeout;
   import models.managers.UserModelManager;
   import modules.MediatorBasic;
   import modules.title.controller.TitleAllCollectCmd;
   import modules.title.view.TitleActiveMediator;
   import modules.title.view.TitleAllMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TitleMediator extends MediatorBasic
   {
      
      private var _viewer:TitleModule;
      
      public var param:Object;
      
      public function TitleMediator(param1:String = null, param2:Object = null)
      {
         NAME = "TitleMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         var index:int;
         _viewer = viewComponent as TitleModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         index = 0;
         if(param == null)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().titleBag)
            {
               index = 1;
            }
            else
            {
               index = 0;
            }
         }
         else
         {
            index = 0;
         }
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               _viewer.setBtnIndex(index);
            };
         })(),50);
      }
      
      private function backFunction(param1:int) : void
      {
         facade.sendNotification("REMOVE_TITLE");
         if(param1 == 0)
         {
            facade.sendNotification("OPEN_TITLE_ALL",param);
         }
         else
         {
            facade.sendNotification("OPEN_TITLE_ACTIVE",param);
         }
         param = null;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new TitleAllMediator("TITLE_ALL_MEDIATOR",_viewer));
         facade.registerMediator(new TitleActiveMediator("TITLE_ACTIVE_MEDIATOR",_viewer));
         facade.registerCommand("TITLE_ALL_COLLECT",TitleAllCollectCmd);
         facade.sendNotification("TITLE_ALL_COLLECT");
         facade.sendNotification("CMD_MODULE_DATA_REQUEST","league.leagueHandler.getLeagueInfo1");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_ACTIVE_TITLE":
               param = param1.getBody();
               _viewer.setBtnIndex(1);
               break;
            case "CMD_MODULE_DATA_GET":
               facade.sendNotification("TITLE_ALL_COLLECT");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_ACTIVE_TITLE","CMD_MODULE_DATA_GET"];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:* = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            facade.removeMediator(NAME);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("TITLE_ALL_MEDIATOR");
         facade.removeMediator("TITLE_ACTIVE_MEDIATOR");
         facade.removeCommand("TITLE_ALL_COLLECT");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

