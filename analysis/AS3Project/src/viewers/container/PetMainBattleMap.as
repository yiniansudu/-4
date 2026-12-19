package viewers.container
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import modules.ApplicationFacade;
   import viewers.container.layers.TopLayerMediator;
   import viewers.container.uis.PetInTrainMainViewer;
   import viewers.container.uis.PetInTrainMainViewerMediator;
   
   public class PetMainBattleMap extends BattleMap
   {
      
      public function PetMainBattleMap()
      {
         super();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         createUI();
      }
      
      protected function createUI() : void
      {
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         var _loc2_:PetInTrainMainViewer = new PetInTrainMainViewer();
         tipsprite.addChild(_loc2_);
         ApplicationFacade.getInstance().registerMediator(new PetInTrainMainViewerMediator(_loc2_));
      }
      
      protected function onBuzClick(param1:MouseEvent) : void
      {
      }
      
      override public function destroy() : void
      {
         ApplicationFacade.getInstance().removeMediator("PetInTrainMainViewerMediator");
         super.destroy();
      }
   }
}

