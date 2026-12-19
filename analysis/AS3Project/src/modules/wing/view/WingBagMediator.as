package modules.wing.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WingBagMediator extends Mediator
   {
      
      private var _viewer:WingBagView;
      
      private var container:Sprite;
      
      private var paramData:Object;
      
      public function WingBagMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new WingBagView();
         _viewer.newAddEventListener("INLAY_FEATHER",onSendMessage);
         _viewer.newAddEventListener("RESOLVE",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "INLAY_FEATHER")
         {
            facade.sendNotification("INLAY_FEATHER",param1.data);
         }
         else if(param1.type == "RESOLVE")
         {
            paramData = param1.data;
            if(paramData.quality >= 2)
            {
               if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
               {
                  facade.sendNotification("CMD_SECOND_PASSWORD",null,"input");
                  return;
               }
            }
            sendResolveData();
         }
      }
      
      private function sendResolveData() : void
      {
         var _loc1_:RequestVO = null;
         if(paramData)
         {
            _loc1_ = new RequestVO("scene.equipSecondHandler.disassembledFeather",paramData,onBackFun);
            facade.sendNotification("cmdRequestServer",_loc1_);
            paramData = null;
         }
      }
      
      private function onBackFun(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("分解成功");
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.addItemId,param1.addNum,0);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _loc2_ = new UpdateVo();
         _loc2_.entityId = param1.eId;
         _loc2_.type = 1;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _viewer.update();
         facade.sendNotification("UPDATE_WASH_ITEM");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WING_BAG","UPDATE_WING_BAG","NF_SECOND_PASSWORD_COMPLETE","SELL_MORE_ITEM_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WING_BAG":
               container.addChild(_viewer);
               break;
            case "UPDATE_WING_BAG":
            case "SELL_MORE_ITEM_COMPLETE":
               _viewer.update();
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               sendResolveData();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("INLAY_FEATHER",onSendMessage);
         _viewer.newRemoveEventListener("RESOLVE",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

