package modules.recharge
{
   import models.constants.Const;
   import models.vo.module.ItemVoManager;
   import modules.MediatorBasic;
   import modules.recharge.view.RecShowPropMediator;
   import modules.recharge.view.RechargeFirstMediator;
   import modules.recharge.view.RechargeSelectMediator;
   import modules.recharge.view.RechargeTotal5Mediator;
   import modules.recharge.view.RechargeTotal6Mediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RechargeMediator extends MediatorBasic
   {
      
      private var _viewer:RechargeModule;
      
      public var index:int = 0;
      
      public function RechargeMediator(param1:String = null, param2:Object = null)
      {
         NAME = "RechargeMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as RechargeModule;
         super.onRegister();
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new RechargeFirstMediator("FIRST_MEDIATOR",_viewer));
         facade.registerMediator(new RechargeTotal5Mediator("TOTAL_5_MEDIATOR",_viewer));
         facade.registerMediator(new RechargeTotal6Mediator("TOTAL_6_MEDIATOR",_viewer));
         facade.registerMediator(new RechargeSelectMediator("SELECT_MEDIATOR",_viewer));
         facade.registerMediator(new RecShowPropMediator("SHOW_PROP_MEDIATOR",_viewer));
         init(index);
      }
      
      protected function init(param1:int) : void
      {
         if(param1 == 1)
         {
            facade.sendNotification("OPEN_FIRST");
         }
         else if(param1 == 2)
         {
            facade.sendNotification("OPEN_FEEDBACK");
         }
         else if(param1 == 3)
         {
            facade.sendNotification("OPEN_FEEDBACK_2");
         }
         else if(param1 == 4)
         {
            facade.sendNotification("OPEN_FEEDBACK_3");
         }
         else if(param1 == 5)
         {
            if(ItemVoManager.getIns().rechargeAddVos.length == 6)
            {
               facade.sendNotification("OPEN_TOTAL_5");
            }
            else
            {
               facade.sendNotification("OPEN_TOTAL_6");
            }
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if(Const.CLOSE_MODULE === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.CLOSE_MODULE];
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("FIRST_MEDIATOR");
         facade.removeMediator("TOTAL_5_MEDIATOR");
         facade.removeMediator("TOTAL_6_MEDIATOR");
         facade.removeMediator("SELECT_MEDIATOR");
         facade.removeMediator("SHOW_PROP_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

