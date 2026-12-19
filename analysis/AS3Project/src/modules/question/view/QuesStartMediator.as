package modules.question.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import modules.question.model.QuesModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class QuesStartMediator extends Mediator
   {
      
      private var _viewer:QuesStartView;
      
      private var container:Sprite;
      
      public function QuesStartMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new QuesStartView();
         _viewer.newAddEventListener("START",onSendMessage);
         _viewer.getBtn("btn_dhjl").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestProxy = null;
         if(param1.data == null)
         {
            facade.sendNotification("CLOSE_VIEW");
            facade.sendNotification("OPEN_QUE_TITLE");
         }
         else
         {
            _loc2_ = new RequestProxy();
            _loc2_.sendMessageSPWByType("scene.holidayHandler.beginSurvival",getServerData,param1.data,param1.data.type == 2);
         }
      }
      
      private function getServerData(param1:Object) : void
      {
         trace(param1);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         QuesModelManager.getIns().initData(param1);
         facade.sendNotification("CLOSE_VIEW");
         facade.sendNotification("OPEN_QUE_TITLE");
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_dhjl" === _loc3_)
         {
            facade.sendNotification("CLOSE_VIEW");
            facade.sendNotification("OPEN_QUE_REWARD");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_QUE_START","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_QUE_START":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CLOSE_VIEW":
               if(_viewer.parent)
               {
                  container.removeChild(_viewer);
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

