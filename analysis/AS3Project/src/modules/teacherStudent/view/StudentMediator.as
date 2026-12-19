package modules.teacherStudent.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class StudentMediator extends TSMediator
   {
      
      private var removeFriendData:Object;
      
      public function StudentMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new StudentView();
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         switch(param1.data.type)
         {
            case 1:
               removeFriendData = param1.data;
               proxy.setSecondPassWord(removeFriendData);
               break;
            case 2:
               view.openChushi(param1.data);
               break;
            case 3:
               proxy.setChatParivate(param1.data.vo);
               break;
            case 4:
               proxy.setChushi(param1.data);
               break;
            case 5:
               switch(param1.data.index)
               {
                  case 10:
                     proxy.setChatParivate(param1.data.vo);
                     break;
                  case 11:
                     proxy.setCheckPerson(param1.data.vo);
               }
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            _viewer.removeFromParent();
         }
      }
      
      override protected function setList() : void
      {
         super.setList();
         list.push("OPEN_STUDENT");
         list.push("scene.socialHandler.removeFriend");
         list.push("scene.socialHandler.getPrenticeLevelGift");
         list.push("NF_SECOND_PASSWORD_COMPLETE");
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
            case "scene.socialHandler.removeFriend":
               if(view.parent)
               {
                  view.update();
               }
               break;
            case "scene.socialHandler.getPrenticeLevelGift":
               if(view.parent)
               {
                  setData();
               }
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               if(param1.getBody() == "PROXY_REQUEST")
               {
                  if(view.parent)
                  {
                     proxy.setRemoveFriend(removeFriendData);
                  }
               }
         }
      }
      
      override protected function setData() : void
      {
         view.setData(proxy.students);
      }
      
      private function get view() : StudentView
      {
         return StudentView(_viewer);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

