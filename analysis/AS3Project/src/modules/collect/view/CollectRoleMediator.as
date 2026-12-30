package modules.collect.view
{
   import flash.display.Sprite;
   import models.configs.CommonConfig;
   import modules.collect.model.CollectProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class CollectRoleMediator extends Mediator
   {
      
      private var _viewer:CollectRoleView;
      
      private var container:Sprite;
      
      private var proxy:CollectProxy;
      
      public function CollectRoleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         proxy = facade.removeProxy("CollectProxy") as CollectProxy;
         container = param2 as Sprite;
         _viewer = new CollectRoleView();
         _viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         switch(_loc2_.type)
         {
            case 0:
               createWarnBar(_loc2_);
               break;
            case 1:
               createWarnBar(_loc2_);
               break;
            case 2:
               proxy.over(_loc2_);
         }
      }
      
      private function createWarnBar(param1:Object) : void
      {
         var str:String;
         var gem:int;
         var warnBar:WarnBar;
         var data:Object = param1;
         if(data.type == 0)
         {
            str = data.ticketPrice > 0 ? "停止采集将只获得已完成的材料，未完成部分按每次" +
               data.ticketPrice + "点券退回。确定停止采集吗？" : Unify.tip(189);
         }
         else
         {
            gem = CommonConfig.collectPointTicket * data.num;
            str = data.ticketPrice > 0 ? "本队列已用点券支付，确定立即完成采集吗？" :
               "你确定花费" + gem + "点券立即完成采集？";
         }
         warnBar = CreateComponent.createWarnBar(str);
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarn:Function;
            return onWarn = function(param1:MoonEvent):void
            {
               var _loc2_:Object = {
                  "isSubGem":data.type,
                  "index":data.index
               };
               proxy.over(_loc2_);
            };
         })());
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_COLLECT_ROLE","scene.copyHandler.collectData"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_COLLECT_ROLE":
               container.addChild(_viewer);
               _viewer.initRole();
               proxy.start({
                  "q":1,
                  "index":1
               });
               break;
            case "scene.copyHandler.collectData":
               _viewer.setData(param1.getBody());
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

