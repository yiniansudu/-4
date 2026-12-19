package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class SwordLevVo extends VoBasic
   {
      
      public var id:Number;
      
      public var levelMax:Number;
      
      public var activateId:Number;
      
      public var activateNum:Number;
      
      public var promoteId:String;
      
      public var promoteNum:String;
      
      public var randomPromoteId:Number;
      
      public var randomPromoteNum:Number;
      
      public var attributeT:String;
      
      public var attributV:String;
      
      public var exp:Number;
      
      public var addexp:Number;
      
      public var addexpProbability:Number;
      
      public var activtePropTipId:Number;
      
      public var isOpen:Number;
      
      public function SwordLevVo()
      {
         super();
      }
   }
}

