package modules.horse.view
{
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import models.proxys.RequestProxy;
   import models.vo.players.UpdateVo;
   import modules.horse.model.HorseModelManager;
   import modules.utils.CancelButtonView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class HorseSoulMediator extends Mediator
   {
      
      private var _viewer:HorseSoulView;
      
      private var container:Sprite;
      
      private var cancelButton:CancelButtonView;
      
      private var hasMore:Boolean;
      
      private var param:Object;
      
      public function HorseSoulMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new HorseSoulView();
         _viewer.item.newAddEventListener("event-click",onSendMessage);
         cancelButton = new CancelButtonView();
         cancelButton.newAddEventListener("CANCEL_BATCH",onCancel);
      }
      
      protected function onCancel(param1:MoonEvent = null) : void
      {
         cancelButton.removeFromParent();
         hasMore = false;
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         param = param1.data;
         var _loc2_:Object = param1.dataType;
         trace(param,_loc2_);
         if(_loc2_ == 0)
         {
            hasMore = false;
         }
         else
         {
            hasMore = true;
            if(cancelButton.parent == null)
            {
               cancelButton.addStage();
               cancelButton.setPosition(new Point(657,466));
            }
         }
         sendMessage();
      }
      
      private function sendMessage() : void
      {
         var _loc2_:String = HorseModelManager.getIns().currentHorse.horseItemVo.entityId;
         var _loc1_:RequestProxy = new RequestProxy();
         _loc1_.sendMessage("scene.animalHandler.consecrate",callBack,{
            "id":param,
            "entityId":_loc2_
         });
      }
      
      private function callBack(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("CMD_ADD_REMOVE_ITEM",param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 3;
         _loc2_.data = param1.horse;
         facade.sendNotification("CMD_UPDATE_HORSELIST",_loc2_);
         _viewer.update();
         facade.sendNotification("UPDATE_PROPERTY");
         if(hasMore)
         {
            setTimeout(sendMessage,500);
         }
         if(param1.isAddExp)
         {
            _viewer.alert(0,Unify.tip(250,param1.addExp));
         }
         else
         {
            _viewer.alert(0,Unify.tip(249,param1.addExp));
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HORSE_SOUL","CLOSE_VIEW","CHANGE_HORSE","CMD_CODE_ERROR"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "OPEN_HORSE_SOUL":
               container.addChild(_viewer);
               break;
            case "CHANGE_HORSE":
               _viewer.update();
               break;
            case "CMD_CODE_ERROR":
               this.onCancel();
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

