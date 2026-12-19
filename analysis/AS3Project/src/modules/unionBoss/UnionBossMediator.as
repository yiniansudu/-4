package modules.unionBoss
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.union.UnionMediator;
   import modules.union.model.UnionModelManager;
   import modules.unionBoss.model.UnBossManager;
   import modules.unionBoss.view.UnBossApplyMediator;
   import modules.unionBoss.view.UnBossSetTimeMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UnionBossMediator extends MediatorBasic
   {
      
      private var _viewer:UnionBossModule;
      
      public function UnionBossMediator(param1:String = null, param2:Object = null)
      {
         NAME = "UnionBossMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as UnionBossModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_setTime").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_getReward").addEventListener("click",onSendMessage);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new UnBossApplyMediator("UNBOSS_APPLY_MEDIATOR",_viewer));
         facade.registerMediator(new UnBossSetTimeMediator("UNBOSS_SETTIME_MEDIATOR",_viewer));
         checkIsHasSetTime();
         checkIsGetReward();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SET_TIME_COMPLETE":
               checkIsHasSetTime();
               break;
            case "CLOSE_MAIN":
               facade.removeMediator(NAME);
         }
      }
      
      private function checkIsHasSetTime() : void
      {
         if(UnionModelManager.getIns().unionData.leagueBossTime > 0)
         {
            _viewer.hideSetInfo();
            facade.sendNotification("OPEN_UNBOSS_APPLY");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["SET_TIME_COMPLETE","CLOSE_MAIN"];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_setTime":
               facade.sendNotification("OPEN_UNBOSS_SETTIME");
               break;
            case "btn_apply":
               facade.sendNotification("OPEN_UNBOSS_APPLY");
               break;
            case "btn_getReward":
               _loc3_ = new RequestVO("scene.leagueBossHandler.getLeagueBossReward",{},backFun);
               facade.sendNotification("cmdRequestServer",_loc3_);
         }
      }
      
      private function backFun(param1:*) : void
      {
         trace(param1);
         UnBossManager.getIns().showReward(param1);
         UnionModelManager.getIns().personData.isCanGetBossReward = 0;
         checkIsGetReward();
      }
      
      private function checkIsGetReward() : void
      {
         _viewer.checkIsGetReward();
      }
      
      override protected function pauseGame() : void
      {
         var _loc1_:UnionMediator = facade.retrieveMediator(UnionMediator.MName) as UnionMediator;
         if(_loc1_ == null)
         {
            super.pauseGame();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("UNBOSS_APPLY_MEDIATOR");
         facade.removeMediator("UNBOSS_SETTIME_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

