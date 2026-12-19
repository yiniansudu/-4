package modules.zhouYin
{
   import models.constants.Const;
   import modules.BasicMediator;
   import modules.utils.Unify;
   import modules.zhouYin.model.ZhouYinProxy;
   import modules.zhouYin.view.ZYUpgradeMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ZhouYinMediator extends BasicMediator
   {
      
      private var devLocal_viewer:ZhouYinModule;
      
      private var proxy:ZhouYinProxy;
      
      private var param:Object;
      
      public function ZhouYinMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as ZhouYinModule;
         devLocal_viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         switch(_loc2_.page)
         {
            case 0:
               proxy.active(_loc2_);
               break;
            case 1:
            case 2:
               proxy.equip(_loc2_);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new ZhouYinProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new ZYUpgradeMediator("ZY_UPGRADE",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            this.removeMySelf();
         }
         else if(param1 == "btn_open")
         {
            this.removeMySelf();
            Unify.openModule("bodyStrong");
         }
         else if(param1 == "btnUpgrade")
         {
            facade.sendNotification("OPEN_ZY_UPGRADE",devLocal_viewer.currId);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            devLocal_viewer.updateItem();
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_lt");
         facade.removeProxy("ZhouYinProxy");
         facade.removeMediator("ZY_UPGRADE");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

