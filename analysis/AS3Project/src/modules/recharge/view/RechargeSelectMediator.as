package modules.recharge.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.RecordNewManager;
   import models.vo.RequestVO;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RechargeSelectMediator extends Mediator
   {
      
      private var _viewer:RechargeSelectView;
      
      private var container:Sprite;
      
      public function RechargeSelectMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new RechargeSelectView();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("GET_REWARD",onGetReward);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
         }
      }
      
      private function onGetReward(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerFourthHandler.getRechargeAddGift",param1.data,backReward);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SELECT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         container.addChild(_viewer);
         _viewer.initData(param1.getBody());
      }
      
      private function backReward(param1:Object) : void
      {
         if(param1.rechargeAdd)
         {
            RecordNewManager.getIns().rechargeAdd = param1.rechargeAdd;
         }
         facade.sendNotification("CMD_GET_REWARD",param1);
         LocalHold.saveDataAll();
         facade.sendNotification("NF_UPDATE_SHOUCHONG_BTN");
         facade.sendNotification("NF_UPDATE_POINT_TICKET");
      }

      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.newRemoveEventListener("GET_REWARD",onGetReward);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

