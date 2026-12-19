package modules.teacherStudent.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SHStudentMediator extends TSMediator
   {
      
      public function SHStudentMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new SHStudentView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_qbjj").addEventListener("click",onClick);
         _viewer.getBtn("btn_sx").addEventListener("click",onClick);
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.setApprenticeRequest(param1.data);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
            case "btn_qbjj":
               proxy.setApprenticeRequest({
                  "targetId":0,
                  "isAgree":false
               });
               break;
            case "btn_sx":
               if(view.downTime == 0)
               {
                  proxy.setSocial();
               }
               else
               {
                  CreateComponent.createAutoWarnBar("不要频繁操作");
               }
         }
      }
      
      override protected function setList() : void
      {
         super.setList();
         list.push("OPEN_SH_STUDENT");
         list.push("scene.socialHandler.processApprenticeRequest");
         list.push("INIT_INFO");
      }
      
      override public function listNotificationInterests() : Array
      {
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "scene.socialHandler.processApprenticeRequest":
               view.update();
               break;
            case "INIT_INFO":
               view.setTime();
               setData();
         }
      }
      
      override protected function setData() : void
      {
         view.setData(proxy.requests);
      }
      
      private function get view() : SHStudentView
      {
         return SHStudentView(_viewer);
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         super.onRemove();
      }
   }
}

