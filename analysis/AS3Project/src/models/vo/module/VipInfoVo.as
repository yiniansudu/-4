package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class VipInfoVo extends VoBasic
   {
      
      public var secretStallNum:int;
      
      public var magicEquipNum:int;
      
      public var blackMarketNum:int;
      
      public var blackMarketFreeResetCnt:int = 0;
      
      public function VipInfoVo()
      {
         super();
      }
   }
}

