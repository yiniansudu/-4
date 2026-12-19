package modules.midAutumn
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
   import modules.midAutumn.model.MidModelManager;
   import modules.midAutumn.view.MidControlMediator;
   import modules.midAutumn.view.MidRuleMediator;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MidAutumnMediator extends MediatorBasic
   {
      
      private var _viewer:MidAutumnModule;
      
      public function MidAutumnMediator(param1:String = null, param2:Object = null)
      {
         NAME = "MidAutumnMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as MidAutumnModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_hdgz").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_zqsd").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      private function backFunction(param1:String) : void
      {
         var _loc3_:ItemVo = null;
         var _loc2_:String = null;
         var _loc4_:WarnBar = null;
         if(param1 == "BOBING_START")
         {
            if(MidModelManager.getIns().freeNum > 0)
            {
               onStart();
            }
            else
            {
               _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(CommonConfig.midAutumnPropId);
               if(_loc3_)
               {
                  _loc2_ = "你是否要使用一个" + ItemVoManager.getIns().getPropName(_loc3_.id) + "进行博饼一次";
               }
               else
               {
                  if(CommonConfig.midAutumnPointTicket > UserModelManager.getIns().getCurretPlayerInfo().pointTicket)
                  {
                     CreateComponent.createAutoWarnBar("点券不足");
                     return;
                  }
                  _loc2_ = "你是否要花费" + CommonConfig.midAutumnPointTicket + "点券进行博饼一次";
               }
               _loc4_ = CreateComponent.createWarnBar(_loc2_);
               _loc4_.newAddEventListener("sure",onStart);
            }
         }
      }
      
      private function onStart(param1:MoonEvent = null) : void
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().getIsItemBgFull() == false)
         {
            facade.sendNotification("BOBING_START");
            _viewer.addCover();
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new MidControlMediator("MID_CONTROL_MEDIATOR",_viewer));
         facade.registerMediator(new MidRuleMediator("MID_RULE_MEDIATOR",_viewer));
         facade.sendNotification("OPEN_MID_CONTROL");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "BOBING_STOP":
               _viewer.removeCover();
               MidModelManager.getIns().getShowInfo();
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
         var _loc2_:MidAutumnVo = ItemVoManager.getIns().getMidAutumnVoById(MidModelManager.getIns().midAutumnId);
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
            case "btn_hdgz":
               facade.sendNotification("OPEN_MID_RULE");
               break;
            case "btn_zqsd":
               facade.sendNotification("CMD_CREATE_SHOP",4);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_hdgz").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_zqsd").removeEventListener("click",onSendMessage);
         facade.removeMediator("MID_CONTROL_MEDIATOR");
         facade.removeMediator("MID_RULE_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

