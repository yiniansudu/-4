package modules.midAutumnMc
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.MidAutumnVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.midAutumnMc.model.MidMcModelManager;
   import modules.midAutumnMc.view.MidControlMcMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MidAutumnMcMediator extends MediatorBasic
   {
      
      private var _viewer:MidAutumnMcModule;
      
      public function MidAutumnMcMediator(param1:String = null, param2:Object = null)
      {
         NAME = "MidAutumnMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as MidAutumnMcModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_zqsd").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      private function backFunction(param1:String) : void
      {
         var _loc3_:ItemVo = null;
         var _loc2_:* = null;
         if(Unify.hasCdTime("MidAutumnMcModule",2))
         {
            return;
         }
         if(param1 == "BOBING_START")
         {
            if(MidMcModelManager.getIns().freeNum <= 0)
            {
               _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(CommonConfig.midAutumnPropId);
               if(_loc3_)
               {
                  onStart();
                  return;
               }
               CreateComponent.createAutoWarnBar("道具不足");
               return;
            }
            onStart();
         }
      }
      
      private function onStart(param1:MoonEvent = null) : void
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().getIsItemBgFull() == false)
         {
            facade.sendNotification("BOBING_START");
            _viewer.addCover(5);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new MidControlMcMediator("MID_CONTROL_MEDIATOR",_viewer));
         facade.sendNotification("OPEN_MID_CONTROL");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "BOBING_STOP":
               _viewer.removeCover();
               MidMcModelManager.getIns().getShowInfo();
               updateBag();
               _viewer.update();
               break;
            case "PLAY_MUSIC":
               _viewer.playMusic();
               break;
            case "NF_UPDATE_MONEY":
               if(_viewer.parent)
               {
                  _viewer.updateMoney();
               }
         }
      }
      
      private function updateBag() : void
      {
         var _loc3_:int = 0;
         var _loc1_:UpdateVo = null;
         var _loc2_:MidAutumnVo = ItemVoManager.getIns().getMidAutumnVoById(MidMcModelManager.getIns().midAutumnId);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.propIds.length)
         {
            _loc1_ = new UpdateVo();
            _loc1_.setItemId(_loc2_.propIds[_loc3_],_loc2_.nums[_loc3_],0);
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc1_);
            _loc3_++;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["BOBING_STOP","PLAY_MUSIC","NF_UPDATE_MONEY"];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_zqsd":
               facade.sendNotification("CMD_CREATE_SHOP",4);
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","midAutumnMc");
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_zqsd").removeEventListener("click",onSendMessage);
         facade.removeMediator("MID_CONTROL_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

