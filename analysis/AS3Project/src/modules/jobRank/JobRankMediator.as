package modules.jobRank
{
   import flash.events.MouseEvent;
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.jobRank.model.JobRankProxy;
   import modules.jobRank.view.JobRankListMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class JobRankMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:JobRankModule;
      
      public function JobRankMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as JobRankModule;
         devLocal_viewer.newAddEventListener("event-click",onClick);
         devLocal_viewer.getBtn("btn_close").addEventListener("click",onClose);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("UPDATE_TABBAR",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new JobRankProxy());
         facade.registerMediator(new JobRankListMediator("RANK_LIST_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_MY");
         nameList.push("RANK_UPDATE");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_MY":
               devLocal_viewer.updateMyInfo(param1.getBody());
               break;
            case "RANK_UPDATE":
               devLocal_viewer.updateRole();
         }
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         facade.sendNotification(Const.CLOSE_MODULE);
      }
      
      override public function onRemove() : void
      {
         devLocal_viewer.getBtn("btn_close").removeEventListener("click",onClose);
         facade.removeProxy("JobRankProxy");
         facade.removeMediator("RANK_LIST_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

