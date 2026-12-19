package modules.midAutumn.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MidRuleMediator extends Mediator
   {
      
      private var _viewer:MidRuleView;
      
      private var container:Sprite;
      
      public function MidRuleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new MidRuleView();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MID_RULE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_MID_RULE" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

