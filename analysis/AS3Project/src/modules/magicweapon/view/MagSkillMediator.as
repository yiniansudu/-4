package modules.magicweapon.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MagSkillMediator extends Mediator
   {
      
      private var _viewer:MagSkillView;
      
      private var container:Sprite;
      
      private var param:Object;
      
      public function MagSkillMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new MagSkillView();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SKILL"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:String = param1.getName();
         if("OPEN_SKILL" === _loc3_)
         {
            if(_loc2_)
            {
               container.addChild(_viewer);
               _viewer.update();
            }
            else
            {
               _viewer.removeFromParent();
            }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

