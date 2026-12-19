package modules.bodyStrong
{
   import models.constants.Const;
   import models.managers.UserModelManager;
   import modules.MediatorBasic;
   import modules.bodyStrong.model.BodyStrongModelManager;
   import modules.bodyStrong.view.BSDoMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BodyStrongMediator extends MediatorBasic
   {
      
      private var _viewer:BodyStrongModule;
      
      public function BodyStrongMediator(param1:String = null, param2:Object = null)
      {
         NAME = "BodyStrongMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as BodyStrongModule;
         super.onRegister();
         _viewer.backFunction = backFunction;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new BSDoMediator("BS_DO_MEDIATOR",_viewer));
         backRoleChangeFun(UserModelManager.getIns().getCurretPlayerInfo().pNum);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = param1.getName();
         if("UPDATE_BODY" === _loc2_)
         {
            _viewer.update();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_BODY");
      }
      
      override protected function backRoleChangeFun(param1:int) : void
      {
         super.backRoleChangeFun(param1);
         BodyStrongModelManager.getIns().setP1P2(param1);
         _viewer.update();
      }
      
      private function backFunction(param1:String) : void
      {
         switch(param1)
         {
            case "open":
               removeMySelf();
               Unify.openModule("zhouYin",null,true);
               break;
            case "close":
               removeMySelf();
               LocalServerMethod.refreshAllData();
               break;
            default:
               facade.sendNotification("OPEN_BS_DO",param1);
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_lt");
         facade.removeMediator("BS_DO_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

