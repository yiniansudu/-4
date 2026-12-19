package modules.lockCloud
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.MediatorBasic;
   import modules.activity.controller.AgainFightCmd;
   import modules.lockCloud.view.LCCopyMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LockCloudMediator extends MediatorBasic
   {
      
      private var _viewer:LockCloudModule;
      
      public function LockCloudMediator(param1:String = null, param2:Object = null)
      {
         NAME = "LockCloudMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as LockCloudModule;
         super.onRegister();
         facade.registerMediator(new LCCopyMediator("LCCopyMediator",_viewer));
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
      }
      
      protected function backFunction(param1:Object) : void
      {
         var _loc2_:RequestVO = null;
         switch(param1.type)
         {
            case "btn_activity":
               _loc2_ = new RequestVO("scene.playerHandler.giveActiveIdByCDKey",param1,backActivity);
               facade.sendNotification("cmdRequestServer",_loc2_);
               break;
            case "btn_reward":
               _loc2_ = new RequestVO("scene.playerHandler.getActiveDungenonReward",param1,backReward);
               facade.sendNotification("cmdRequestServer",_loc2_);
               break;
            case "btn_battle":
               facade.sendNotification("cmdCreateBattle",param1.battleId);
               removeMySelf();
               break;
            case "CLOSE_MAIN":
               removeMySelf();
         }
      }
      
      private function backReward(param1:Object) : void
      {
         UserModelManager.getIns().getCurretPlayerInfo().giftList = param1.giftList;
         facade.sendNotification("CMD_GET_REWARD",param1);
         _viewer.update();
      }
      
      private function backActivity(param1:Object) : void
      {
         RecordNewManager.getIns().setActiveList(param1.activeList);
         _viewer.update();
         CreateComponent.createAutoWarnBar("激活成功");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return nameList;
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_hqjhm":
               Unify.openWebByUrl(ItemVoManager.getIns().getActivityById(210).url);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("LCCopyMediator");
         facade.removeCommand("AGAIN_FIGHT");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

