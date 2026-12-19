package modules.swordYi.view
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.swordYi.model.SwordYiProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SwordYiResetMediator extends EventMediator
   {
      
      protected var viewer:SwordYiResetView = new SwordYiResetView();
      
      protected var proxy:SwordYiProxy;
      
      public function SwordYiResetMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("SwordYiProxy") as SwordYiProxy;
         SimpleTextLog.getIns().log("SWORDYI_RESET_MEDIATOR_INIT proxy=" + (proxy != null) + " module=" + param3);
         viewer.newAddEventListener("click",onUpgrade);
      }
      
      protected function onUpgrade(param1:MoonEvent) : void
      {
         SimpleTextLog.getIns().log("SWORDYI_RESET_MEDIATOR_EVENT type=" + param1.dataType + " data=" + describeData(param1.data));
         switch(param1.dataType)
         {
            case "onUpgrade":
               SimpleTextLog.getIns().log("SWORDYI_RESET_MEDIATOR_CALL resetYi");
               proxy.resetYi(param1.data);
               break;
            case "selectOld":
               SimpleTextLog.getIns().log("SWORDYI_RESET_MEDIATOR_CALL selectOld");
               viewer.update();
               viewer.alert(0,"keep-old-ok");
               break;
            case "selectNew":
               SimpleTextLog.getIns().log("SWORDYI_RESET_MEDIATOR_CALL resetYi2");
               proxy.resetYi2(param1.data);
               break;
            default:
               SimpleTextLog.getIns().log("SWORDYI_RESET_MEDIATOR_EVENT_UNKNOWN");
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            this.viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SY_RESET","UPDATE_RESET","UPDATE_RESET_SURE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         SimpleTextLog.getIns().log("SWORDYI_RESET_MEDIATOR_NOTIFICATION name=" + param1.getName() + " body=" + describeData(param1.getBody()));
         switch(param1.getName())
         {
            case "OPEN_SY_RESET":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_RESET":
               viewer.setStep2(param1.getBody());
               break;
            case "UPDATE_RESET_SURE":
               viewer.update();
               viewer.alert(0,"replace-ok");
         }
      }
      
      private function describeData(param1:Object) : String
      {
         var result:String = "";
         var key:String = null;
         if(param1 == null)
         {
            return "null";
         }
         for(key in param1)
         {
            if(result.length > 0)
            {
               result += ",";
            }
            result += key + "=" + param1[key];
         }
         return result.length > 0 ? result : "empty";
      }
   }
}

