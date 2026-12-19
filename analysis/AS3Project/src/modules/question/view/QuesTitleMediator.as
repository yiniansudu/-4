package modules.question.view
{
   import flash.display.Sprite;
   import models.vo.RequestVO;
   import modules.question.model.QuesModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class QuesTitleMediator extends Mediator
   {
      
      private var _viewer:QuesTitleView;
      
      private var container:Sprite;
      
      public function QuesTitleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new QuesTitleView();
         _viewer.newAddEventListener("ANSWER",onSendMessage);
         _viewer.newAddEventListener("GAME_OVER",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = null;
         if(param1.type == "ANSWER")
         {
            _loc2_ = new RequestVO("scene.holidayHandler.answerSurvival",param1.data,getServerData);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
         else
         {
            facade.sendNotification("CLOSE_VIEW");
            facade.sendNotification("OPEN_QUE_OVER");
         }
      }
      
      private function getServerData(param1:Object) : void
      {
         trace(param1);
         QuesModelManager.getIns().updateData(param1);
         _viewer.showResult();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_QUE_TITLE","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_QUE_TITLE":
               container.addChild(_viewer);
               _viewer.resetData();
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
         _viewer.newRemoveEventListener("ANSWER",onSendMessage);
         _viewer.newRemoveEventListener("GAME_OVER",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

