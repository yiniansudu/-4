package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class TeacherRewardVo extends VoBasic
   {
      
      public var id:int;
      
      public var level:int;
      
      public var powerMin:int;
      
      public var teacherTime:int;
      
      public var rewardId:int;
      
      public var type:int;
      
      public function TeacherRewardVo()
      {
         super();
      }
   }
}

