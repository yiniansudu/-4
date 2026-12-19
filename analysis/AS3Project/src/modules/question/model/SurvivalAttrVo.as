package modules.question.model
{
   import com.game.utils.VoBasic;
   
   public class SurvivalAttrVo extends VoBasic
   {
      
      public var id:int;
      
      public var health:int;
      
      public var power:int;
      
      public var wisdom:int;
      
      public var charm:int;
      
      public var luck:int;
      
      public var smart:int;
      
      public var born:String;
      
      public function SurvivalAttrVo()
      {
         super();
      }
   }
}

