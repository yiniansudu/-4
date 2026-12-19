package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class LearnSkillVo extends VoBasic
   {
      
      public var id:int;
      
      public var day:int;
      
      public var type:int;
      
      public var num:int;
      
      public var learnNum:int;
      
      public var buffId:String;
      
      public var probability:String;
      
      public var describe:String;
      
      public var vip:int;
      
      public function LearnSkillVo()
      {
         super();
      }
   }
}

