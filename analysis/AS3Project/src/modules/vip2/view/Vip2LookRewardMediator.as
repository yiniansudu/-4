package modules.vip2.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Vip2LookRewardMediator extends EventMediator
   {
      
      protected var viewer:Vip2LookRewardView = new Vip2LookRewardView();
      
      public function Vip2LookRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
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
         return ["OPEN_LOOK_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_LOOK_REWARD" === _loc2_)
         {
            container.addChild(viewer);
         }
      }
   }
}

