package modules.redPacketTwo.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.redPacket.model.RedPacketProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RedPacTwoLogMediator extends EventMediator
   {
      
      private var viewer:RedPacTwoLogView = new RedPacTwoLogView();
      
      private var proxy:RedPacketProxy;
      
      public function RedPacTwoLogMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("RedPacketProxy") as RedPacketProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RED_LOG"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_RED_LOG" === _loc2_)
         {
            container.addChild(viewer);
            viewer.update();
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

