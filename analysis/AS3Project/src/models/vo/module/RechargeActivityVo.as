package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class RechargeActivityVo extends VoBasic
   {
      
      public var id:Number;
      
      public var type:Number;
      
      public var name:String;
      
      public var rewardId:Number;
      
      public var activeId:Number;
      
      public var maxNum:Number;
      
      public var extGem:Number;
      
      public function RechargeActivityVo()
      {
         super();
      }
   }
}

