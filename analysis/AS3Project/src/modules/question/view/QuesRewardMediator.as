package modules.question.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.question.model.QuesModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class QuesRewardMediator extends Mediator
   {
      
      private var _viewer:QuesRewardView;
      
      private var container:Sprite;
      
      public function QuesRewardMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new QuesRewardView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("REWARD",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.holidayHandler.getSurvivalReward",param1.data,getServerData);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function getServerData(param1:Object) : void
      {
         trace(param1);
         QuesModelManager.getIns().updateReward(param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.propId,param1.num,0);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _viewer.update();
         facade.sendNotification("CMD_SHOW_ITEM",{"addItems":[{
            "id":param1.propId,
            "num":param1.num
         }]});
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            _viewer.removeFromParent();
            facade.sendNotification("OPEN_QUE_START");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_QUE_REWARD","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_QUE_REWARD":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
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

