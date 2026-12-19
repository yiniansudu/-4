package modules.activity.view
{
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MoreBuffMediator extends ActivityChildMediator
   {
      
      public function MoreBuffMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function initViewer() : void
      {
         _viewer = new MoreBuffView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.newAddEventListener("ACCEPT_REWARD",onSendMessage);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MOREBUFF"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_MOREBUFF" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.rewardGiftByFree",param1.data,backFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
         UserModelManager.getIns().getCurretPlayerInfo().giftList.push(param1.data.activeId);
      }
      
      override protected function backFunction(param1:Object) : void
      {
         super.backFunction(param1);
         MoreBuffView(_viewer).update();
         MoreBuffView(_viewer).playAni();
      }
   }
}

