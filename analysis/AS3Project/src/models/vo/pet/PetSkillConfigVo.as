package models.vo.pet
{
   import com.game.utils.VoBasic;
   
   public class PetSkillConfigVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var startLevel:int;
      
      public var weight:int;
      
      public function PetSkillConfigVo()
      {
         super();
      }
   }
}

