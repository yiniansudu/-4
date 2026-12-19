package modules.petPk
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import modules.MediatorBasic;
   import modules.petPk.model.PetPkModelManager;
   import modules.petPk.view.PetPkApplyMediator;
   import modules.petPk.view.PetPkChallengeMediator;
   import modules.petPk.view.PetPkLayoutMediator;
   import modules.petPk.view.PetPkRankMediator;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetPkMediator extends MediatorBasic
   {
      
      private var _viewer:PetPkModule;
      
      public var type:int = 0;
      
      public function PetPkMediator(param1:String = null, param2:Object = null)
      {
         NAME = "ArenaMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as PetPkModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_bz").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_sjjl").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_sd").addEventListener("click",onSendMessage);
      }
      
      private function backFunction(param1:int) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1 == 0)
         {
            facade.sendNotification("OPEN_CHALLENGE");
         }
         else if(param1 == 1)
         {
            facade.sendNotification("OPEN_RANK");
         }
         else if(param1 == 2)
         {
            facade.sendNotification("OPEN_APPLY");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new PetPkChallengeMediator("CHALLENGE_MEDIATOR",_viewer));
         facade.registerMediator(new PetPkRankMediator("RANK_MEDIATOR",_viewer));
         facade.registerMediator(new PetPkApplyMediator("APPLY_MEDIATOR",_viewer));
         facade.registerMediator(new PetPkLayoutMediator("LAYOUT_MEDIATOR",_viewer));
         _viewer.backFunction = backFunction;
         var _loc1_:String = UserModelManager.getIns().getCurretPlayerInfo()._id;
         var _loc2_:RequestVO = new RequestVO(PetPkModelManager.ARENA_USER_INFO,{"recordId":_loc1_},backUserFunction);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case Const.CLOSE_MODULE:
               removeMySelf();
               break;
            case "UPDATE_FIGHT":
               _viewer.updateFight();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.CLOSE_MODULE,"UPDATE_FIGHT"];
      }
      
      public function showMain() : void
      {
         if(PetPkModelManager.getIns().userArenaInfo)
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
         var _loc3_:Array = null;
         var _loc4_:RequestVO = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_arena":
               showMain();
               break;
            case "btn_bz":
               facade.sendNotification("OPEN_LAYOUT");
               break;
            case "btn_gx":
               _loc3_ = PetPkModelManager.getIns().entityIds;
               if(_loc3_.length < 3)
               {
                  facade.sendNotification("OPEN_LAYOUT");
                  return;
               }
               _loc4_ = new RequestVO(PetPkModelManager.ARENA_UPDATE_FIGHT,{"eIdArray":_loc3_},backUpdateFightFunction);
               facade.sendNotification("cmdRequestServer",_loc4_);
               break;
            case "btn_sjjl":
               _loc4_ = new RequestVO(PetPkModelManager.ARENA_REWARD,{},backRewardFunction);
               facade.sendNotification("cmdRequestServer",_loc4_);
               break;
            case "btn_sd":
               facade.sendNotification("CMD_CREATE_SHOP",6);
         }
      }
      
      private function backApplyFunction(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("恭喜你报名成功");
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
         PetPkModelManager.getIns().userArenaInfo.isReward = 2;
         _viewer.updateMoney();
         _viewer.updateBtn();
      }
      
      private function backUserFunction(param1:Object) : void
      {
         trace(param1);
         PetPkModelManager.getIns().userArenaInfo = param1.curInfo;
         PetPkModelManager.getIns().initEntityIds(param1.curInfo.petList);
         UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeFindNum = param1.arenaChallengeFindNum;
         _viewer.show(param1);
         showMain();
      }
      
      override public function onRemove() : void
      {
         _viewer.destroy();
         facade.removeMediator("CHALLENGE_MEDIATOR");
         facade.removeMediator("RANK_MEDIATOR");
         facade.removeMediator("APPLY_MEDIATOR");
         facade.removeMediator("LAYOUT_MEDIATOR");
         super.onRemove();
      }
   }
}

