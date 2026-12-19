package modules.union.model
{
   import com.game.utils.VoBasic;
   import models.configs.CommonConfig;
   
   public class UnionPersonVo extends VoBasic
   {
      
      public var devoteSpiritNum:int = 0;
      
      public var devoteGemNum:int = 0;
      
      public var totalContribution:int = 0;
      
      public var storageInfo:Object;
      
      public var isApplyLeagueBoss:int = 0;
      
      public var isCanGetBossReward:int = 0;
      
      public var everyWeek:Object;
      
      public var unionBuffDayNum:int = 0;
      
      public function UnionPersonVo()
      {
         super();
      }
      
      public function get canFreeGetBuff() : Boolean
      {
         return unionBuffDayNum < CommonConfig.unionBuffDayNum;
      }
   }
}

