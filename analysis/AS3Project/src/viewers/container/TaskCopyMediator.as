package viewers.container
{
   import models.constants.Const;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class TaskCopyMediator extends Mediator
   {
      
      public static const NAME:String = "TaskCopyMediator";
      
      private var _viewer:TaskCopyViewer;
      
      public function TaskCopyMediator(param1:Object = null)
      {
         super("TaskCopyMediator",param1);
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _viewer = viewComponent as TaskCopyViewer;
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfAllMonsterDie",Const.NF_UPDATE_TASK_COPY,"REFRESH_TASK_COPY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "nfAllMonsterDie":
               _viewer.passGame();
               break;
            case Const.NF_UPDATE_TASK_COPY:
               _viewer.killMonster(param1.getBody());
               break;
            case "REFRESH_TASK_COPY":
               _viewer.update();
         }
      }
   }
}

