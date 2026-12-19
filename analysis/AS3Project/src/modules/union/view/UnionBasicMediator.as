package modules.union.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnionBasicMediator extends Mediator
   {
      
      protected var _viewer:UnionBasicView;
      
      protected var container:Sprite;
      
      public function UnionBasicMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
      }
      
      override public function onRegister() : void
      {
         _viewer.newAddEventListener("CLOSE_MAIN",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(param1.type == "CLOSE_MAIN")
         {
            facade.sendNotification("CLOSE_MAIN");
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_VIEW" === _loc2_)
         {
            _viewer.removeFromParent();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("CLOSE_MAIN",onSendMessage);
         _viewer.removeFromParent(true);
         _viewer = null;
         container = null;
         super.onRemove();
      }
   }
}

