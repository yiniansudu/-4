package modules.magicweaponItemDrop
{
   import modules.BasicMediator;
   import modules.activity.controller.AgainFightCmd;
   import modules.magicweaponItemDrop.view.MItemDropMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MagicweaponItemDropMediator extends BasicMediator
   {
      
      private var devLocal_viewer:MagicweaponItemDropModule;
      
      private var param:Object;
      
      public function MagicweaponItemDropMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as MagicweaponItemDropModule;
         devLocal_viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_MITEM",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new MItemDropMediator("MITEM_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            removeMySelf();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_TIME_REPEAT");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_TIME_REPEAT" === _loc2_)
         {
            devLocal_viewer.updateNum();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("MITEM_MEDIATOR");
         facade.removeCommand("AGAIN_FIGHT");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

