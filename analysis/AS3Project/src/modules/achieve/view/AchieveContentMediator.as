package modules.achieve.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.achieve.model.AchieveModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class AchieveContentMediator extends Mediator
   {
      
      private var _viewer:AchieveContentView;
      
      private var container:Sprite;
      
      private var labelType:String = "11";
      
      public function AchieveContentMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new AchieveContentView();
         container.addChild(_viewer);
         _viewer.newAddEventListener("CLICK_GET_REWARD",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerThirdHandler.activateAchievement",param1.data,onBackPoint);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            _viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACHIEVE_CONTENT","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "OPEN_ACHIEVE_CONTENT":
               container.addChild(_viewer);
               labelType = param1.getBody() as String;
               _viewer.setData(AchieveModelManager.getIns().getContentDataByLabelType(labelType));
         }
      }
      
      private function onBackPoint(param1:Object) : void
      {
         CreateComponent.createAutoWarnBar("领取成功");
         AchieveModelManager.getIns().updateList(param1);
         if(param1.hasOwnProperty("achievementId"))
         {
            _viewer.setComplete(param1.achievementId);
         }
         facade.sendNotification("UPDATE_POINT");
         _viewer.setData(AchieveModelManager.getIns().getContentDataByLabelType(labelType));
         facade.sendNotification("UPDATE_TREE");
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

