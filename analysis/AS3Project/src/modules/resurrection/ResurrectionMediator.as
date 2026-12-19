package modules.resurrection
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Filters;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.backPack.model.BackpackModelManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ResurrectionMediator extends MediatorBasic
   {
      
      private var _viewer:ResurrectionModule;
      
      private var textfield:TextField;
      
      private var timer:Timer;
      
      private var isVip:Boolean;
      
      private var param:Object;
      
      public function ResurrectionMediator(param1:String = null, param2:Object = null)
      {
         NAME = "ResurrectionMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as ResurrectionModule;
         super.onRegister();
         var _loc3_:MovieClip = _viewer.getMcChild("mc_p1");
         var _loc4_:MovieClip = _viewer.getMcChild("mc_p2");
         var _loc1_:MovieClip = _viewer.getMcChild("mc_p2m");
         if(_loc1_)
         {
            _loc1_.visible = false;
         }
         var _loc2_:MovieClip = _viewer.getMcChild("mc_normal");
         var _loc5_:MovieClip = _viewer.getMcChild("mc_vip");
         SimpleTextLog.getIns().log("VipModelManager.getIns().resurrectionNum=" + VipModelManager.getIns().resurrectionNum);
         if(VipModelManager.getIns().resurrectionNum > 0 && BattleModelManager.getIns().levelInfo.freeResurrection)
         {
            _loc2_.visible = false;
            _loc5_.txt_slvip.text = String(VipModelManager.getIns().resurrectionNum);
            isVip = true;
         }
         else
         {
            _loc5_.visible = false;
            isVip = false;
         }
         if(_viewer.getDisplay("txt_buy"))
         {
            _viewer.getDisplay("txt_buy").visible = false;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 1)
         {
            _loc4_.visible = false;
            textfield = _loc3_.txt_time;
         }
         else
         {
            _loc3_.visible = false;
            _loc4_.btn_fh1.addEventListener("click",onSendMessage);
            _loc4_.btn_fh2.addEventListener("click",onSendMessage);
            textfield = _loc4_.txt_time;
            if(!isVip && BackpackModelManager.getIns().resurrectionItemNum < 2 || isVip && VipModelManager.getIns().resurrectionNum < 2)
            {
               _loc4_.btn_fh.filters = [Filters.grayFilter];
               SimpleButton(_loc4_.btn_fh).mouseEnabled = false;
            }
         }
         _loc3_.btn_fh.addEventListener("click",onSendMessage);
         _loc3_.btn_cancel.addEventListener("click",onSendMessage);
         _loc4_.btn_fh.addEventListener("click",onSendMessage);
         _loc4_.btn_cancel.addEventListener("click",onSendMessage);
         var _loc6_:MovieClip = _viewer.getMcChild("mc_useTip");
         if(BattleModelManager.getIns().resurrectionTime < 0)
         {
            _loc6_.visible = false;
         }
         else
         {
            _loc6_.txt_num.text = BattleModelManager.getIns().resurrectionTime.toString();
         }
         textfield.mouseEnabled = false;
         timer = new Timer(1000,10);
         timer.addEventListener("timer",onTime);
         timer.addEventListener("timerComplete",onTimeC);
         timer.start();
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
         facade.removeMediator(NAME);
         if(BattleModelManager.getIns().levelInfo.isLegBoss())
         {
            this._viewer.mouseEnabled = this._viewer.mouseChildren = false;
            facade.sendNotification("CMD_REVIVE_PLAYER",{"pNum":1});
         }
         else
         {
            facade.sendNotification("cmdMissionComplete",{"result":0});
         }
      }
      
      private function onTime(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.currentTarget as Timer;
         if(textfield)
         {
            textfield.text = "(" + (_loc2_.repeatCount - _loc2_.currentCount) + ")";
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CMD_REVIVE_PLAYER":
               removeMySelf();
               break;
            case "CLOSE_SECOND_PASS":
               this.oncancelFunction();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CMD_REVIVE_PLAYER","CLOSE_SECOND_PASS"];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_cancel":
               removeMySelf();
               facade.sendNotification("cmdMissionComplete",{"result":0});
               break;
            case "btn_fh":
               this._viewer.mouseEnabled = this._viewer.mouseChildren = false;
               facade.sendNotification("CMD_REVIVE_PLAYER",{
                  "pNum":3,
                  "vip":isVip
               });
               break;
            case "btn_fh1":
               this._viewer.mouseEnabled = this._viewer.mouseChildren = false;
               facade.sendNotification("CMD_REVIVE_PLAYER",{
                  "pNum":1,
                  "vip":isVip
               });
               break;
            case "btn_fh2":
               this._viewer.mouseEnabled = this._viewer.mouseChildren = false;
               facade.sendNotification("CMD_REVIVE_PLAYER",{
                  "pNum":2,
                  "vip":isVip
               });
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 2;
         _loc2_.itemId = param1.itemId;
         _loc2_.num = param1.useNum;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         if(param1.pNum != 1)
         {
            if(param1.pNum != 2)
            {
               if(param1.pNum == 3)
               {
               }
            }
         }
      }
      
      override public function onRemove() : void
      {
         removeTimer();
         _viewer.destroy();
         super.onRemove();
      }
      
      public function open(param1:Object) : void
      {
         var _loc2_:MovieClip = null;
         this.param = param1;
         if(this.param.useMoney)
         {
            _loc2_ = _viewer.getMcChild(null);
            _loc2_.visible = false;
            facade.sendNotification("CMD_FAST_BUY_ITEM",{
               "itemId":CommonConfig.resurrectionItem,
               "totalNum":this.param.num,
               "backFun":this.onbuyComplete,
               "cancelFunction":this.oncancelFunction,
               "errBackFunc":this.onBuyError
            });
            removeTimer();
         }
      }
      
      private function oncancelFunction() : void
      {
         removeMySelf();
         if(this.param.pNum == 3)
         {
            facade.sendNotification("cmdMissionComplete",{"result":0});
         }
      }
      
      private function onbuyComplete() : void
      {
         facade.sendNotification("CMD_REVIVE_PLAYER",{
            "pNum":this.param.pNum,
            "vip":false
         });
      }
      
      private function onBuyError(param1:* = null) : void
      {
         if(!(param1 && param1.error == "密码错误"))
         {
            this.oncancelFunction();
         }
      }
   }
}

