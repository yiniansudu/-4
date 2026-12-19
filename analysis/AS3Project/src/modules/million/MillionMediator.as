package modules.million
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MillionMediator extends MediatorBasic
   {
      
      private var _viewer:MillionModule;
      
      public function MillionMediator(param1:String = null, param2:Object = null)
      {
         NAME = "MillionMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as MillionModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lq").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         requestData();
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:String = null;
         switch(param1.type)
         {
            case 1:
               _loc2_ = "scene.holidayHandler.millionSoulSign";
               break;
            case 2:
               _loc2_ = "scene.holidayHandler.millionSoulReSign";
               break;
            case 3:
               _loc2_ = "scene.holidayHandler.millionSoulFillSign";
               break;
            case 4:
               _loc3_ = new RequestVO("scene.holidayHandler.millionSoulAccumulativeSignReward",param1,getGetDayData);
               facade.sendNotification("cmdRequestServer",_loc3_);
               return;
         }
         _loc3_ = new RequestVO(_loc2_,param1,getSingData);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function requestData() : void
      {
         _viewer.visible = false;
         var _loc1_:RequestVO = new RequestVO("scene.holidayHandler.getMillionSoulInfo",{},getMillionData);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function getSingData(param1:Object) : void
      {
         trace(param1);
         _viewer.isSign = true;
         _viewer.setData(param1.millionSoul);
         if(param1.hasOwnProperty("gem"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         }
      }
      
      private function getMillionData(param1:Object) : void
      {
         trace(param1);
         _viewer.visible = true;
         _viewer.isSign = false;
         if(param1.hasOwnProperty("error"))
         {
            _viewer.setData({
               "curDay":0,
               "info":[],
               "extraReward":[],
               "reward":false
            });
         }
         else
         {
            _viewer.setData(param1.millionSoul);
         }
      }
      
      private function getSpiritData(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("CMD_GET_REWARD",param1);
         _viewer.isSign = false;
         _viewer.setData(param1.millionSoul);
      }
      
      private function getGetDayData(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("CMD_GET_REWARD",param1.items);
         _viewer.isSign = false;
         _viewer.setData(param1.millionSoul);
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
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var warnBar:WarnBar;
         var e:MouseEvent = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_lq":
               warnBar = CreateComponent.createWarnBar("是否确定领取" + _viewer.getAllMoney() + "灵魂,领取完后活动结束");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarn:Function;
                  return onWarn = function(param1:MoonEvent):void
                  {
                     var _loc2_:RequestVO = new RequestVO("scene.holidayHandler.millionSoulReward",{},getSpiritData);
                     facade.sendNotification("cmdRequestServer",_loc2_);
                  };
               })());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lq").removeEventListener("click",onSendMessage);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

