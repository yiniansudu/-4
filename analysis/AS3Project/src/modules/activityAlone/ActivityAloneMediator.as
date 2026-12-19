package modules.activityAlone
{
   import modules.MediatorBasic;
   import modules.activity.controller.AgainFightCmd;
   import modules.activityAlone.model.ActivityAloneProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ActivityAloneMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:ActivityAloneModule;
      
      private var proxy:ActivityAloneProxy;
      
      private var data:Object;
      
      public function ActivityAloneMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         proxy = new ActivityAloneProxy();
         facade.registerProxy(proxy);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
      }
      
      override public function setInitData(param1:Object) : void
      {
         super.setInitData(param1);
         devLocal_viewer = viewComponent as ActivityAloneModule;
         devLocal_viewer.loginBasic.closeHandler = closeHandler;
         devLocal_viewer.loginBasic.goFightHandler = goFightHandler;
         devLocal_viewer.loginBasic.goShopHandler = goShopHandler;
         devLocal_viewer.loginBasic.goStoveHandler = goStoveHandler;
         devLocal_viewer.loginBasic.goGetRewardHandler = goGetRewardHandler;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            devLocal_viewer.loginBasic.updateItem();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
      }
      
      protected function closeHandler() : void
      {
         this.removeMySelf();
      }
      
      protected function goShopHandler(param1:int) : void
      {
         facade.sendNotification("CMD_CREATE_SHOP",param1);
         closeHandler();
      }
      
      protected function goStoveHandler(param1:int) : void
      {
      }
      
      protected function goFightHandler(param1:Object) : void
      {
         this.data = param1;
         toEnter();
      }
      
      private function toEnter() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(data.remain > 0)
         {
            facade.sendNotification("cmdCreateBattle",data.id);
         }
         else
         {
            _loc1_ = int(data.id);
            _loc2_ = int(data.YB);
            facade.sendNotification("AGAIN_FIGHT",{
               "copyId":_loc1_,
               "YB":_loc2_
            });
         }
         facade.sendNotification("CLOSE_MAIN");
      }
      
      private function onGetCanIn(param1:Object) : void
      {
         if(param1.code == 200)
         {
         }
      }
      
      private function goGetRewardHandler() : void
      {
         proxy.getReward(devLocal_viewer.loginBasic.data);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("ActivityAloneProxy");
         facade.removeCommand("AGAIN_FIGHT");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

