package modules.sword
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.sword.model.SwordModelManager;
   import modules.sword.model.SwordProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SwordMediator extends MediatorBasic
   {
      
      private var _viewer:SwordModule;
      
      private var proxy:SwordProxy;
      
      private var pNum:int = 1;
      
      public function SwordMediator(param1:String = null, param2:Object = null)
      {
         NAME = "SwordMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as SwordModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btnGo").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new SwordProxy();
         facade.registerProxy(proxy);
      }
      
      private function backFunction(param1:Object) : void
      {
         param1["pNum"] = pNum;
         proxy.request(param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "SWORD_UPDATE":
               _viewer.update();
               break;
            case "CHANGE_ROLE_HEAD":
               pNum = int(param1.getBody());
               _viewer.updatePNum(pNum);
               break;
            case "CMD_ADD_PROP":
               if(_viewer.parent)
               {
                  _viewer.update();
               }
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("SWORD_UPDATE","CHANGE_ROLE_HEAD","CMD_ADD_PROP");
      }
      
      override protected function backRoleChangeFun(param1:int) : void
      {
         super.backRoleChangeFun(param1);
         SwordModelManager.getIns().setP1P2(param1);
         _viewer.update();
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               LocalServerMethod.refreshAllData();
               break;
            case "btnGo":
               removeMySelf();
               Unify.openModule("swordYi");
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_zxjz");
         facade.removeProxy("SwordProxy");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

