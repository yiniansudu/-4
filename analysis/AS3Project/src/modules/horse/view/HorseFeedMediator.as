package modules.horse.view
{
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.horse.model.HorseModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class HorseFeedMediator extends Mediator
   {
      
      private var _viewer:HorseFeedView;
      
      private var container:Sprite;
      
      public function HorseFeedMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new HorseFeedView();
         _viewer.newAddEventListener("scene.playerHandler.useItem1",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(CommonConfig.attributeResetPropId.search(_loc2_.itemId) >= 0)
         {
            facade.sendNotification("OPEN_ATTRIBUTE",HorseModelManager.getIns().currentHorse.horseItemVo);
            return;
         }
         var _loc3_:String = HorseModelManager.getIns().currentHorse.horseItemVo.entityId;
         var _loc4_:int = int(_loc2_.itemId);
         var _loc5_:RequestVO = new RequestVO("scene.animalHandler.useHorseProp",{
            "entityId":_loc3_,
            "itemId":_loc4_
         },backFunction);
         facade.sendNotification("cmdRequestServer",_loc5_);
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 2;
         _loc2_.itemId = param1.itemId;
         _loc2_.num = 1;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _loc2_ = new UpdateVo();
         _loc2_.type = 3;
         _loc2_.data = param1.horse;
         facade.sendNotification("CMD_UPDATE_HORSELIST",_loc2_);
         _viewer.update();
         facade.sendNotification("UPDATE_PROPERTY");
         facade.sendNotification("FEED");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HORSE_FEED","CLOSE_VIEW","CHANGE_HORSE","ATTRIBUTE_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "OPEN_HORSE_FEED":
               container.addChild(_viewer);
               _viewer.x = 487;
               _viewer.y = 154;
               break;
            case "CHANGE_HORSE":
            case "ATTRIBUTE_COMPLETE":
               if(_viewer.parent)
               {
                  _viewer.update();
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

