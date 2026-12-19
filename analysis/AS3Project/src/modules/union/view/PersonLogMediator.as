package modules.union.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PersonLogMediator extends Mediator
   {
      
      private var _viewer:PersonLogView;
      
      protected var container:Sprite;
      
      protected var log:Object = {};
      
      protected var targetId:Number;
      
      public function PersonLogMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PersonLogView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PERSON_LOG","CLOSE_MY_UNION_CHILD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_MY_UNION_CHILD":
               _viewer.removeFromParent();
               break;
            case "OPEN_PERSON_LOG":
               container.addChild(_viewer);
               request(param1.getBody());
         }
      }
      
      protected function request(param1:Object) : void
      {
         var _loc2_:RequestProxy = null;
         targetId = param1.uid;
         if(log[targetId])
         {
            update(log[targetId]);
         }
         else
         {
            _loc2_ = new RequestProxy();
            _loc2_.sendMessage("scene.leagueHandler.getLeagueUserLog",getLogBack,param1);
         }
      }
      
      protected function getLogBack(param1:Object) : void
      {
         for(var devKey:* in param1.content)
         {
            var _loc2_:Number = Number(devKey);
            log[_loc2_] = param1.content[_loc2_];
         }
         update(log[targetId]);
      }
      
      protected function update(param1:Object) : void
      {
         _viewer.setData(param1);
      }
      
      override public function onRemove() : void
      {
         if(log)
         {
            log = null;
         }
         super.onRemove();
      }
   }
}

