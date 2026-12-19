package modules.warehouse.utils
{
   import models.managers.RecordNewManager;
   
   public class WarehouseConst
   {
      
      public static const OPEN_GRID_MEDIATOR:String = "OPEN_GRID_MEDIATOR";
      
      public static const OPEN_OPEN_GRID:String = "OPEN_OPEN_GRID";
      
      public static const UPDATE_GRID:String = "UPDATE_GRID";
      
      public function WarehouseConst()
      {
         super();
      }
      
      public static function get rewardStatus() : int
      {
         var _loc2_:Object = RecordNewManager.getIns().itemWareHouseMigrate;
         var _loc1_:int = 0;
         if(_loc2_ && _loc2_.newPackNum > 0)
         {
            _loc1_ = _loc2_.migrated == 0 ? 1 : 2;
         }
         return _loc1_;
      }
   }
}

