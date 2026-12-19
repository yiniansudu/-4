package modules.union.view
{
   import flash.display.Sprite;
   import models.proxys.RequestProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnionLogMediator extends Mediator
   {
      
      private var _viewer:UnionLogView;
      
      protected var container:Sprite;
      
      public function UnionLogMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnionLogView();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_LOG","CLOSE_MY_UNION_CHILD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_MY_UNION_CHILD":
               _viewer.removeFromParent();
               break;
            case "OPEN_LOG":
               container.addChild(_viewer);
               request();
         }
      }
      
      protected function request() : void
      {
         var _loc1_:RequestProxy = new RequestProxy();
         _loc1_.sendMessage("scene.leagueHandler.getLeagueLog",getLogBack,{});
      }
      
      protected function getLogBack(param1:Object) : void
      {
         _viewer.setData(param1);
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

