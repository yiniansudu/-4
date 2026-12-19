package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class DailyTaskSignInVo extends VoBasic
   {
      
      public var id:Number;
      
      public var type:String;
      
      public var count:Vector.<String>;
      
      public var subType:Vector.<String>;
      
      public function DailyTaskSignInVo()
      {
         super();
      }
   }
}

