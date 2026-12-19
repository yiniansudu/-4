package viewers.container.uis
{
   import models.configs.ShipEquConfigVO;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class SearWarViewerMediator extends Mediator
   {
      
      public static const NAME:String = "SearWarViewerMediator";
      
      public function SearWarViewerMediator(param1:Object)
      {
         super("SearWarViewerMediator",param1);
      }
      
      public function getview() : SearWarViewer
      {
         return getViewComponent() as SearWarViewer;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "nfPlayerInfoChange":
               getview().update();
               break;
            case "nfAddShipEqu":
               getview().addPart(param1.getBody() as ShipEquConfigVO);
               getview().updateHpmax();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["nfPlayerInfoChange","nfAddShipEqu"];
      }
      
      override public function onRegister() : void
      {
         var _loc2_:ShipEquConfigVO = null;
         super.onRegister();
         for each(var _loc1_:int in UserModelManager.getIns().getShip(1).pickEqu)
         {
            _loc2_ = ItemVoManager.getIns().getShipEquById(_loc1_);
            getview().addPart(_loc2_);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         getViewComponent().destroy();
      }
   }
}

