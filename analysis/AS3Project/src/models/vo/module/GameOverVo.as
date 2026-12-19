package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class GameOverVo extends VoBasic
   {
      
      public var id:int;
      
      public var score:int;
      
      public var time:String;
      
      public var status:String;
      
      public var totalScore:String;
      
      public var fuScore:String;
      
      public var xinyuanScore:String;
      
      public var summerSurfingScore:String;
      
      public var pantaoScore:String;
      
      public function GameOverVo()
      {
         super();
      }
   }
}

