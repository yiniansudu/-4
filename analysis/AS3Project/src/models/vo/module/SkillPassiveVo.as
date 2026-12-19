package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class SkillPassiveVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var attributeType:String;
      
      public var describe:String;
      
      public var ResourcesId:int;
      
      public function SkillPassiveVo()
      {
         super();
      }
   }
}

