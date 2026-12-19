package modules.wardRobe
{
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.wardRobe.controller.UpdateUserCmd;
   import modules.wardRobe.model.WardRobeProxy;
   import modules.wardRobe.view.WRBagMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WardRobeMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:WardRobeModule;
      
      private var proxy:WardRobeProxy;
      
      public function WardRobeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as WardRobeModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
         devLocal_viewer.newAddEventListener("event-click",onClick);
         devLocal_viewer.getBtn("btn_close").addEventListener("click",onBtnClick);
         devLocal_viewer.getBtn("btnReset").addEventListener("click",onBtnClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         proxy.takeOff(param1.data);
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_close")
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
         else
         {
            devLocal_viewer.updateProp();
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("UPDATE_BAG",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new WardRobeProxy();
         facade.registerProxy(proxy);
         facade.registerCommand("CMD_UPDATE_USER",UpdateUserCmd);
         facade.registerMediator(new WRBagMediator("WR_BAG_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_WR_BAG");
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CHANGE_ROLE_HEAD");
         nameList.push("REFRESH_DATA");
         nameList.push("TRY_ON");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CHANGE_ROLE_HEAD":
               devLocal_viewer.updateUserVo();
               devLocal_viewer.updateTowHeart();
               break;
            case "REFRESH_DATA":
               devLocal_viewer.updateUserVo();
               devLocal_viewer.updateProp(param1.getBody());
               break;
            case "TRY_ON":
               devLocal_viewer.updateTryOn(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("WardRobeProxy");
         facade.removeMediator("WR_BAG_MEDIATOR");
         facade.removeCommand("CMD_UPDATE_USER");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

