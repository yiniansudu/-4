package modules.redPacketTwo
{
   import models.managers.PlatformManager;
   import modules.MediatorBasic;
   import modules.redPacket.model.RedPacketProxy;
   import modules.redPacketTwo.view.RedPacTwoBatchMediator;
   import modules.redPacketTwo.view.RedPacTwoLogMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RedPacketTwoMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:RedPacketTwoModule;
      
      private var proxy:RedPacketProxy;
      
      private var param:Object;
      
      public function RedPacketTwoMediator(param1:String = null, param2:Object = null)
      {
         NAME = "redPacketTwo";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         devLocal_viewer = viewComponent as RedPacketTwoModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
         this.addSimpleteButtonEvent();
         super.onRegister();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:String = null;
         if(!Unify.checkItemBagNum(1))
         {
            return;
         }
         param = param1.data;
         proxy.isMoreOpen = false;
         if(param.type == 10)
         {
            facade.sendNotification("OPEN_BATCH_MEDIATOR",param);
         }
         else
         {
            _loc2_ = param.type == 0 ? "s1" : "s2";
            if(param.type == 3)
            {
               _loc2_ = "s3";
            }
            proxy.playEffect("redPacketTwo",_loc2_);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new RedPacketProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new RedPacTwoLogMediator("RED_LOG_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RedPacTwoBatchMediator("BATCH_MEDIATOR",viewComponent,moduleName));
         proxy.getInfo();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            removeMySelf();
         }
         else if(param1 == "btn_logPanel")
         {
            facade.sendNotification("OPEN_RED_LOG");
         }
         else if(param1 == "btn_recharge")
         {
            PlatformManager.getIns().goTopUp();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CMD_GET_REWARD");
         nameList.push("EFFECT_PLAY_COMPLETE");
         nameList.push("UPDATE_RED_DATA");
         nameList.push("CLOSE_MY");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CMD_GET_REWARD":
            case "UPDATE_RED_DATA":
               devLocal_viewer.update();
               break;
            case "EFFECT_PLAY_COMPLETE":
               devLocal_viewer.showAni();
               proxy.getRedGift(param);
               break;
            case "CLOSE_MY":
               removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("RedPacketProxy");
         facade.removeMediator("RED_LOG_MEDIATOR");
         facade.removeMediator("BATCH_MEDIATOR");
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","redPacketTwo");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

