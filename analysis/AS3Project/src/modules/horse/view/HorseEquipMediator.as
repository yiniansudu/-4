package modules.horse.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.horse.model.HorseModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class HorseEquipMediator extends Mediator
   {
      
      private var _viewer:HorseEquipView;
      
      private var container:Sprite;
      
      public function HorseEquipMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new HorseEquipView();
         _viewer.newAddEventListener("PUT_ON",onSendMessage);
         _viewer.newAddEventListener("GET_OUT",onSendMessage);
         _viewer.newAddEventListener("SELL_OUT",onSendMessage);
         _viewer.newAddEventListener("OPEN_HORSE_EQU_REFINE",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:Object = null;
         trace(param1.data);
         if(param1.type == "PUT_ON")
         {
            _loc3_ = new RequestVO("scene.animalHandler.equipHorse",param1.data,backPutOn);
         }
         else if(param1.type == "GET_OUT")
         {
            _loc3_ = new RequestVO("scene.animalHandler.unEquipHorse",param1.data,backGetOut);
         }
         else if(param1.type == "SELL_OUT")
         {
            if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
            {
               _loc2_ = {
                  "itemId":param1.data.itemId,
                  "entityId":param1.data.entityId,
                  "bagType":0
               };
               if(param1.data.isWarn)
               {
                  _loc2_.backFun = backSellOut;
                  _loc2_.type = "scene.playerHandler.sellItem";
                  facade.sendNotification("CMD_SECOND_PASSWORD",_loc2_,"input");
                  return;
               }
            }
            _loc3_ = new RequestVO("scene.playerHandler.sellItem",param1.data,backSellOut);
         }
         else if(param1.type == "OPEN_HORSE_EQU_REFINE")
         {
            facade.sendNotification("OPEN_HORSE_EQU_REFINE",param1.data);
         }
         if(_loc3_)
         {
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
      }
      
      private function backPutOn(param1:Object) : void
      {
         var _loc2_:int = HorseModelManager.getIns().getNumByEntityId(param1.eEntityId);
         if(_loc2_ > 0)
         {
            facade.sendNotification("OPEN_EFFECT",{
               "label":"s" + _loc2_,
               "effect":_viewer.getMovieClip("effect_mc")
            });
         }
         HorseModelManager.getIns().putonHorseEquip(param1);
         _viewer.update();
         facade.sendNotification("UPDATE_PROPERTY");
         facade.sendNotification("NF_HORSE_CHANGE_FASHION",{"entityId":param1.eEntityId});
      }
      
      private function backGetOut(param1:Object) : void
      {
         HorseModelManager.getIns().getoutHorseEquip(param1);
         _viewer.update();
         facade.sendNotification("UPDATE_PROPERTY");
         facade.sendNotification("NF_HORSE_CHANGE_FASHION",{"entityId":param1.eEntityId});
      }
      
      private function backSellOut(param1:Object) : void
      {
         UserModelManager.getIns().totalSpirit = param1.totalSpirit;
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 1;
         _loc2_.entityId = param1.entityId;
         _loc2_.num = 1;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _viewer.update();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HORSE_EQUIP","CLOSE_VIEW","CHANGE_HORSE","UPDATE_PROPERTY","NF_SECOND_PASSWORD_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:RequestVO = null;
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "OPEN_HORSE_EQUIP":
               container.addChild(_viewer);
               _viewer.x = 487;
               _viewer.y = 225;
               break;
            case "CHANGE_HORSE":
               _viewer.update();
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               _loc2_ = param1.getBody();
               if(_loc2_.hasOwnProperty("type"))
               {
                  _loc3_ = new RequestVO(_loc2_.type,_loc2_,_loc2_.backFun);
                  facade.sendNotification("cmdRequestServer",_loc3_);
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("PUT_ON",onSendMessage);
         _viewer.newRemoveEventListener("GET_OUT",onSendMessage);
         _viewer.newRemoveEventListener("SELL_OUT",onSendMessage);
         _viewer.newRemoveEventListener("OPEN_HORSE_EQU_REFINE",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

