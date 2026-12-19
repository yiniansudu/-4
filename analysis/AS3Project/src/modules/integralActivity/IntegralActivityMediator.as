package modules.integralActivity
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.integralActivity.model.IntegralModelManager;
   import modules.integralActivity.utils.IntegralConst;
   import modules.integralActivity.view.IntegralFightMediator;
   import modules.integralActivity.view.IntegralGetMediator;
   import modules.integralActivity.view.IntegralRechargeMediator;
   import modules.integralActivity.view.IntegralShopMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class IntegralActivityMediator extends MediatorBasic
   {
      
      private var _viewer:IntegralActivityModule;
      
      public function IntegralActivityMediator(param1:String = null, param2:Object = null)
      {
         NAME = "IntegralActivityMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as IntegralActivityModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         _viewer.visible = false;
         requestData();
      }
      
      private function requestData() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.playerThirdHandler.getIntegralInfo",{},dataBackFun);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function dataBackFun(param1:Object) : void
      {
         trace(param1);
         IntegralModelManager.getIns().setData(param1);
         _viewer.visible = true;
         facade.sendNotification("UPDATE");
      }
      
      private function backFunction(param1:int) : void
      {
         facade.sendNotification("CLOSE_OTHER");
         switch(param1)
         {
            case 0:
               facade.sendNotification("OPEN_INTEGRAL_GET");
               break;
            case 1:
               facade.sendNotification("OPEN_INTEGRAL_SHOP");
               break;
            case 2:
               facade.sendNotification("OPEN_INTEGRAL_RECHARGE");
               break;
            case 3:
               facade.sendNotification("OPEN_INTEGRAL_FIGHT");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         IntegralConst.initConfig();
         facade.registerMediator(new IntegralShopMediator("INTEGRAL_SHOP_MEDIATOR",_viewer));
         facade.registerMediator(new IntegralGetMediator("INTEGRAL_GET_MEDIATOR",_viewer));
         facade.registerMediator(new IntegralRechargeMediator("INTEGRAL_RECHARGE_MEDIATOR",_viewer));
         facade.registerMediator(new IntegralFightMediator("INTEGRAL_FIGHT_MEDIATOR",_viewer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE":
               _viewer.updateMoney();
               break;
            case "REQUEST_DATA":
               requestData();
               break;
            case "CLOSE_MAIN":
               removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE","REQUEST_DATA","CLOSE_MAIN"];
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
         facade.removeMediator("INTEGRAL_GET_MEDIATOR");
         facade.removeMediator("INTEGRAL_SHOP_MEDIATOR");
         facade.removeMediator("INTEGRAL_RECHARGE_MEDIATOR");
         facade.removeMediator("INTEGRAL_FIGHT_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

