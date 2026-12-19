package modules.backPack.view
{
   import controllers.SecondPassWordCmd;
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RenewMediator extends Mediator
   {
      
      private var _viewer:RenewView;
      
      private var container:Sprite;
      
      private var bagType:int;
      
      public function RenewMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new RenewView();
         _viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:Object = param1.data;
         if(SecondPassWordCmd.doSecond("scene.equipHandler.fashionRenew",_loc2_,backFunction))
         {
            _loc3_ = new RequestVO("scene.equipHandler.fashionRenew",_loc2_,backFunction);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         updateBackground(param1);
         facade.sendNotification("REFRESH_BAG");
         CreateComponent.createAutoWarnBar("续费成功");
      }
      
      private function updateBackground(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 6;
         _loc2_.itemVo = new ItemVo();
         _loc2_.itemVo.buildFromObject(param1.fashion);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RENEW","RETURN_SELL_MORE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_RENEW" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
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

