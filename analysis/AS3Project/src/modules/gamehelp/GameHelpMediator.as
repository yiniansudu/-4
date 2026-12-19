package modules.gamehelp
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.GameData;
   import models.managers.ModuleManager;
   import modules.MediatorBasic;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GameHelpMediator extends MediatorBasic
   {
      
      private var _viewer:GameHelpModule;
      
      public function GameHelpMediator(param1:String = null, param2:Object = null)
      {
         NAME = "GameHelpMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as GameHelpModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_wzdl").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ghzb").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_qhzb").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_xxzdjn").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_xxbdjn").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_hcfb").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_tgfbdj").addEventListener("click",onSendMessage);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("btn_close" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
            case "btn_wzdl":
               if(GameData.playerIsInTown == false)
               {
                  facade.sendNotification("cmdPauseResumeGame",0);
               }
               break;
            case "btn_ghzb":
               facade.sendNotification("CMD_CREATE_BACKPACK");
               break;
            case "btn_qhzb":
               facade.sendNotification("CMD_CREATE_REFINE",0);
               break;
            case "btn_xxzdjn":
               facade.sendNotification("CMD_CREATE_SKILL",0);
               break;
            case "btn_xxbdjn":
               facade.sendNotification("CMD_CREATE_SKILL",1);
               break;
            case "btn_hcfb":
               facade.sendNotification("CMD_CREATE_REFINE",1);
               break;
            case "btn_tgfbdj":
               facade.sendNotification("CMD_CREATE_MAGICWEAPON");
         }
         removeMySelf();
      }
      
      override public function onRemove() : void
      {
         ModuleManager.getIns().remove(this);
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_wzdl").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ghzb").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_qhzb").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_xxzdjn").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_xxbdjn").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_hcfb").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_tgfbdj").removeEventListener("click",onSendMessage);
         _viewer.destroy();
      }
   }
}

