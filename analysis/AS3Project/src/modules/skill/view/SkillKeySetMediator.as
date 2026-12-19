package modules.skill.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SkillKeySetMediator extends Mediator
   {
      
      private var _viewer:SkillKeySetView;
      
      private var container:Sprite;
      
      public function SkillKeySetMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new SkillKeySetView();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.newAddEventListener("change",onSendMessage2);
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         _viewer.removeFromParent();
      }
      
      private function onSendMessage2(param1:MoonEvent) : void
      {
         var _loc2_:int = UserModelManager.getIns().getCurretPlayerInfo().pNum;
         var _loc3_:String = _loc2_ + "" + _viewer.professionType;
         facade.sendNotification("CMD_CHANGE_SKILL_KEYCODE",param1.data,_loc3_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SKILL_KEY_SET","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SKILL_KEY_SET":
               _viewer.updateRoleSkill(int(param1.getBody()));
               container.addChild(_viewer);
               break;
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.newRemoveEventListener("change",onSendMessage2);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

