package viewers.entitys.prefabs
{
   import com.game.net.AssetItem;
   import controllers.team2.TeamHorseModelManager;
   
   public class FengYingGateWayEntity extends Item
   {
      
      public function FengYingGateWayEntity()
      {
         super();
      }
      
      override protected function onNormalLoadedAfter(param1:AssetItem) : void
      {
         super.onNormalLoadedAfter(param1);
         var _loc2_:int = int(TeamHorseModelManager.getIns().getProgress()[0]);
         GotoPlay("idle" + _loc2_);
      }
   }
}

