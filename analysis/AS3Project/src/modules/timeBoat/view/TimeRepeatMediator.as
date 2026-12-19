package modules.timeBoat.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.timeBoat.model.TimeBoatModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TimeRepeatMediator extends Mediator
   {
      
      private var _viewer:TimeRepeatView;
      
      private var container:Sprite;
      
      public function TimeRepeatMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new TimeRepeatView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("RESET_TIME",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerThirdHandler.returnTime",param1.data,onBackFun);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onBackFun(param1:Object) : void
      {
         trace(param1);
         TimeBoatModelManager.getIns().timeBoatVo.returnTimeList = param1.returnTimeList;
         TimeBoatModelManager.getIns().resetNum(param1.id);
         _viewer.update();
         facade.sendNotification("UPDATE_TIME_REPEAT");
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            _viewer.removeFromParent();
            facade.sendNotification("CLOSE_TIMEBOAT");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TIME_REPEAT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_TIME_REPEAT" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

