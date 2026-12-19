package modules.summerSurfing
{
   import models.managers.LevelModelManager;
   import modules.BasicMediator;
   import modules.activity.controller.AgainFightCmd;
   import modules.summerSurfing.model.SumSurProxy;
   import modules.summerSurfing.view.SumSurShopMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SummerSurfingMediator extends BasicMediator
   {
      
      private var devLocal_viewer:SummerSurfingModule;
      
      private var proxy:SumSurProxy;
      
      private var param:Object;
      
      public function SummerSurfingMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as SummerSurfingModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_SUM_SHOP",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new SumSurProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new SumSurShopMediator("SUM_SUR_SHOP",viewComponent,moduleName));
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(param1 == "btn_close")
         {
            this.removeMySelf();
         }
         else if(param1 == "btn_shop")
         {
            facade.sendNotification("OPEN_SUM_SHOP");
         }
         else if(param1 == "btn_test")
         {
            this.removeMySelf();
            LevelModelManager.getIns().getLevelByID(devLocal_viewer.helpVo.praDungeonId).pmode = SumSurProxy.isTwoPreson() ? 2 : 1;
            facade.sendNotification("cmdCreateBattle",devLocal_viewer.helpVo.praDungeonId);
         }
         else if(param1 == "btn_play")
         {
            _loc3_ = devLocal_viewer.helpVo.propPackageNum;
            if(Unify.currPlayer.itemsBag.hasEmptyNum < _loc3_)
            {
               Unify.alert(0,Unify.tip(468,_loc3_));
               return;
            }
            _loc2_ = devLocal_viewer.helpVo.dungeonId;
            LevelModelManager.getIns().getLevelByID(_loc2_).pmode = SumSurProxy.isTwoPreson() ? 2 : 1;
            _loc4_ = devLocal_viewer.helpVo.challengeAgainTicket;
            if(devLocal_viewer.remain > 0)
            {
               this.removeMySelf();
               facade.sendNotification("cmdCreateBattle",_loc2_);
            }
            else
            {
               facade.sendNotification("AGAIN_FIGHT",{
                  "copyId":_loc2_,
                  "YB":_loc4_,
                  "alawyCb":this.removeMySelf
               });
            }
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PetElfProxy");
         facade.removeMediator("SUM_SUR_SHOP");
         facade.removeCommand("AGAIN_FIGHT");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

