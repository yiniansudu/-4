package modules.panTao
{
   import modules.BasicMediator;
   import modules.activity.controller.AgainFightCmd;
   import modules.panTao.model.PanTaoProxy;
   import modules.panTao.view.PanTaoShopMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PanTaoMediator extends BasicMediator
   {
      
      private var devLocal_viewer:PanTaoModule;
      
      private var proxy:PanTaoProxy;
      
      private var param:Object;
      
      public function PanTaoMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as PanTaoModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
         devLocal_viewer.newAddEventListener("start",onStart);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_ == 0)
         {
            devLocal_viewer.addXJWJ();
         }
         else if(_loc2_ == 1)
         {
            devLocal_viewer.addWMXL();
         }
         else if(_loc2_ == 2)
         {
            facade.sendNotification("OPEN_SUM_SHOP",devLocal_viewer.container);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PanTaoProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new PanTaoShopMediator("SUM_SUR_SHOP",viewComponent,moduleName));
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
      }
      
      protected function onStart(param1:MoonEvent) : void
      {
         var _loc3_:String = String(param1.data);
         var _loc2_:int = 0;
         if(!Unify.checkItemBagNum(2))
         {
            return;
         }
         this.removeMySelf();
         if(_loc3_ == "btnFight_0")
         {
            _loc2_ = int(PanTaoProxy.panTao1.dungeonId[Math.floor(Math.random() * 2)]);
         }
         else if(_loc3_ == "btnFight_1")
         {
            _loc2_ = int(PanTaoProxy.panTao2.dungeonId[0]);
         }
         else if(_loc3_ == "btnFight_2")
         {
            _loc2_ = int(PanTaoProxy.panTao2.dungeonId[1]);
         }
         facade.sendNotification("cmdCreateBattle",_loc2_);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            this.removeMySelf();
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
         facade.removeProxy("PanTaoProxy");
         facade.removeMediator("SUM_SUR_SHOP");
         facade.removeCommand("AGAIN_FIGHT");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

