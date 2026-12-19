package modules.everyDayActive.model
{
   import com.game.utils.VoBasic;
   
   public class EveryDayVo extends VoBasic
   {
      
      public var activePoint:int;
      
      public var dayActivePoint:int;
      
      public var dayRewardHistory:Object;
      
      public var weekRewardHistory:Object;
      
      public var tasks:Object;
      
      public function EveryDayVo()
      {
         super();
      }
   }
}

