package modules.loginReward
{
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.loginReward.model.LoginRewardProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LoginRewardMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:LoginRewardModule;
      
      private var proxy:LoginRewardProxy;
      
      public function LoginRewardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         proxy = new LoginRewardProxy();
         facade.registerProxy(proxy);
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         devLocal_viewer = viewComponent as LoginRewardModule;
         devLocal_viewer.loginBasic.closeHandler = closeHandler;
         devLocal_viewer.loginBasic.getRewardHandler = getRewardHandler;
         devLocal_viewer.loginBasic.goShopHandler = goShopHandler;
         devLocal_viewer.loginBasic.goRechargeHandler = goRechargeHandler;
         devLocal_viewer.loginBasic.routeHandler = routeHandler;
      }
      
      protected function closeHandler() : void
      {
         facade.sendNotification(Const.CLOSE_MODULE);
      }
      
      protected function getRewardHandler(param1:String = null) : void
      {
         if(param1 != null)
         {
            if(param1 == "other")
            {
               proxy.getRewardOther({});
            }
            else if(param1 == "otherTicket")
            {
               proxy.getRewardOtherTicket({});
            }
         }
      }
      
      protected function routeHandler(param1:Object) : void
      {
         var _loc2_:String = param1.type;
         var _loc3_:String = _loc2_;
         if("buy_mall" === _loc3_)
         {
            proxy.buyMallItem(param1);
         }
      }
      
      protected function goShopHandler(param1:int) : void
      {
         facade.sendNotification("CMD_CREATE_MODULE",{"type":param1},"shop");
      }
      
      protected function goRechargeHandler() : void
      {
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
            devLocal_viewer.loginBasic.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","thank_day_2");
         facade.removeProxy("LoginRewardProxy");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

