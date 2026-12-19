package modules.question
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.question.model.QuesModelManager;
   import modules.question.view.QuesOverMediator;
   import modules.question.view.QuesRewardMediator;
   import modules.question.view.QuesStartMediator;
   import modules.question.view.QuesTitleMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class QuestionMediator extends MediatorBasic
   {
      
      private var _viewer:QuestionModule;
      
      public function QuestionMediator(param1:String = null, param2:Object = null)
      {
         NAME = "QuestionMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as QuestionModule;
         requestData();
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
      }
      
      private function requestData() : void
      {
         _viewer.visible = false;
         var _loc1_:RequestVO = new RequestVO("scene.holidayHandler.getSurvivalInfo",{},getServerData);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function getServerData(param1:Object) : void
      {
         trace(param1);
         QuesModelManager.getIns().initData(param1);
         _viewer.visible = true;
         facade.sendNotification("OPEN_QUE_START");
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new QuesStartMediator("QUE_START_MEDIATOR",_viewer));
         facade.registerMediator(new QuesTitleMediator("QUE_TITLE_MEDIATOR",_viewer));
         facade.registerMediator(new QuesRewardMediator("QUE_REWARD_MEDIATOR",_viewer));
         facade.registerMediator(new QuesOverMediator("QUE_OVER_MEDIATOR",_viewer));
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
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("QUE_START_MEDIATOR");
         facade.removeMediator("QUE_TITLE_MEDIATOR");
         facade.removeMediator("QUE_REWARD_MEDIATOR");
         facade.removeMediator("QUE_OVER_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

