package viewers.container
{
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   
   public class TongMingTieSuoBattleMap extends BattleMap
   {
      
      public function TongMingTieSuoBattleMap()
      {
         super();
      }
      
      override public function resetPlayerPos(param1:UserVO) : void
      {
         super.resetPlayerPos(param1);
         var _loc2_:int = BattleModelManager.getIns().nowScreen;
         if(param1.x >= BattleModelManager.getIns().viewPort.x + 940 - 50)
         {
            param1.x = BattleModelManager.getIns().viewPort.x + 940 - 50;
         }
         else if(param1.x < BattleModelManager.getIns().viewPort.x + 50)
         {
            param1.x = BattleModelManager.getIns().viewPort.x + 50;
         }
      }
   }
}

