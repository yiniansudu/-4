package modules.skill
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import models.constants.Const;
   import models.managers.NewGuidManager;
   import modules.MediatorBasic;
   import modules.skill.view.ActiveSkillMediator;
   import modules.skill.view.AwakenMediator;
   import modules.skill.view.FlySkillMediator;
   import modules.skill.view.PassiveSkillMediator;
   import modules.skill.view.SkillKeySetMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SkillMediator extends MediatorBasic
   {
      
      private var _viewer:SkillModule;
      
      public function SkillMediator(param1:String = null, param2:Object = null)
      {
         NAME = "SkillMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as SkillModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.addEventListener("change",onSendMessage);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new ActiveSkillMediator("ACTIVE_SKILL_MEDIATOR",_viewer));
         facade.registerMediator(new PassiveSkillMediator("PASSIVE_SKILL_MEDIATOR",_viewer));
         facade.registerMediator(new FlySkillMediator("FLY_SKILL_MEDIATOR",_viewer));
         facade.registerMediator(new SkillKeySetMediator("SKILL_KEY_SET_MEDIATOR",_viewer));
         facade.registerMediator(new AwakenMediator("AWAKEN_MEDIATOR",_viewer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("REFRESH_SPIRIT" === _loc2_)
         {
            _viewer.updateSpirit();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["REFRESH_SPIRIT"];
      }
      
      private function onSendMessage(param1:Event) : void
      {
         var _loc2_:SimpleButton = null;
         if(param1.type == "change")
         {
            facade.sendNotification("CLOSE_VIEW");
            switch(_viewer.tabBarIndex)
            {
               case 0:
                  facade.sendNotification("OPEN_ACTIVE_SKILL");
                  break;
               case 1:
                  facade.sendNotification("OPEN_PASSIVE_SKILL");
                  NewGuidManager.getIns().next();
                  break;
               case 2:
                  facade.sendNotification("OPEN_FLY_SKILL");
            }
         }
         else
         {
            _loc2_ = param1.currentTarget as SimpleButton;
            var _loc3_:String = _loc2_.name;
            if("btn_close" === _loc3_)
            {
               facade.removeMediator(NAME);
            }
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_jn");
         facade.removeMediator("ACTIVE_SKILL_MEDIATOR");
         facade.removeMediator("PASSIVE_SKILL_MEDIATOR");
         facade.removeMediator("FLY_SKILL_MEDIATOR");
         facade.removeMediator("SKILL_KEY_SET_MEDIATOR");
         facade.removeMediator("AWAKEN_MEDIATOR");
         _viewer.removeEventListener("change",onSendMessage);
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.destroy();
         super.onRemove();
      }
   }
}

