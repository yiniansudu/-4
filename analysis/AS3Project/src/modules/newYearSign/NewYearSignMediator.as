package modules.newYearSign
{
   import models.constants.Const;
   import models.vo.module.ItemVoManager;
   import modules.MediatorBasic;
   import modules.newYearSign.view.NewYearMediator;
   import modules.newYearSign.view.QingMingMediator;
   import modules.newYearSign.view.WuYiMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NewYearSignMediator extends MediatorBasic
   {
      
      private var _viewer:NewYearSignModule;
      
      public function NewYearSignMediator(param1:String = null, param2:Object = null)
      {
         NAME = "NewYearSignMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as NewYearSignModule;
         super.onRegister();
      }
      
      override protected function initStartupCommand() : void
      {
         var _loc1_:String = ItemVoManager.getIns().chunjieVo.name;
         if(_loc1_ == "wuYi")
         {
            facade.registerMediator(new WuYiMediator("WUYI_MEDIATOR",_viewer));
            facade.sendNotification("OPEN_WUYI");
         }
         else if(_loc1_ == "newYear")
         {
            facade.registerMediator(new NewYearMediator("NEWYEAR_MEDIATOR",_viewer));
            facade.sendNotification("OPEN_NEWYEAR");
         }
         else if(_loc1_ == "qingMing")
         {
            facade.registerMediator(new QingMingMediator("QINGMING_MEDIATOR",_viewer));
            facade.sendNotification("OPEN_QINGMING");
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case Const.CLOSE_MODULE:
            case "CMD_CODE_ERROR":
               break;
            default:
               return;
         }
         removeMySelf();
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","btn_xcbn");
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.CLOSE_MODULE,"CMD_CODE_ERROR"];
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("NEWYEAR_MEDIATOR");
         facade.removeMediator("WUYI_MEDIATOR");
         facade.removeMediator("QINGMING_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

