package modules.unionRedpacket.view
{
   import flash.display.Sprite;
   import models.vo.RequestVO;
   import modules.unionRedpacket.model.UnRedModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnRedRainMediator extends Mediator
   {
      
      private var _viewer:UnRedRainView;
      
      private var container:Sprite;
      
      public function UnRedRainMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnRedRainView();
         container.addChild(_viewer);
         _viewer.newAddEventListener("scene.playerThirdHandler.getGemByRedPacket",onSendMessage);
         requestData();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO(param1.type,param1.data,onBackGem);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function requestData() : void
      {
         var _loc1_:RequestVO = new RequestVO("league.leagueHandler.getRedPacketInfo",{},onBackList);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function onBackList(param1:Object) : void
      {
         UnRedModelManager.getIns().redPacketList = param1.redPacketList;
         _viewer.updateRain();
      }
      
      private function onBackGem(param1:Object) : void
      {
         trace(param1);
         UnRedModelManager.getIns().catchRedData = param1;
         _viewer.removeOneRain(param1);
         facade.sendNotification("CMD_CREATE_UN_REDPACKET",4);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_UNION_REN_UPDATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("NF_UNION_REN_UPDATE" === _loc2_)
         {
            _viewer.updateRain(param1.getBody(),param1.getType());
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

