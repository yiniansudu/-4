package modules.integralActivity.view
{
   import flash.display.Sprite;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.integralActivity.model.IntegralModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class IntegralShopMediator extends Mediator
   {
      
      private var _viewer:IntegralShopView;
      
      private var container:Sprite;
      
      public function IntegralShopMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new IntegralShopView();
         _viewer.newAddEventListener("BUY",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         trace(param1.data);
         var _loc2_:RequestVO = new RequestVO("scene.itemHandler.generalShop",param1.data,backBuyFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_INTEGRAL_SHOP","CLOSE_OTHER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_INTEGRAL_SHOP":
               container.addChild(_viewer);
               break;
            case "CLOSE_OTHER":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
         }
      }
      
      protected function backBuyFunction(param1:Object) : void
      {
         facade.sendNotification("CMD_GET_REWARD",{addItem:param1.addItem,feathers:param1.feathers,showTips:false});
         IntegralModelManager.getIns().updateData(param1);
         facade.sendNotification("UPDATE");
         _viewer.updateItem();
         CreateComponent.createAutoWarnBar("兑换成功");
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

