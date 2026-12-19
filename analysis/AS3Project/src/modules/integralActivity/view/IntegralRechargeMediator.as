package modules.integralActivity.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.PlatformManager;
   import models.vo.RequestVO;
   import modules.integralActivity.model.IntegralModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class IntegralRechargeMediator extends Mediator
   {
      
      private var _viewer:IntegralRechargeView;
      
      private var container:Sprite;
      
      public function IntegralRechargeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new IntegralRechargeView();
         _viewer.getBtn("btn_ljcz").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lq").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:RequestVO = null;
         if(param1.currentTarget.name == "btn_ljcz")
         {
            PlatformManager.getIns().goTopUp();
         }
         else
         {
            _loc2_ = new RequestVO("scene.playerThirdHandler.integralGet",{"isGem":1},dataBackFun);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function dataBackFun(param1:Object) : void
      {
         trace(param1);
         IntegralModelManager.getIns().setData(param1);
         facade.sendNotification("UPDATE");
         _viewer.update();
         CreateComponent.createAutoWarnBar("领取成功");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_INTEGRAL_RECHARGE",undefined,"CLOSE_OTHER","NF_UPDATE_POINT_TICKET","UPDATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_INTEGRAL_RECHARGE":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CLOSE_OTHER":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
               break;
            case "NF_UPDATE_POINT_TICKET":
               facade.sendNotification("REQUEST_DATA");
               break;
            case "UPDATE":
               if(_viewer.parent)
               {
                  _viewer.update();
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

