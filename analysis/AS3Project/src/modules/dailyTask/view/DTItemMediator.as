package modules.dailyTask.view
{
   import flash.display.Sprite;
   import models.vo.module.DailyTaskVo;
   import modules.EventMediator;
   import modules.dailyTask.model.DailyTaskProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DTItemMediator extends EventMediator
   {
      
      private var viewer:DTItemView = new DTItemView();
      
      private var proxy:DailyTaskProxy;
      
      public function DTItemMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("DailyTaskProxy") as DailyTaskProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data.page);
         var _loc3_:DailyTaskVo = param1.data.vo;
         proxy.getReward({"id":_loc3_.id});
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ITEM","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_ITEM":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               viewer.setData();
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

