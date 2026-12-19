package modules.person
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import modules.MediatorBasic;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PersonMediator extends MediatorBasic
   {
      
      private var _viewer:PersonModule;
      
      public function PersonMediator(param1:String = null, param2:Object = null)
      {
         NAME = "PersonMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as PersonModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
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
      
      private function onSendMessage(param1:Event) : void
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
         _viewer.destroy();
         super.onRemove();
      }
   }
}

