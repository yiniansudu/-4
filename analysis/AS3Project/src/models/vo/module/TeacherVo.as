package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class TeacherVo extends VoBasic
   {
      
      public var id:int;
      
      public var selectTeacherDayNum:int;
      
      public var studentNum:int;
      
      public var studentAllNum:int;
      
      public var teacherTime:int;
      
      public var rewardLevel:int;
      
      public function TeacherVo()
      {
         super();
      }
   }
}

