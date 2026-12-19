package modules.teacherStudent.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TJTeacherMediator extends TSMediator
   {
      
      public function TJTeacherMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new TJTeacherView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_fyp").addEventListener("click",onClick);
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.setApprentice(param1.data);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
            case "btn_fyp":
               requestData();
         }
      }
      
      override protected function setList() : void
      {
         super.setList();
         list.push("OPEN_TJ_TEACHER");
         list.push("scene.socialHandler.getMasterRecommendList");
         list.push("scene.socialHandler.apprentice");
      }
      
      override public function listNotificationInterests() : Array
      {
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "scene.socialHandler.getMasterRecommendList":
               view.visible = true;
               _loc2_ = {
                  "list":param1.getBody(),
                  "dayNum":proxy.accountInfoVo.apprenticeCnt
               };
               view.setData(_loc2_);
               view.setTime();
               break;
            case "scene.socialHandler.apprentice":
               view.updateBsNum();
         }
      }
      
      private function requestData() : void
      {
         if(view.downTime == 0)
         {
            proxy.setRecommendList();
         }
         else
         {
            CreateComponent.createAutoWarnBar("不要频繁操作");
         }
      }
      
      override protected function setData() : void
      {
         if(view.downTime > 0)
         {
            view.visible = true;
         }
         else
         {
            view.visible = false;
            requestData();
         }
      }
      
      private function get view() : TJTeacherView
      {
         return TJTeacherView(_viewer);
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_fyp").removeEventListener("click",onClick);
         _viewer.newRemoveEventListener("event-click",onSendMessage);
         super.onRemove();
      }
   }
}

