package modules.recharge.view
{
   import controllers.OfflineRechargeRewards;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.managers.RecordNewManager;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RechargeTotal6Mediator extends Mediator
   {
      
      private var _viewer:RechargeTotal6View;
      
      private var container:Sprite;
      
      public function RechargeTotal6Mediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new RechargeTotal6View();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ljcz").addEventListener("click",onSendMessage);
         _viewer.getBtn("rechargeGift").addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("GET_REWARD",onGetReward);
         _viewer.newAddEventListener("SHOW_REWARD",onShowReward);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               facade.sendNotification(Const.CLOSE_MODULE);
               break;
            case "rechargeGift":
               Unify.openModule(_loc2_.name);
               break;
            case "btn_ljcz":
               CreateComponent.createAutoWarnBar(OfflineRechargeRewards.CLAIM_HELP);
         }
      }
      
      private function onGetReward(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_SELECT",param1.data);
      }
      
      private function onShowReward(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         trace(_loc2_);
         facade.sendNotification("OPEN_SHOW_PROP",param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TOTAL_6","NF_UPDATE_POINT_TICKET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_TOTAL_6":
               requestData();
               break;
            case "NF_UPDATE_POINT_TICKET":
               if(_viewer.parent)
               {
                  _viewer.setData();
               }
         }
      }
      
      private function requestData() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.playerFourthHandler.getRechargeAddInfo",{},backInfo);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function backInfo(param1:Object) : void
      {
         trace(param1);
         container.addChild(_viewer);
         RecordNewManager.getIns().rechargeAdd = param1.rechargeAdd;
         _viewer.setData();
      }
      
      private function backReward(param1:Object) : void
      {
         trace(param1);
         RecordNewManager.getIns().rechargeAdd = param1.rechargeAdd;
         facade.sendNotification("CMD_GET_REWARD",param1);
         _viewer.setData();
         facade.sendNotification("NF_UPDATE_SHOUCHONG_BTN");
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ljcz").removeEventListener("click",onSendMessage);
         _viewer.newRemoveEventListener("GET_REWARD",onGetReward);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

