package modules.dragonBoat.model
{
   import com.game.utils.Singleton;
   
   public class DragonBoatManager extends Singleton
   {
      
      public var myDevote:int = 0;
      
      public var reward:Array = [];
      
      public var times:int = 0;
      
      public var totalDistance:int = 0;
      
      public function DragonBoatManager()
      {
         super();
      }
      
      public static function getIns() : DragonBoatManager
      {
         return Singleton.getIns(DragonBoatManager);
      }
      
      public function updateData(param1:Object) : void
      {
         myDevote = param1.dragonBoat.myDevote;
         reward = param1.dragonBoat.reward;
         times = param1.dragonBoat.times;
         totalDistance = param1.totalDistance;
      }
   }
}

