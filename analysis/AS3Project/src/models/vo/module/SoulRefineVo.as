package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class SoulRefineVo extends VoBasic
   {
      
      public var id:String;
      
      public var quality:Number;
      
      public var refineLev:Number;
      
      public var refineValue:Number;
      
      public var consumeSpirit:Number;
      
      public var refineItemId:Number;
      
      public var refineExp:Number;
      
      public var refineExpLuckRate:Number;
      
      public var refineExpLuck:Number;
      
      public function SoulRefineVo()
      {
         super();
      }
   }
}

