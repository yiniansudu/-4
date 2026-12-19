package modules.stoneMelt
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.MediatorBasic;
   import modules.stoneMelt.view.StoneMeltMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StoneJoinMeltMediator extends MediatorBasic
   {
      
      private var _viewer:StoneJoinMeltModule;
      
      public function StoneJoinMeltMediator(param1:String = null, param2:Object = null)
      {
         NAME = "StoneJoinMeltMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as StoneJoinMeltModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         canStartGame = false;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new StoneMeltMediator("STONE_MELT_MEDIATOR",_viewer));
         facade.sendNotification("OPEN_STONE_MELT");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("STONE_MELT_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

