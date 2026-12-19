package modules.backPack.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.proxys.RequestProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SelectYiPanMediator extends Mediator
   {
      
      private var viewer:SelectYiPanView;
      
      private var container:Sprite;
      
      private var proxy:RequestProxy;
      
      public function SelectYiPanMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         viewer = new SelectYiPanView();
         viewer.newAddEventListener("complete",onRenderComplete);
         proxy = new RequestProxy();
      }
      
      protected function onRenderComplete(param1:MoonEvent) : void
      {
         viewer.getBtn("btn_sure").addEventListener("click",onSendMessage);
         viewer.getBtn("btn_cancel").addEventListener("click",onSendMessage);
      }
      
      protected function onSendMessage(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.currentTarget.name;
         if(_loc2_ == "btn_sure")
         {
            if(viewer.selectIndex == "")
            {
               viewer.alert(0,"请选择一项你想要的");
               return;
            }
            proxy.sendMessageSPW("scene.playerHandler.useItem1",backFunction,viewer.param);
         }
         else
         {
            viewer.removeFromParent();
         }
      }
      
      protected function backFunction(param1:Object) : void
      {
         facade.sendNotification("OPEN_BOX_COMPLETE",param1);
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SELECT_YIPAN"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_SELECT_YIPAN" === _loc2_)
         {
            container.addChild(viewer);
            viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         if(viewer)
         {
            if(viewer.getMainPanel())
            {
               viewer.getBtn("btn_sure").removeEventListener("click",onSendMessage);
               viewer.getBtn("btn_cancel").removeEventListener("click",onSendMessage);
            }
            viewer.removeFromParent(true);
            viewer = null;
            container = null;
         }
         super.onRemove();
      }
   }
}

