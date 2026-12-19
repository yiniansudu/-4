package viewers.container
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import viewers.container.uis.ToolRightBarMediator;
   
   public class TownViewerMediator extends Mediator
   {
      
      public static const NAME:String = "TownViewerMediator";
      
      private var _viewer:TownViewer;
      
      public function TownViewerMediator(param1:Object = null)
      {
         super("TownViewerMediator",param1);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return super.listNotificationInterests();
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
         _viewer = viewComponent as TownViewer;
         facade.registerMediator(new ToolBarViewerMediator(_viewer.toolBar));
         facade.registerMediator(new ToolRightBarMediator(_viewer.toolRightBar));
         facade.registerMediator(new TownMapMediator(_viewer.map));
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
   }
}

