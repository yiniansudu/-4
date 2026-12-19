package modules.question.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.question.model.QuesModelManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class QuesOverMediator extends Mediator
   {
      
      private var _viewer:QuesOverView;
      
      private var container:Sprite;
      
      public function QuesOverMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new QuesOverView();
         _viewer.getBtn("btn_replay").addEventListener("click",onClick);
         _viewer.getBtn("btn_reward").addEventListener("click",onClick);
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:WarnBar = param1.currentTarget as WarnBar;
         _loc4_.newRemoveEventListener("sure",onSendMessage);
         var _loc2_:int = QuesModelManager.getIns().survivalInfoVo.currDay;
         var _loc3_:RequestVO = new RequestVO("scene.holidayHandler.beginSurvival",{"day":_loc2_},getServerData);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:WarnBar = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_replay":
               _loc3_ = "确定花费" + CommonConfig.questionAgainPointTicket + "点券重新冒险";
               _loc4_ = CreateComponent.createWarnBar(_loc3_);
               _loc4_.newAddEventListener("sure",onSendMessage);
               break;
            case "btn_reward":
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_QUE_REWARD");
               break;
            case "btn_close":
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_QUE_START");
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
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_QUE_OVER","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_QUE_OVER":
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
         _viewer.getBtn("btn_replay").removeEventListener("click",onClick);
         _viewer.getBtn("btn_reward").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

