package modules.vip
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.managers.PlatformManager;
   import models.managers.VipModelManager;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import org.puremvc.as3.interfaces.INotification;
   
   public class VipMediator extends MediatorBasic
   {
      
      private var _viewer:VipModule;
      
      public function VipMediator(param1:String = null, param2:Object = null)
      {
         NAME = "VipMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as VipModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cz").addEventListener("click",onSendMessage);
         _viewer.backFunction = this.backFunction;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_cz":
               PlatformManager.getIns().goTopUp();
         }
      }
      
      private function backFunction(param1:int) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.vipHandler.getOneActivityReward",{
            "vip":param1,
            "type":2
         },backGetReward);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function backGetReward(param1:Object) : void
      {
         var _loc2_:Object = null;
         facade.sendNotification("CMD_GET_REWARD",param1);
         if(param1.type == 2)
         {
            _loc2_ = {
               "rewardId":param1.rewardId,
               "vipLevel":param1.vip
            };
            VipModelManager.getIns().vipGiftList.push(_loc2_);
         }
         _viewer.updateRewardBtn();
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         super.onRemove();
      }
   }
}

