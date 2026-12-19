package models.configs
{
   import com.game.utils.VoBasic;
   
   public class WantedWeatherConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var monday:int;
      
      public var tuesday:int;
      
      public var wednesday:int;
      
      public var thursday:int;
      
      public var friday:int;
      
      public var saturday:int;
      
      public var sunday:int;
      
      public function WantedWeatherConfigVO()
      {
         super();
      }
   }
}

