package modules.activity.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WeekendMediator extends ActivityChildMediator
   {
      
      public function WeekendMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         init();
      }
      
      protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new WeekendView();
         _viewer.newAddEventListener("event-click",onSendMessage);
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_.name == "btn_close")
         {
            closeMyself();
         }
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerHandler.rewardGiftByFree",param1.data,backFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WEEKEND"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_WEEKEND" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

