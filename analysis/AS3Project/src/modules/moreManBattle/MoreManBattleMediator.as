package modules.moreManBattle
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.MediatorBasic;
   import modules.moreManBattle.view.RoomMediator;
   import modules.npcChange.NpcChangeMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MoreManBattleMediator extends MediatorBasic
   {
      
      private var _viewer:MoreManBattleModule;
      
      public function MoreManBattleMediator(param1:String = null, param2:Object = null)
      {
         NAME = "MoreManBattleMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as MoreManBattleModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ck").addEventListener("click",onSendMessage);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new RoomMediator("ROOM_MEDIATOR",_viewer));
         facade.registerMediator(new NpcChangeMediator("CMD_CREATE_NPCCHANGE",_viewer.npcMain));
         facade.sendNotification("OPEN_NPCCHANGE",{
            "x":290,
            "y":330,
            "npcId":2024
         });
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_ck":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_WAREHOUSE");
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("CMD_CREATE_NPCCHANGE");
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

