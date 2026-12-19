package modules.yuanXiao.view
{
   import flash.display.Sprite;
   import modules.yuanXiao.model.YXRequestProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class YuanXiaoTitleMediator extends Mediator
   {
      
      private var _viewer:YuanXiaoTitleView;
      
      private var container:Sprite;
      
      private var proxy:YXRequestProxy;
      
      public function YuanXiaoTitleMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         proxy = facade.retrieveProxy("PROXY_REQUEST") as YXRequestProxy;
         container = param2 as Sprite;
         _viewer = new YuanXiaoTitleView();
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.commit(param1.data);
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_YX_TITLE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_YX_TITLE" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(proxy.iterator);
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

