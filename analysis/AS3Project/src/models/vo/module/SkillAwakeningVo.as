package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class SkillAwakeningVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var roleConditions:int;
      
      public var awakeningCount:int;
      
      public var skillId:int;
      
      public var resourceId:int;
      
      public var describe:String;
      
      public function SkillAwakeningVo()
      {
         super();
      }
   }
}

