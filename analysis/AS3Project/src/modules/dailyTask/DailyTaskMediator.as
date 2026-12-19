package modules.dailyTask
{
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.dailyTask.model.DailyTaskProxy;
   import modules.dailyTask.view.DTItemMediator;
   import modules.dailyTask.view.DTRewardMediator;
   import org.moon.TipsManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DailyTaskMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:DailyTaskModule;
      
      private var proxy:DailyTaskProxy;
      
      public function DailyTaskMediator(param1:String = null, param2:Object = null)
      {
         NAME = "dailyTask";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:int = 0;
         devLocal_viewer = viewComponent as DailyTaskModule;
         devLocal_viewer.backFunction = onSendMessage;
         super.onRegister();
         _loc1_ = 0;
         while(_loc1_ < devLocal_viewer.simpleteButtons.length)
         {
            devLocal_viewer.simpleteButtons[_loc1_].addEventListener("click",onClose);
            _loc1_++;
         }
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_close")
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      private function onSendMessage(param1:Object) : void
      {
         TipsManager.getIns().removeTips();
         facade.sendNotification("OPEN_REWARD",param1);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new DailyTaskProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new DTItemMediator("DT_ITEM_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new DTRewardMediator("DT_REWARD_MEDIATOR",viewComponent,moduleName));
         facade.sendNotification("OPEN_ITEM");
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            devLocal_viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:int = 0;
         facade.removeProxy("DailyTaskProxy");
         facade.removeMediator("DT_ITEM_MEDIATOR");
         facade.removeMediator("DT_REWARD_MEDIATOR");
         _loc1_ = 0;
         while(_loc1_ < devLocal_viewer.simpleteButtons.length)
         {
            devLocal_viewer.simpleteButtons[_loc1_].removeEventListener("click",onSendMessage);
            _loc1_++;
         }
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

