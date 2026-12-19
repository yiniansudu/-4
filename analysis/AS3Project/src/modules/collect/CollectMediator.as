package modules.collect
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.collect.model.CollectProxy;
   import modules.collect.view.CollectAnimationMediator;
   import modules.collect.view.CollectPowerMediator;
   import modules.collect.view.CollectRoleMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CollectMediator extends MediatorBasic
   {
      
      private var _viewer:CollectModule;
      
      private var proxy:CollectProxy;
      
      public function CollectMediator(param1:String = null, param2:Object = null)
      {
         NAME = "CollectMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as CollectModule;
         super.onRegister();
         _viewer.backFunction = backFunction;
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_add").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_ldl").addEventListener("click",onSendMessage);
      }
      
      private function backFunction(param1:Object) : void
      {
         proxy.start(param1);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CollectProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new CollectAnimationMediator("COLLECT_ANIMATION_MEDIATOR",_viewer));
         facade.registerMediator(new CollectPowerMediator("COLLECT_POWER_MEDIATOR",_viewer));
         facade.registerMediator(new CollectRoleMediator("COLLECT_ROLE_MEDIATOR",_viewer));
         facade.sendNotification("OPEN_COLLECT_ROLE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_POWER" === _loc2_)
         {
            _viewer.updatePower();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_POWER",Const.CLOSE_MODULE];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_add":
               facade.sendNotification("OPEN_COLLECT_POWER");
               break;
            case "btn_ldl":
               removeMySelf();
               facade.sendNotification("CMD_CREATE_REFINE");
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_add").removeEventListener("click",onSendMessage);
         facade.removeProxy("CollectProxy");
         facade.removeMediator("COLLECT_ANIMATION_MEDIATOR");
         facade.removeMediator("COLLECT_POWER_MEDIATOR");
         facade.removeMediator("COLLECT_ROLE_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

