package viewers.container
{
   import flash.utils.Dictionary;
   
   public class TuotaBBattleMap extends TuotaABattleMap
   {
      
      public function TuotaBBattleMap()
      {
         super();
      }
      
      override protected function initTypeId() : void
      {
         TypeID = new Dictionary();
         TypeID[1] = 3396;
         TypeID[2] = 3397;
         TypeID[3] = 3396;
         TypeID[4] = 3397;
         TypeID[5] = 3396;
         TypeID[6] = 3397;
         TypeID[7] = 3398;
      }
   }
}

