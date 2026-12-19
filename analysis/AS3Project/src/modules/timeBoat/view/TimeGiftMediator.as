package modules.timeBoat.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.timeBoat.model.TimeBoatModelManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TimeGiftMediator extends Mediator
   {
      
      private var _viewer:TimeGiftView;
      
      private var container:Sprite;
      
      public function TimeGiftMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new TimeGiftView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_lq").addEventListener("click",onClick);
         _viewer.getBtn("btn_sblq").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var warnBar:WarnBar;
         var e:MouseEvent = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
            case "btn_lq":
               sendData(0);
               break;
            case "btn_sblq":
               warnBar = CreateComponent.createWarnBar("你确定花费" + _viewer.doubleValue + "点券领取双倍时光之礼？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarnBar:Function;
                  return onWarnBar = function(param1:MoonEvent):void
                  {
                     sendData(1);
                  };
               })());
         }
      }
      
      private function sendData(param1:int) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerThirdHandler.timeGift",{"isGem":param1},onBackFun);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onBackFun(param1:Object) : void
      {
         trace(param1);
         TimeBoatModelManager.getIns().timeBoatVo.offlineTime = param1.offlineTime;
         facade.sendNotification("CMD_GET_REWARD",param1,"timeGift");
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TIME_GIFT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_TIME_GIFT" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_lq").removeEventListener("click",onClick);
         _viewer.getBtn("btn_sblq").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

