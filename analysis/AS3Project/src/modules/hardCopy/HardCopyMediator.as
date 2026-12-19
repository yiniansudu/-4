package modules.hardCopy
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import modules.MediatorBasic;
   import modules.hardCopy.view.HandCopyPowerMediator;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HardCopyMediator extends MediatorBasic
   {
      
      private var _viewer:HardCopyModule;
      
      public function HardCopyMediator(param1:String = null, param2:Object = null)
      {
         NAME = "HardCopyMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as HardCopyModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_add").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_jrfb").addEventListener("click",onSendMessage);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new HandCopyPowerMediator("POWER_MEDIATOR",_viewer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_POWER" === _loc2_)
         {
            _viewer.updatePower();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_POWER"];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var proxy:RequestProxy;
         var e:MouseEvent = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_add":
               facade.sendNotification("OPEN_COLLECT_POWER");
               break;
            case "btn_jrfb":
               if(_viewer.isPower)
               {
                  proxy = new RequestProxy();
                  if(_viewer.isMiJingHard)
                  {
                     if(_viewer.remainNum == 0)
                     {
                        if(Unify.checkGem(200))
                        {
                           proxy.sendSPWByCb(function():void
                           {
                              proxy.againSure(0,Unify.tip(445,_viewer.levelName)).backFunction = sendMessage;
                           });
                        }
                        return;
                     }
                     this.sendMessage();
                  }
                  else
                  {
                     this.sendMessage();
                  }
               }
               else
               {
                  CreateComponent.createAutoWarnBar("体力不足");
               }
               removeMySelf();
         }
      }
      
      private function sendMessage() : void
      {
         if(_viewer.isMiJingHard)
         {
            _viewer.levelVo.onBuyRemainNumAfter();
         }
         facade.sendNotification("cmdCreateBattle",_viewer.levelVo.id,"-1");
         removeMySelf();
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("POWER_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

