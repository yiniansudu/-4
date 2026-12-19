package modules.unionBoss
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.MediatorBasic;
   import modules.union.UnionMediator;
   import modules.union.model.UnionModelManager;
   import modules.unionBoss.model.UnBossManager;
   import modules.unionBoss.view.UnBossApplyMediator;
   import modules.unionBoss.view.UnBossSetTimeMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NewUnionBossMediator extends MediatorBasic
   {
      
      private var _viewer:NewUnionBossModule;
      
      public function NewUnionBossMediator(param1:String = null, param2:Object = null)
      {
         NAME = "UnionBossMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as NewUnionBossModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_setTime").addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("change",onChange);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new UnBossApplyMediator("UNBOSS_APPLY_MEDIATOR",_viewer));
         facade.registerMediator(new UnBossSetTimeMediator("UNBOSS_SETTIME_MEDIATOR",_viewer));
         checkIsHasSetTime();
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
         var _loc1_:Object = UnionModelManager.getIns().unionData.bossSettings;
         if(_loc1_ && _loc1_.time)
         {
            _viewer.hideSetInfo();
            facade.sendNotification("OPEN_UNBOSS_APPLY");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["SET_TIME_COMPLETE","CLOSE_MAIN"];
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         facade.sendNotification("CHANGE_BOSS");
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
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
         }
      }
      
      private function backFun(param1:*) : void
      {
         trace(param1);
         UnBossManager.getIns().showReward(param1);
         UnionModelManager.getIns().personData.isCanGetBossReward = 0;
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

