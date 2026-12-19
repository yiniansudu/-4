package modules.swordYi
{
   import models.managers.ClickRoleHead;
   import modules.BasicMediator;
   import modules.swordYi.model.SwordYiProxy;
   import modules.swordYi.view.SwordYiResetMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SwordYiMediator extends BasicMediator
   {
      
      private var devLocal_viewer:SwordYiModule;
      
      private var proxy:SwordYiProxy;
      
      private var param:Object;
      
      public function SwordYiMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as SwordYiModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_SY_RESET",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new SwordYiProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new SwordYiResetMediator("SY_RESET",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            removeMySelf();
            return;
         }
         if(param1 == "btnGo")
         {
            removeMySelf();
            proxy.openModule("sword");
            return;
         }
         if(devLocal_viewer.currVo == null)
         {
            return;
         }
         var _loc2_:int = ClickRoleHead.pNum;
         var _loc4_:int = devLocal_viewer.currVo.id;
         var _loc3_:Object = {
            "swordShiId":_loc4_,
            "pNum":_loc2_
         };
         devLocal_viewer.addCover(0.5);
         switch(param1)
         {
            case "btnUpgrade":
            case "btnActivity":
               proxy.updageShi(_loc3_);
               break;
            case "btnUpgrade2":
               if(devLocal_viewer.isCanUpgrade == 0)
               {
                  devLocal_viewer.alert(0,"请先升级剑势");
                  return;
               }
               proxy.updageYi(_loc3_);
               break;
            case "btnPutDown":
            case "btnPutOn":
               proxy.equipShi(_loc3_);
               break;
            case "btnReset":
               facade.sendNotification("OPEN_SY_RESET");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_REWARD");
         nameList.push("UPDATE_SWORD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_REWARD":
            case "UPDATE_SWORD":
               devLocal_viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("SwordYiProxy");
         facade.removeMediator("SY_RESET");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

