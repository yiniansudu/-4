package models.vo.horse
{
   import com.game.utils.VoBasic;
   
   public class HorseSkillLevVo extends VoBasic
   {
      
      public var id:String;
      
      public var name:String;
      
      public var level:Number;
      
      public var horseLev:Number;
      
      public var itemId:Number;
      
      public var num:Number;
      
      public var skillPower:Number;
      
      public var isOpen:Number;
      
      public function HorseSkillLevVo()
      {
         super();
      }
   }
}

