package modules.jobRank.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.jobRank.model.JobRankProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class JobRankListMediator extends EventMediator
   {
      
      protected var viewer:JobRankListView;
      
      protected var proxy:JobRankProxy;
      
      public function JobRankListMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         this.initViewer();
         super(param1,viewer,param3);
         container = param2 as Sprite;
         viewer.newAddEventListener("change",onSendMessage);
         this.initProxy();
      }
      
      protected function initViewer() : void
      {
         viewer = new JobRankListView();
      }
      
      protected function initProxy() : void
      {
         proxy = facade.retrieveProxy("JobRankProxy") as JobRankProxy;
         proxy.getMyInfo({});
         container.addChild(viewer);
         viewer.setTypePage({
            "page":1,
            "type":1
         });
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.getRank(param1.data);
         viewer.stage && viewer.addCover(3);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_TABBAR","RANK_UPDATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         viewer.removeCover();
         switch(param1.getName())
         {
            case "UPDATE_TABBAR":
               viewer.setTypePage({
                  "page":1,
                  "type":param1.getBody()
               });
               break;
            case "RANK_UPDATE":
               viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

