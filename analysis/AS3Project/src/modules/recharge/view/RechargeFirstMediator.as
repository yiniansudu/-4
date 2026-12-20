package modules.recharge.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RechargeFirstMediator extends Mediator
   {
      
      private var _viewer:RechargeFirstView;
      
      private var container:Sprite;
      
      public function RechargeFirstMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new RechargeFirstView();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cz").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lqjl").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               facade.sendNotification(Const.CLOSE_MODULE);
               break;
            case "btn_cz":
               UserModelManager.getIns().getCurretPlayerInfo().pointTicket += 100000;
               facade.sendNotification(Const.NF_UPDATE_POINT_TICKET,100000);
               LocalHold.saveDataAll();
               CreateComponent.createAutoWarnBar("已获得100000点券并保存");
               break;
            case "btn_lqjl":
               _loc3_ = new RequestVO("scene.vipHandler.getOneActivityReward",{"type":6},backFunction);
               facade.sendNotification("cmdRequestServer",_loc3_);
               CreateComponent.createAutoWarnBar("卧槽");
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         facade.sendNotification("CMD_GET_REWARD",param1);
         UserModelManager.getIns().getCurretPlayerInfo().userGiftList.push(param1.rewardId);
         facade.sendNotification("NF_UPDATE_SHOUCHONG_BTN");
         facade.sendNotification(Const.CLOSE_MODULE);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_FIRST"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = param1.getName();
         if("OPEN_FIRST" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cz").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lqjl").removeEventListener("click",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

