package modules.teacherStudent.view
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeacherMediator extends TSMediator
   {
      
      private var hasRequest:Boolean;
      
      private var removeFriendData:Object;
      
      public function TeacherMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new TeacherView();
         _viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         switch(param1.data.type)
         {
            case 10:
               proxy.setChatParivate(param1.data.vo);
               break;
            case 11:
               proxy.setCheckPerson(param1.data.vo);
         }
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
               if(_loc1_.name == "btn_sl")
               {
                  _loc1_.visible = CommonConfig.hasSocial == 1;
               }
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
            case "btn_jcst":
               removeFriendData = {"targetId":view.removeUid};
               proxy.setSecondPassWord(removeFriendData);
               break;
            case "btn_sl":
               proxy.setChatParivate(view.teacherVo);
               break;
            case "btn_learn":
               facade.sendNotification("OPEN_XUEYI");
               break;
            case "btn_djlb":
               facade.sendNotification("OPEN_LEVEL_REWARD");
               break;
            case "btn_ck":
               proxy.setCheckPerson(view.teacherVo);
               break;
            case "btn_sure":
               proxy.setNote(1,view.note);
               break;
            case "btn_xttj":
               facade.sendNotification("OPEN_TJ_TEACHER");
               break;
            case "btn_qwqz":
               Unify.openWebByUrl("https://my.4399.com/forums/mtag-82186");
               break;
            case "btn_bs":
               if(view.downTime == 0)
               {
                  if(view.addUid != 0)
                  {
                     proxy.setApprentice({"targetId":view.addUid});
                     view.setTime();
                  }
                  else
                  {
                     CreateComponent.createAutoWarnBar("玩家UID错误");
                  }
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
         list.push("INIT_INFO");
         list.push("OPEN_TEACHER");
         list.push("scene.socialHandler.removeFriend");
         list.push("scene.socialHandler.getUserShowFigure");
         list.push("scene.socialHandler.apprentice");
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
            case "INIT_INFO":
               if(proxy.brothers.length == 0)
               {
                  setTeacher();
               }
               else
               {
                  view.setBrotherData(proxy.brothers);
               }
               break;
            case "scene.socialHandler.removeFriend":
               if(view.parent)
               {
                  setTeacher();
               }
               break;
            case "scene.socialHandler.getUserShowFigure":
               view.showBody(param1.getBody());
               break;
            case "scene.socialHandler.apprentice":
               view.updateBsNum();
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
         setTeacher();
      }
      
      private function setTeacher() : void
      {
         var _loc1_:Boolean = proxy.hasTeacher;
         if(_loc1_ == true && hasRequest == false)
         {
            hasRequest = true;
            proxy.setTeacherData();
         }
         view.setTeacher(_loc1_);
         view.setData(proxy.accountInfoVo);
         addEvent();
      }
      
      private function get view() : TeacherView
      {
         return TeacherView(_viewer);
      }
      
      override public function onRemove() : void
      {
         removeEvent();
         super.onRemove();
      }
   }
}

