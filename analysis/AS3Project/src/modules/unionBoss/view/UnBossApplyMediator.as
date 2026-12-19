package modules.unionBoss.view
{
   import flash.display.Sprite;
   import models.GameData;
   import models.managers.EveryWeekManager;
   import models.vo.RequestVO;
   import modules.union.model.UnionModelManager;
   import modules.unionBoss.model.UnBossManager;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnBossApplyMediator extends Mediator
   {
      
      private var _viewer:UnBossApplyView;
      
      private var container:Sprite;
      
      public function UnBossApplyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnBossApplyView();
         _viewer.newAddEventListener("change",onSendMessage);
         _viewer.newAddEventListener("APPLY_UN_BOSS",onSendMessage);
         requestTime();
      }
      
      private function requestTime() : void
      {
         var vo:RequestVO;
         _viewer.visible = false;
         vo = new RequestVO("scene.playerSecondHandler.getCurDateTime",{},(function():*
         {
            var backServerTime:Function;
            return backServerTime = function(param1:Object):void
            {
               GameData.time = param1.time;
               _viewer.visible = true;
            };
         })());
         facade.sendNotification("cmdRequestServer",vo);
         _viewer.update();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var route:String;
         var rvo:RequestVO;
         var vo:Object;
         var e:MoonEvent = param1;
         var createBoss:* = function():void
         {
            facade.sendNotification("cmdCreatePkBoss",{
               "id":id,
               "uservo":e.data,
               "bossIndex":bossIndex
            });
         };
         var data:Object = {};
         var bossIndex:int = UnBossManager.getIns().bossIndex;
         var id:int = 4001;
         if(e.type == "APPLY_UN_BOSS")
         {
            route = "scene.leagueBossHandler.applyLeagueBoss";
            if(UnBossManager.getIns().isNewBoss)
            {
               data = {"bossIndex":UnBossManager.getIns().bossIndex};
               route = "scene.leagueBossNewHandler.applyLeagueBossCopy";
            }
            rvo = new RequestVO(route,data,backFun);
            facade.sendNotification("cmdRequestServer",rvo);
         }
         else if(UnBossManager.getIns().isNewBoss)
         {
            id = 4000 + bossIndex;
            vo = Unify.vo(bossIndex,"UnionBossNew.xml");
            _viewer.againSure(0,TipsManager.align(Unify.tip(283,vo.name))).backFunction = createBoss;
         }
         else
         {
            createBoss();
         }
      }
      
      private function backFun(param1:*) : void
      {
         trace(param1);
         if(UnBossManager.getIns().isNewBoss)
         {
            UnionModelManager.getIns().unionData.everyWeek = param1.leagueEveryWeek;
            EveryWeekManager.getIns().initData(param1);
         }
         else
         {
            UnionModelManager.getIns().unionData.leagueBossUserNum = param1.curUserNum;
            UnionModelManager.getIns().personData.isApplyLeagueBoss = 1;
         }
         _viewer.update();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNBOSS_APPLY","CHANGE_BOSS"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_UNBOSS_APPLY":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CHANGE_BOSS":
               _viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("change",onSendMessage);
         _viewer.newRemoveEventListener("APPLY_UN_BOSS",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

