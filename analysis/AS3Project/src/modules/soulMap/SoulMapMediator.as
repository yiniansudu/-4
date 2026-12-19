package modules.soulMap
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import modules.MediatorBasic;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SoulMapMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:SoulMapModule;
      
      public function SoulMapMediator(param1:String = null, param2:Object = null)
      {
         NAME = "soulMap";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         devLocal_viewer = viewComponent as SoulMapModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
         this.addSimpleteButtonEvent();
         super.onRegister();
         devLocal_viewer.getMc("bg").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.target as SimpleButton;
         if(_loc2_)
         {
            buttonHandler(_loc2_.name);
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc3_:RequestProxy = null;
         var _loc2_:int = 0;
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
         else if(param1 == "btn_soul")
         {
            _loc3_ = new RequestProxy();
            _loc3_.openModule("soul");
         }
         else if(param1.indexOf("fight") != -1)
         {
            _loc2_ = Number(param1.split("_")[1]);
            facade.sendNotification("CMD_CREATE_HARD_COPY",_loc2_);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CLICK_ROLE_HEAD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("CLICK_ROLE_HEAD" === _loc2_)
         {
            facade.sendNotification("CMD_CREATE_BACKPACK");
         }
      }
      
      override public function onRemove() : void
      {
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

