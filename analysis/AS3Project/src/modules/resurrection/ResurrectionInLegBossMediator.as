package modules.resurrection
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.vo.LeagueBossVO;
   import models.vo.RequestVO;
   import modules.backPack.model.BackpackModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ResurrectionInLegBossMediator extends Mediator
   {
      
      public static const NAME:String = "ResurrectionInLegBossMediator";
      
      private var _mc:MovieClip;
      
      private var timer:Timer;
      
      public function ResurrectionInLegBossMediator(param1:Object)
      {
         this._mc = param1 as MovieClip;
         super("ResurrectionInLegBossMediator",param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         if(BackpackModelManager.getIns().resurrectionItemNum < 1)
         {
            this._mc.btn_fh.mouseEnabled = false;
            CreateComponent.displayObjectGrey(this._mc.btn_fh);
         }
         this._mc.btn_fh.addEventListener("click",onc1);
         this._mc.btn_cancel.addEventListener("click",onc2);
         timer = new Timer(1000,30);
         timer.addEventListener("timer",onTime);
         timer.addEventListener("timerComplete",onTimeC);
         timer.start();
         if(this._mc.txt_time)
         {
            this._mc.txt_time.text = "" + (timer.repeatCount - timer.currentCount) + "";
         }
         if(LeagueBossVO.getIns().onFinishLeagueBossCopy)
         {
            facade.removeMediator("ResurrectionInLegBossMediator");
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "NF_LEG_BOSS_END":
            case "NF_LEG_BOSS_ROLE_REPLAY_COMPLETE":
               break;
            default:
               return;
         }
         facade.removeMediator("ResurrectionInLegBossMediator");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NF_LEG_BOSS_ROLE_REPLAY_COMPLETE","NF_LEG_BOSS_END"];
      }
      
      private function removeTimer() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onTime);
            timer.removeEventListener("timerComplete",onTimeC);
         }
         timer = null;
      }
      
      protected function onTimeC(param1:TimerEvent) : void
      {
         if(BattleModelManager.getIns().pkLegBossVO.countdownTime <= 0)
         {
            facade.removeMediator("ResurrectionInLegBossMediator");
            return;
         }
         this._mc.mouseEnabled = this._mc.mouseChildren = false;
         facade.sendNotification("CMD_REVIVE_PLAYER",{
            "pNum":1,
            "isPkBoss":true,
            "timeup":true
         });
      }
      
      private function onTime(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.currentTarget as Timer;
         if(this._mc.txt_time)
         {
            this._mc.txt_time.text = "" + (_loc2_.repeatCount - _loc2_.currentCount) + "";
         }
         if(LeagueBossVO.getIns().onFinishLeagueBossCopy)
         {
            facade.removeMediator("ResurrectionInLegBossMediator");
         }
         if(BattleModelManager.getIns().pkLegBossVO.countdownTime <= 0)
         {
            facade.removeMediator("ResurrectionInLegBossMediator");
            if(GameData.uid == 100 && false)
            {
               facade.sendNotification("CMD_REVIVE_PLAYER",{
                  "pNum":1,
                  "isPkBoss":true,
                  "timeup":true
               });
            }
         }
      }
      
      private function onc1(param1:MouseEvent) : void
      {
         this._mc.mouseEnabled = this._mc.mouseChildren = false;
         facade.sendNotification("CMD_REVIVE_PLAYER",{
            "pNum":1,
            "isPkBoss":true,
            "timeup":false
         });
      }
      
      private function onc2(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         _loc2_ = "scene.leagueBossNewHandler.exitLeagueBoss";
         var _loc3_:RequestVO = new RequestVO(_loc2_,null);
         facade.sendNotification("cmdRequestServer",_loc3_);
         facade.sendNotification("cmdGoToTown");
         facade.removeMediator("ResurrectionInLegBossMediator");
      }
      
      override public function onRemove() : void
      {
         removeTimer();
         if(this._mc && this._mc.parent && this._mc.parent.contains(this._mc))
         {
            this._mc.parent.removeChild(this._mc);
            this._mc = null;
         }
         super.onRemove();
      }
   }
}

