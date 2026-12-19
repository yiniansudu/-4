package viewers.container
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import modules.ApplicationFacade;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.others.BattleExitGateway;
   
   public class DiYuEnterBattleMap extends BattleMap
   {
      
      private var _top:TopLayerMediator;
      
      private var cartoon:MovieClip;
      
      private var gateWayPos:Array = [new Point(300,364),new Point(868,200),new Point(766,373),new Point(959,534),new Point(324,470),new Point(580,517)];
      
      private var bid:int;
      
      public function DiYuEnterBattleMap()
      {
         super();
      }
      
      override public function showExitGateway(param1:int) : void
      {
         if(isDeleted)
         {
            return;
         }
         this.bid = param1;
         super.showExitGateway(param1);
         var _loc2_:Array = [2008,2009,2011,2012,2010,2023];
         creteExitGateway();
         var _loc3_:BattleExitGateway = _map.getExitBattleGateway1();
         _loc3_.battleId = _loc2_[param1];
         ApplicationFacade.getInstance().sendNotification("nfAllMonsterDie");
      }
      
      override protected function creteExitGateway() : void
      {
         if(_showGateWay)
         {
            return;
         }
         _showGateWay = true;
         _map.getExitBattleGateway(gateWayPos[bid].x - 50,gateWayPos[bid].y - 50);
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
      }
   }
}

