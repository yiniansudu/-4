package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class OldPlayerReturnVo extends VoBasic
   {
      
      public var id:Number;
      
      public var offlineTime:Number;
      
      public var activityTime:Number;
      
      public var buffSceneId:String;
      
      public var returnScore:String;
      
      public var rewardId:String;
      
      public var mallId:Number;
      
      public function OldPlayerReturnVo()
      {
         super();
      }
   }
}

