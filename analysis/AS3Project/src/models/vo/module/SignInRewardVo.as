package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class SignInRewardVo extends VoBasic
   {
      
      public var id:int;
      
      public var month:String;
      
      public var rewardId:String;
      
      public var months:Array;
      
      public var rewardIds:Array;
      
      public function SignInRewardVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         months = rewardId.split(";");
         rewardIds = rewardId.split(";");
      }
   }
}

