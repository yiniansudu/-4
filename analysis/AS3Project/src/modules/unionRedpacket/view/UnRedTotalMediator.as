package modules.unionRedpacket.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.vo.RequestVO;
   import modules.unionRedpacket.model.UnRedModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnRedTotalMediator extends Mediator
   {
      
      private var _viewer:UnRedTotalView;
      
      private var container:Sprite;
      
      public function UnRedTotalMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnRedTotalView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("OPEN_UN_RED_GET",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification(param1.type,param1.data);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UN_RED_TOTAL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_UN_RED_TOTAL" === _loc2_)
         {
            container.addChild(_viewer);
            requestData();
         }
      }
      
      private function requestData() : void
      {
         var _loc1_:RequestVO = new RequestVO("league.leagueHandler.getRedPacketInfo",{},onBackList);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function onBackList(param1:Object) : void
      {
         UnRedModelManager.getIns().redPacketList = param1.redPacketList;
         _viewer.setData();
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

