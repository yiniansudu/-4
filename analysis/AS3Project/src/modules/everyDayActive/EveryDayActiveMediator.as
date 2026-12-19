package modules.everyDayActive
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.everyDayActive.model.EveryDayProxy;
   import modules.everyDayActive.view.EveryDayListMediator;
   import modules.everyDayActive.view.EveryDayRewardMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class EveryDayActiveMediator extends MediatorBasic
   {
      
      private var _viewer:EveryDayActiveModule;
      
      private var proxy:EveryDayProxy;
      
      public function EveryDayActiveMediator(param1:String = null, param2:Object = null)
      {
         NAME = "SkillMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as EveryDayActiveModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lq").addEventListener("click",onClick);
         _viewer.backFunction = backFunction;
      }
      
      private function checkBtn() : void
      {
         var _loc1_:SimpleButton = _viewer.getBtn("btn_lq");
         Unify.buttonIsActivy(_loc1_,proxy.hasCanReward);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         _viewer.addCover();
         proxy.getAllReward();
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new EveryDayProxy("EveryDayProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new EveryDayListMediator("EVERY_DAY_LIST_MEDIATOR",_viewer));
         facade.registerMediator(new EveryDayRewardMediator("EVERY_DAY_REWARD_MEDIATOR",_viewer));
         facade.sendNotification("EVERY_DAY_ACTION_UPDATE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "EVERY_DAY_ACTION_UPDATE":
               _viewer.setData(proxy.everyDayVo);
               checkBtn();
               break;
            case "CLOSE_COVER":
               _viewer.removeCover();
               checkBtn();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("EVERY_DAY_ACTION_UPDATE");
         nameList.push("CLOSE_COVER");
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      private function backFunction(param1:Object) : void
      {
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_lq").removeEventListener("click",onClick);
         Unify.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_hy");
         facade.removeMediator("EVERY_DAY_LIST_MEDIATOR");
         facade.removeMediator("EVERY_DAY_REWARD_MEDIATOR");
         facade.removeProxy("EveryDayProxy");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

