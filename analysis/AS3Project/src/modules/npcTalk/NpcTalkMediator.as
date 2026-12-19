package modules.npcTalk
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import modules.MediatorBasic;
   import modules.npcTalk.controller.NpcTalkCmd;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NpcTalkMediator extends MediatorBasic
   {
      
      private var _viewer:NpcTalkModule;
      
      public function NpcTalkMediator(param1:String = null, param2:Object = null)
      {
         NAME = "NpcTalkMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as NpcTalkModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerCommand("NPC_TALK_CMD",NpcTalkCmd);
      }
      
      private function backFunction(param1:String) : void
      {
         facade.sendNotification("NPC_TALK_CMD",{
            "npcVo":_viewer.npcVo,
            "index":int(param1)
         });
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("NOW_CAN_CLOSE" === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NOW_CAN_CLOSE"];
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
         _viewer.destroy();
         facade.removeCommand("NPC_TALK_CMD");
         super.onRemove();
      }
   }
}

