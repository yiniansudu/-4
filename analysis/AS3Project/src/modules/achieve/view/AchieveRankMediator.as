package modules.achieve.view
{
   import modules.jobRank.model.JobRankProxy;
   import modules.jobRank.view.JobRankListMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class AchieveRankMediator extends JobRankListMediator
   {
      
      public function AchieveRankMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function initViewer() : void
      {
         viewer = new AchieveRankView();
      }
      
      override protected function initProxy() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_ACHIEVE_RANK","RANK_UPDATE","UPDATE_MY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         viewer.removeCover();
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_ACHIEVE_RANK":
               container.addChild(viewer);
               request();
               break;
            case "RANK_UPDATE":
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_MY":
               AchieveRankView(viewer).updateMyInfo(param1.getBody());
         }
      }
      
      protected function request() : void
      {
         if(!proxy)
         {
            proxy = new JobRankProxy();
            proxy.getMyInfo({});
            viewer.setTypePage({
               "page":1,
               "type":-2
            });
         }
      }
   }
}

