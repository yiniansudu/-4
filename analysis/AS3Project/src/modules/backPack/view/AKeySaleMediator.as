package modules.backPack.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class AKeySaleMediator extends Mediator
   {
      
      private var _viewer:AKeySaleView;
      
      private var container:Sprite;
      
      private var bagType:int;
      
      private var datas:Array;
      
      public function AKeySaleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new AKeySaleView();
         _viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         datas = param1.data.data;
         if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2 && param1.data.isWarn)
         {
            facade.sendNotification("CMD_SECOND_PASSWORD","AKeySaleMediator","input");
         }
         else
         {
            sendSell();
         }
      }
      
      private function sendSell() : void
      {
         var _loc1_:Object = null;
         var _loc2_:RequestVO = null;
         if(datas.length > 0)
         {
            _loc1_ = {
               "quality":datas,
               "bagType":bagType
            };
            _loc2_ = new RequestVO("scene.playerHandler.sellItemByQuality",_loc1_,isSellSucceed);
            facade.sendNotification("cmdRequestServer",_loc2_);
         }
      }
      
      private function isSellSucceed(param1:Object) : void
      {
         trace("出售多件成功",param1);
         UserModelManager.getIns().totalSpirit = param1.totalSpirit;
         updatePlayerInfo(param1);
         updateBackground(param1);
         facade.sendNotification("REFRESH_BAG");
      }
      
      private function updateBackground(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 5;
         _loc2_.data = param1;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
      }
      
      private function updatePlayerInfo(param1:Object) : void
      {
         var _loc3_:UpdateVo = null;
         for(var _loc2_:String in param1)
         {
            _loc3_ = new UpdateVo();
            _loc3_.type = param1.type;
            _loc3_.key = _loc2_;
            _loc3_.num = int(param1[_loc2_]);
            facade.sendNotification("CMD_UPDATE_PLAYERINFOVO",_loc3_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_AKEYSALE","RETURN_SELL_MORE","NF_SECOND_PASSWORD_COMPLETE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "OPEN_AKEYSALE":
               bagType = int(param1.getBody());
               container.addChild(_viewer);
               break;
            case "RETURN_SELL_MORE":
               _loc2_ = param1.getBody();
               updatePlayerInfo(_loc2_);
               facade.sendNotification("cmdSellProp",_loc2_.items);
               facade.sendNotification("REFRESH_BAG");
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               if(param1.getBody() == "AKeySaleMediator")
               {
                  sendSell();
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

