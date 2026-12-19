package modules.integralActivity.view
{
   import flash.display.Sprite;
   import models.vo.RequestVO;
   import modules.integralActivity.model.IntegralModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class IntegralGetMediator extends Mediator
   {
      
      private var _viewer:IntegralGetView;
      
      private var container:Sprite;
      
      public function IntegralGetMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new IntegralGetView();
         _viewer.newAddEventListener("GET",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestVO = new RequestVO("scene.playerThirdHandler.integralGet",{"id":param1.data},dataBackFun);
         facade.sendNotification("cmdRequestServer",_loc2_);
      }
      
      private function dataBackFun(param1:Object) : void
      {
         trace(param1);
         IntegralModelManager.getIns().setData(param1);
         facade.sendNotification("UPDATE");
         CreateComponent.createAutoWarnBar("领取成功");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_INTEGRAL_GET","CLOSE_OTHER","UPDATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_INTEGRAL_GET":
               container.addChild(_viewer);
               break;
            case "CLOSE_OTHER":
               if(container.contains(_viewer))
               {
                  container.removeChild(_viewer);
               }
            case "UPDATE":
               if(_viewer.parent)
               {
                  _viewer.update();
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

