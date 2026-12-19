package modules.diZangZhiYuan
{
   import modules.BasicMediator;
   import modules.activity.controller.AgainFightCmd;
   import modules.diZangZhiYuan.model.DZZYProxy;
   import modules.diZangZhiYuan.view.DZZYShopMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DiZangZhiYuanMediator extends BasicMediator
   {
      
      private var devLocal_viewer:DiZangZhiYuanModule;
      
      private var proxy:DZZYProxy;
      
      private var param:Object;
      
      public function DiZangZhiYuanMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as DiZangZhiYuanModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_DZZY_SHOP",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new DZZYProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new DZZYShopMediator("DZZY_SHOP_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
         else if(param1 == "btn_shop")
         {
            facade.sendNotification("OPEN_DZZY_SHOP");
         }
         else if(param1 == "btnFight")
         {
            toEnter();
         }
         else if(param1 == "btnFightAgain")
         {
            toEnter();
         }
      }
      
      private function toEnter() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Object = devLocal_viewer.param;
         if(_loc2_.remain > 0)
         {
            this.removeMySelf();
            facade.sendNotification("cmdCreateBattle",_loc2_.id);
         }
         else
         {
            _loc1_ = int(_loc2_.id);
            _loc3_ = int(_loc2_.YB);
            facade.sendNotification("AGAIN_FIGHT",{
               "copyId":_loc1_,
               "YB":_loc3_,
               "alawyCb":this.removeMySelf
            });
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("DCZYProxy");
         facade.removeMediator("DZZY_SHOP_MEDIATOR");
         facade.removeCommand("AGAIN_FIGHT");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

