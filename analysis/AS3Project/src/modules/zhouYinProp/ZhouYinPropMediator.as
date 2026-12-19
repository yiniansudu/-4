package modules.zhouYinProp
{
   import models.managers.EveryWeekManager;
   import models.proxys.RequestProxy;
   import modules.BasicMediator;
   import modules.activity.controller.AgainFightCmd;
   import modules.utils.Unify;
   import modules.zhouYinProp.view.ZhouYinShopMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ZhouYinPropMediator extends BasicMediator
   {
      
      private var devLocal_viewer:ZhouYinPropModule;
      
      private var param:Object;
      
      public function ZhouYinPropMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as ZhouYinPropModule;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new ZhouYinShopMediator("SHOP_ZHOUYIN_MEDIATOR",viewComponent,moduleName));
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var proxy:RequestProxy;
         var btnName:String = param1;
         if(btnName == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
         else if(btnName == "btn_zhouYin")
         {
            Unify.openModule("zhouYin");
         }
         else if(btnName == "btn_shop")
         {
            facade.sendNotification("OPEN_ZHOUYIN");
         }
         else if(btnName == "btn_jrfb")
         {
            if(devLocal_viewer.isCanFight)
            {
               facade.sendNotification("cmdCreateBattle",devLocal_viewer.dungeonId);
            }
         }
         else if(btnName == "btnAdd")
         {
            proxy = new RequestProxy();
            proxy.againSure(0,Unify.tip(382,devLocal_viewer.ticket)).backFunction = function():void
            {
               proxy.sendMessageSPW("scene.copyHandler.buyDungeonTreasureCount",callBallBuy,{"id":devLocal_viewer.dungeonId});
            };
         }
      }
      
      protected function callBallBuy(param1:Object) : void
      {
         devLocal_viewer.alert(0,"购买成功");
         Unify.currPlayer.pointTicket = param1.gem;
         EveryWeekManager.getIns().initData(param1);
         devLocal_viewer.updateNum();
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
         facade.removeMediator("SHOP_ZHOUYIN_MEDIATOR");
         facade.removeMediator("AGAIN_FIGHT");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

