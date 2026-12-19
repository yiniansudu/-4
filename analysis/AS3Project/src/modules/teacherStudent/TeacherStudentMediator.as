package modules.teacherStudent
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.teacherStudent.model.TSRequestProxy;
   import modules.teacherStudent.view.LevelRewardMediator;
   import modules.teacherStudent.view.SHStudentMediator;
   import modules.teacherStudent.view.SetStudentMediator;
   import modules.teacherStudent.view.StudentMediator;
   import modules.teacherStudent.view.TJTeacherMediator;
   import modules.teacherStudent.view.TeacherMediator;
   import modules.teacherStudent.view.XueyiMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeacherStudentMediator extends MediatorBasic
   {
      
      private var _viewer:TeacherStudentModule;
      
      private var proxy:TSRequestProxy;
      
      public function TeacherStudentMediator(param1:String = null, param2:Object = null)
      {
         NAME = "TeacherStudentMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as TeacherStudentModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.backFunction = backFunction;
         _viewer.alpha = 0;
      }
      
      private function backFunction(param1:Object) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(int(param1))
         {
            case 0:
               facade.sendNotification("OPEN_TEACHER");
               break;
            case 1:
               facade.sendNotification("OPEN_STUDENT");
               break;
            case 2:
               facade.sendNotification("OPEN_SET_STUDENT");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TSRequestProxy("PROXY_REQUEST");
         facade.registerProxy(proxy);
         facade.registerMediator(new TeacherMediator("TEACHER_MEDIATOR",_viewer));
         facade.registerMediator(new TJTeacherMediator("TJ_TEACHER_MEDIATOR",_viewer));
         facade.registerMediator(new StudentMediator("STUDENT_MEDIATOR",_viewer));
         facade.registerMediator(new SHStudentMediator("SH_STUDENT_MEDIATOR",_viewer));
         facade.registerMediator(new SetStudentMediator("SET_STUDENT_MEDIATOR",_viewer));
         facade.registerMediator(new LevelRewardMediator("LEVEL_REWARD_MEDIATOR",_viewer));
         facade.registerMediator(new XueyiMediator("XUEYI_MEDIATOR",_viewer));
         proxy.setSocial();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "INIT_INFO":
               _viewer.alpha = 1;
               setMyStudentBtn();
               break;
            case "scene.socialHandler.processApprenticeRequest":
               setMyStudentBtn();
               break;
            case Const.UPDATE_TEACHER_STUDENT:
               proxy.setSocial();
               break;
            case Const.CLOSE_MODULE:
               removeMySelf();
         }
      }
      
      private function setMyStudentBtn() : void
      {
         if(proxy.students.length > 0)
         {
            view.setMyStudentBoo(true);
         }
         else
         {
            view.setMyStudentBoo(false);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["INIT_INFO","scene.socialHandler.processApprenticeRequest",Const.UPDATE_TEACHER_STUDENT,Const.CLOSE_MODULE];
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         var _loc3_:String = _loc2_.name;
         if("btn_close" === _loc3_)
         {
            removeMySelf();
         }
      }
      
      private function get view() : TeacherStudentModule
      {
         return _viewer;
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PROXY_REQUEST");
         facade.removeMediator("TEACHER_MEDIATOR");
         facade.removeMediator("TJ_TEACHER_MEDIATOR");
         facade.removeMediator("STUDENT_MEDIATOR");
         facade.removeMediator("SH_STUDENT_MEDIATOR");
         facade.removeMediator("SET_STUDENT_MEDIATOR");
         facade.removeMediator("LEVEL_REWARD_MEDIATOR");
         facade.removeMediator("XUEYI_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

