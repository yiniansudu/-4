package modules.integralActivity.view
{
   import flash.display.Sprite;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class IntegralFightMediator extends Mediator
   {
      
      private var _viewer:IntegralFightView;
      
      private var container:Sprite;
      
      private var data:Object;
      
      public function IntegralFightMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new IntegralFightView();
         _viewer.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = null;
         data = param1.data;
         if(data.type == 1)
         {
            _loc2_ = CreateComponent.createWarnBar("你确定花费" + _viewer.pointTicket + "点券挑战GM威廉吗？");
            _loc2_.newAddEventListener("sure",onWarnBar);
         }
         else if(data.type == 0)
         {
            facade.sendNotification("cmdCreateBattle",data.id);
            facade.sendNotification("CLOSE_MAIN");
         }
      }
      
      private function onWarnBar(param1:MoonEvent) : void
      {
         if(UserModelManager.getIns().getCurretPlayerInfo().pointTicket < _viewer.pointTicket)
         {
            CreateComponent.createAutoWarnBar("点券不足");
            return;
         }
         var _loc3_:WarnBar = param1.currentTarget as WarnBar;
         _loc3_.newRemoveEventListener("sure",onWarnBar);
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(data.id);
         _loc2_.dailyCount = _loc2_.dailyCountMax - 1;
         facade.sendNotification("cmdCreateBattle",_loc2_.id,"-1");
         facade.sendNotification("CLOSE_MAIN");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_INTEGRAL_FIGHT",undefined,"CLOSE_OTHER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_INTEGRAL_FIGHT":
               container.addChild(_viewer);
               break;
            case "CLOSE_OTHER":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

