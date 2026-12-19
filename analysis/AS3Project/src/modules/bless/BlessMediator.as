package modules.bless
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.MediatorBasic;
   import modules.bless.view.BlessBuffMediator;
   import modules.bless.view.BlessPropMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BlessMediator extends MediatorBasic
   {
      
      private var _viewer:BlessModule;
      
      public function BlessMediator(param1:String = null, param2:Object = null)
      {
         NAME = "BlessMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as BlessModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
      }
      
      private function backFunction(param1:int) : void
      {
         facade.sendNotification("CLOSE_OTHER");
         if(param1 == 0)
         {
            facade.sendNotification("OPEN_BLESS_BUFF");
         }
         else
         {
            facade.sendNotification("OPEN_BLESS_PROP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new BlessBuffMediator("BLESS_BUFF_MEDIATOR",_viewer));
         facade.registerMediator(new BlessPropMediator("BLESS_PROP_MEDIATOR",_viewer));
         facade.sendNotification("OPEN_BLESS_BUFF");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("BLESS_BUFF_MEDIATOR");
         facade.removeMediator("BLESS_PROP_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

