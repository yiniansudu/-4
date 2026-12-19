package modules.teacherStudent.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SetStudentMediator extends TSMediator
   {
      
      public function SetStudentMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new SetStudentView();
         addEvent();
      }
      
      private function addEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         removeEvent();
         _loc2_ = 0;
         while(_loc2_ < view.curMainPanel.numChildren)
         {
            _loc1_ = view.curMainPanel.getChildAt(_loc2_) as SimpleButton;
            if(_loc1_)
            {
               _loc1_.addEventListener("click",onClick);
            }
            _loc2_++;
         }
      }
      
      private function removeEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         _loc2_ = 0;
         while(_loc2_ < view.curMainPanel.numChildren)
         {
            _loc1_ = view.curMainPanel.getChildAt(_loc2_) as SimpleButton;
            if(_loc1_)
            {
               _loc1_.removeEventListener("click",onClick);
            }
            _loc2_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_tdsh":
               facade.sendNotification("OPEN_SH_STUDENT");
               break;
            case "btn_sure":
               proxy.setNote(0,view.note);
               break;
            case "btn_wyst":
               proxy.setRecommend();
               break;
            case "btn_copy":
               Unify.copyString(view.uid);
               break;
            case "btn_qwqz":
               Unify.openWebByUrl("https://my.4399.com/forums/mtag-82186");
         }
      }
      
      override protected function setList() : void
      {
         super.setList();
         list.push("OPEN_SET_STUDENT");
      }
      
      override public function listNotificationInterests() : Array
      {
         return list;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("" !== _loc2_)
         {
         }
      }
      
      override protected function setData() : void
      {
         view.setData(proxy.accountInfoVo);
      }
      
      private function get view() : SetStudentView
      {
         return SetStudentView(_viewer);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

