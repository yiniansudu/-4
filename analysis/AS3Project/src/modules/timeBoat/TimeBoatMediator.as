package modules.timeBoat
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.timeBoat.model.TimeBoatModelManager;
   import modules.timeBoat.view.TimeGiftMediator;
   import modules.timeBoat.view.TimeRepeatMediator;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TimeBoatMediator extends MediatorBasic
   {
      
      private var _viewer:TimeBoatModule;
      
      private var isOpenTimeRepeat:Boolean;
      
      public function TimeBoatMediator(param1:String = null, param2:Object = null)
      {
         NAME = "TimeBoatMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         TimeBoatModelManager.getIns().init();
         requestData();
         _viewer = viewComponent as TimeBoatModule;
         _viewer.backFunction = backFunction;
         super.onRegister();
         _loc2_ = 0;
         while(_loc2_ < _viewer.viewer.numChildren)
         {
            _loc1_ = _viewer.viewer.getChildAt(_loc2_) as SimpleButton;
            if(_loc1_)
            {
               _loc1_.addEventListener("click",onSendMessage);
            }
            _loc2_++;
         }
      }
      
      private function requestData() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.playerThirdHandler.getTimeGiftInfo",{},onBackData);
         facade.sendNotification("cmdRequestServer",_loc1_);
      }
      
      private function onBackData(param1:Object) : void
      {
         trace(param1);
         TimeBoatModelManager.getIns().setData(param1.timeGift);
         if(this.isOpenTimeRepeat)
         {
            facade.sendNotification("OPEN_TIME_REPEAT");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new TimeRepeatMediator("TIME_REPEAT_MEDIATOR",_viewer));
         facade.registerMediator(new TimeGiftMediator("TIME_GIFT_MEDIATOR",_viewer));
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_timeGift":
               if(TimeBoatModelManager.getIns().timeBoatVo.offlineTime > 0)
               {
                  facade.sendNotification("OPEN_TIME_GIFT");
               }
               else
               {
                  CreateComponent.createAutoWarnBar("",3,102);
               }
               break;
            case "btn_timeRepeat":
               facade.sendNotification("OPEN_TIME_REPEAT");
               break;
            case "btn_timeShop":
               facade.sendNotification("CMD_CREATE_MALL",2);
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(param1)
         {
            if(param1.paramData == 1)
            {
               this.isOpenTimeRepeat = true;
               _viewer.viewvisible = false;
            }
         }
      }
      
      private function backFunction(param1:String) : void
      {
         facade.sendNotification(Const.CLOSE_MODULE);
         switch(param1)
         {
            case "btn_tzxt":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":101});
               break;
            case "btn_tzgm":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":248});
               break;
            case "btn_jjnl":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":260});
               break;
            case "btn_jjzn":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":261});
               break;
            case "btn_tzpy":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_LOCK_CLOUD");
               break;
            case "btn_tzns":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":262});
               break;
            case "btn_nssd":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_SHOP",11);
               break;
            case "btn_bsgy":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":473});
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CLOSE_TIMEBOAT");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case Const.CLOSE_MODULE:
            case "CLOSE_TIMEBOAT":
               break;
            default:
               return;
         }
         removeMySelf();
      }
      
      override public function onRemove() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         _loc2_ = 0;
         while(_loc2_ < _viewer.viewer.numChildren)
         {
            _loc1_ = _viewer.viewer.getChildAt(_loc2_) as SimpleButton;
            if(_loc1_)
            {
               _loc1_.removeEventListener("click",onSendMessage);
            }
            _loc2_++;
         }
         facade.removeMediator("TIME_REPEAT_MEDIATOR");
         facade.removeMediator("TIME_GIFT_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

