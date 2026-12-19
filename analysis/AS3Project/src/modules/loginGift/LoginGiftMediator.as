package modules.loginGift
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.managers.NewGuidManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LoginGiftMediator extends MediatorBasic
   {
      
      private var _viewer:LoginGiftModule;
      
      public function LoginGiftMediator(param1:String = null, param2:Object = null)
      {
         NAME = "LoginGiftMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as LoginGiftModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      private function backFunction(param1:int) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.vipHandler.getOneActivityReward",{
            "num":param1,
            "type":5
         },onRewardBack);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onRewardBack(param1:Object) : void
      {
         var _loc2_:Object = null;
         facade.sendNotification("CMD_GET_REWARD",param1);
         UserModelManager.getIns().getCurretPlayerInfo().giftList.push(param1.rewardId);
         _viewer.setRewardImage();
         facade.sendNotification("NF_UPDATE_SHOUCHONG_BTN");
         if(NewGuidManager.getIns().isVer2)
         {
            _loc2_ = NewGuidManager.getIns().getCurr();
            if(_loc2_ && _loc2_.id == 4)
            {
               NewGuidManager.getIns().finish(4);
               NewGuidManager.getIns().next();
            }
         }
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
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            facade.removeMediator(NAME);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         super.onRemove();
         if(NewGuidManager.getIns().isVer2)
         {
            NewGuidManager.getIns().remove();
            NewGuidManager.getIns().enter();
         }
      }
   }
}

