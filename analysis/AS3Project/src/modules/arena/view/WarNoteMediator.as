package modules.arena.view
{
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.arena.model.ArenaModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WarNoteMediator extends Mediator
   {
      
      private var _viewer:WarNoteView;
      
      private var container:Sprite;
      
      private var pkRecordId:String = "";
      
      public function WarNoteMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new WarNoteView();
         _viewer.newAddEventListener("REQUEST_FIGHT",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         pkRecordId = e.data.pkRecordId;
         var warnBar:WarnBar = CreateComponent.createWarnBar("你确定花费" + CommonConfig.appointChallengePointTicket + "点券进行反击" + e.data.pkName + "吗？");
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarnBar:Function;
            return onWarnBar = function():void
            {
               var _loc1_:RequestVO = null;
               if(Unify.checkGem(CommonConfig.appointChallengePointTicket))
               {
                  _loc1_ = new RequestVO(ArenaModelManager.ARENA_BEGIN_FIGHT,e.data,backFightFunction);
                  facade.sendNotification("cmdRequestServer",_loc1_);
               }
               else
               {
                  CreateComponent.createAutoWarnBar("点券不足");
                  _viewer.removeCover();
               }
            };
         })());
         warnBar.newAddEventListener("cancel",(function():*
         {
            var onWarnBar:Function;
            return onWarnBar = function():void
            {
               _viewer.removeCover();
            };
         })());
      }
      
      private function backFightFunction(param1:Object) : void
      {
         trace(param1);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         param1.isfightBack = 1;
         param1.pkRecordId = pkRecordId;
         facade.sendNotification("cmdCreatePKBattle",param1);
         facade.sendNotification(Const.CLOSE_MODULE);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WAR_NOTE","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WAR_NOTE":
               container.addChild(_viewer);
               _viewer.showView();
               break;
            case "CLOSE_VIEW":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

