package modules.midAutumn.view
{
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.midAutumn.model.MidModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MidControlMediator extends Mediator
   {
      
      private var _viewer:MidControlView;
      
      private var container:Sprite;
      
      public function MidControlMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new MidControlView();
         _viewer.newAddEventListener("BOBING_STOP",onSendMessage);
         _viewer.newAddEventListener("PLAY_MUSIC",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         trace(param1.data);
         if(param1.type == "BOBING_STOP")
         {
            facade.sendNotification("BOBING_STOP");
         }
         else if(param1.type == "PLAY_MUSIC")
         {
            facade.sendNotification("PLAY_MUSIC");
         }
      }
      
      private function backfunction(param1:Object) : void
      {
         var _loc2_:UpdateVo = null;
         MidModelManager.getIns().setData(param1);
         _viewer.points = param1.randomNum;
         if(param1.actionType == 2)
         {
            _loc2_ = new UpdateVo();
            _loc2_.setItemId(CommonConfig.midAutumnPropId,1,2);
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         facade.sendNotification(Const.CHECK_BUTTON_LIGHT);
         _viewer.start();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_CONTROL","BOBING_START"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MID_CONTROL":
               _viewer.x = 535;
               _viewer.y = 285;
               container.addChild(_viewer);
               break;
            case "BOBING_START":
               start();
         }
      }
      
      private function start() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.holidayHandler.midAutumnActivity",{},backfunction);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("BOBING_STOP",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

