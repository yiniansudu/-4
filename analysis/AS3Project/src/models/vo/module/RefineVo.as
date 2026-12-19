package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class RefineVo extends VoBasic
   {
      
      public var id:int;
      
      public var quality:String;
      
      public var refineValue:String;
      
      public var consumeSpirit:String;
      
      public var inlayMaxNum:int;
      
      public var specialHoleMaxNum:int;
      
      public function RefineVo()
      {
         super();
      }
   }
}

