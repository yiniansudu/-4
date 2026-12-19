package modules.arena
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.arena.model.ArenaModelManager;
   import modules.arena.view.ChallengeMediator;
   import modules.arena.view.FightFindMediator;
   import modules.arena.view.RankMediator;
   import modules.arena.view.WarNoteMediator;
   import modules.npcChange.NpcChangeMediator;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ArenaMediator extends MediatorBasic
   {
      
      private var _viewer:ArenaModule;
      
      public var type:int = 0;
      
      public function ArenaMediator(param1:String = null, param2:Object = null)
      {
         NAME = "ArenaMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as ArenaModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_zb").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_gx").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_sjjl").addEventListener("click",onSendMessage);
         _viewer.getEntryBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getEntryBtn("btn_apply").addEventListener("click",onSendMessage);
         _viewer.getEntryBtn("btn_arena").addEventListener("click",onSendMessage);
         _viewer.getApplyBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getApplyBtn("btn_bm").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_sd").addEventListener("click",onSendMessage);
      }
      
      private function backFunction(param1:int) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1 == 0)
         {
            facade.sendNotification("OPEN_CHALLENGE");
         }
         else
         {
            facade.sendNotification("OPEN_RANK");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new ChallengeMediator("CHALLENGE_MEDIATOR",_viewer));
         facade.registerMediator(new RankMediator("RANK_MEDIATOR",_viewer));
         facade.registerMediator(new FightFindMediator("FIGHT_FIND_MEDIATOR",_viewer));
         facade.registerMediator(new WarNoteMediator("WAR_NOTE_MEDIATOR",_viewer));
         _viewer.backFunction = backFunction;
         var _loc1_:String = UserModelManager.getIns().getCurretPlayerInfo()._id;
         var _loc2_:RequestVO = new RequestVO(ArenaModelManager.ARENA_USER_INFO,{"recordId":_loc1_},backUserFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
         facade.registerMediator(new NpcChangeMediator("CMD_CREATE_NPCCHANGE",_viewer.npcMain));
         facade.sendNotification("OPEN_NPCCHANGE",{
            "x":290,
            "y":330,
            "npcId":2022
         });
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case Const.CLOSE_MODULE:
               removeMySelf();
               break;
            case "NF_UPDATE_MONEY":
               _viewer.updateMoney();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.CLOSE_MODULE,"NF_UPDATE_MONEY"];
      }
      
      public function showMain() : void
      {
         if(ArenaModelManager.getIns().userArenaInfo)
         {
            _viewer.showMain();
            backFunction(0);
         }
         else
         {
            CreateComponent.createAutoWarnBar("竞技场维护中请等待官方通知");
         }
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_zb":
               facade.sendNotification("OPEN_WAR_NOTE");
               break;
            case "btn_apply":
               if(ArenaModelManager.getIns().userArenaInfo)
               {
                  _viewer.showApply();
               }
               else
               {
                  CreateComponent.createAutoWarnBar("竞技场维护中请等待官方通知");
               }
               break;
            case "btn_arena":
               showMain();
               break;
            case "btn_bm":
               _loc3_ = new RequestVO(ArenaModelManager.ARENA_APPLY,{},backApplyFunction);
               facade.sendNotification("cmdRequestServer",_loc3_);
               break;
            case "btn_gx":
               _loc3_ = new RequestVO(ArenaModelManager.ARENA_UPDATE_FIGHT,{},backUpdateFightFunction);
               facade.sendNotification("cmdRequestServer",_loc3_);
               break;
            case "btn_sjjl":
               _loc3_ = new RequestVO(ArenaModelManager.ARENA_REWARD,{},backRewardFunction);
               facade.sendNotification("cmdRequestServer",_loc3_);
               break;
            case "btn_sd":
               facade.sendNotification("CMD_CREATE_SHOP",2);
         }
      }
      
      private function backApplyFunction(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("恭喜你报名成功");
         _viewer.showYetApply();
      }
      
      private function backUpdateFightFunction(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("战力更新成功");
      }
      
      private function backRewardFunction(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("恭喜领取奖励成功");
         facade.sendNotification("CMD_GET_REWARD",param1);
         ArenaModelManager.getIns().userArenaInfo.isReward = 2;
         _viewer.updateMoney();
         _viewer.updateBtn();
      }
      
      private function backUserFunction(param1:Object) : void
      {
         trace(param1);
         ArenaModelManager.getIns().userArenaInfo = param1.curInfo;
         UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeFindNum = param1.arenaChallengeFindNum;
         _viewer.show(param1);
         if(type == 0)
         {
            _viewer.showEntry();
         }
         else if(type == 1)
         {
            showMain();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         facade.removeMediator("CHALLENGE_MEDIATOR");
         facade.removeMediator("RANK_MEDIATOR");
         facade.removeMediator("FIGHT_FIND_MEDIATOR");
         facade.removeMediator("WAR_NOTE_MEDIATOR");
         facade.removeMediator("CMD_CREATE_NPCCHANGE");
         super.onRemove();
      }
   }
}

