package modules.zhouYin.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.zhouYin.model.ZhouYinProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ZYUpgradeMediator extends EventMediator
   {
      
      protected var viewer:ZYUpgradeView = new ZYUpgradeView();
      
      protected var proxy:ZhouYinProxy;
      
      public function ZYUpgradeMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("ZhouYinProxy") as ZhouYinProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else
         {
            proxy.active(viewer.param);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ZY_UPGRADE","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_ZY_UPGRADE":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ITEM":
               viewer.removeFromParent();
         }
      }
   }
}

