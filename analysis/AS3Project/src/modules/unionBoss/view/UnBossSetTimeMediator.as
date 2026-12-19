package modules.unionBoss.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.RequestVO;
   import modules.union.model.UnionModelManager;
   import modules.unionBoss.model.UnBossManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class UnBossSetTimeMediator extends Mediator
   {
      
      private var _viewer:UnBossSetTimeView;
      
      private var container:Sprite;
      
      public function UnBossSetTimeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new UnBossSetTimeView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_sure").addEventListener("click",onClick);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var warnBar:WarnBar;
         var e:MouseEvent = param1;
         var btn:SimpleButton = e.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               _viewer.removeFromParent();
               break;
            case "btn_sure":
               warnBar = CreateComponent.createWarnBar(_viewer.warnStr);
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarn:Function;
                  return onWarn = function(param1:MoonEvent):void
                  {
                     var _loc2_:String = "scene.leagueBossHandler.setLeagueBossTime";
                     if(UnBossManager.getIns().isNewBoss)
                     {
                        _loc2_ = "scene.leagueBossNewHandler.changeLeagueBossSetting";
                     }
                     var _loc3_:RequestVO = new RequestVO(_loc2_,_viewer.data,backFun);
                     facade.sendNotification("cmdRequestServer",_loc3_);
                  };
               })());
         }
      }
      
      private function backFun(param1:Object) : void
      {
         trace(param1);
         if(UnBossManager.getIns().isNewBoss)
         {
            UnionModelManager.getIns().unionData.everyWeek = param1.leagueEveryWeek;
            UnionModelManager.getIns().unionData.setUnionBossTime();
         }
         else
         {
            UnionModelManager.getIns().unionData.leagueBossTime = param1.leagueBossTime;
         }
         UnionModelManager.getIns().unionData.leagueBossStatus = 0;
         facade.sendNotification("SET_TIME_COMPLETE");
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_UNBOSS_SETTIME"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_UNBOSS_SETTIME" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

