package models.managers
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.configs.WantedWeatherConfigVO;
   
   public class WantedWeatherManamger extends Singleton
   {
      
      private var _weathers:Dictionary = new Dictionary();
      
      public function WantedWeatherManamger()
      {
         super();
      }
      
      public static function getIns() : WantedWeatherManamger
      {
         return Singleton.getIns(WantedWeatherManamger);
      }
      
      public function add(param1:WantedWeatherConfigVO) : void
      {
         _weathers[param1.id] = param1;
      }
      
      public function getWeatherInt(param1:Date) : int
      {
         var _loc2_:WantedWeatherConfigVO = null;
         if(param1.hours == 0)
         {
            _loc2_ = WantedWeatherConfigVO(_weathers[24]);
         }
         else
         {
            _loc2_ = WantedWeatherConfigVO(_weathers[param1.hours]);
         }
         var _loc3_:int = -1;
         switch(param1.day)
         {
            case 0:
               _loc3_ = _loc2_.sunday;
               break;
            case 1:
               _loc3_ = _loc2_.monday;
               break;
            case 2:
               _loc3_ = _loc2_.tuesday;
               break;
            case 3:
               _loc3_ = _loc2_.wednesday;
               break;
            case 4:
               _loc3_ = _loc2_.thursday;
               break;
            case 5:
               _loc3_ = _loc2_.friday;
               break;
            case 6:
               _loc3_ = _loc2_.saturday;
         }
         return _loc3_;
      }
   }
}

