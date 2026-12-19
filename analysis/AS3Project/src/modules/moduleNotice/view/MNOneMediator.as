package modules.moduleNotice.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.moduleNotice.model.MNProxy;
   import modules.moduleNotice.utils.MNConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MNOneMediator extends EventMediator
   {
      
      private var viewer:MNOneView = new MNOneView();
      
      private var proxy:MNProxy;
      
      public function MNOneMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MNProxy") as MNProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         proxy.commit(viewer.param);
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [MNConst.UPDATE_MAIN,"CMD_CLEAR_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case MNConst.UPDATE_MAIN:
               _loc2_ = param1.getBody();
               if(_loc2_)
               {
                  container.addChild(viewer);
                  viewer.setData(_loc2_);
               }
               break;
            case "CMD_CLEAR_DATA":
               viewer.removeFromParent();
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

