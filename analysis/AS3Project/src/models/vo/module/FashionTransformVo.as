package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class FashionTransformVo extends VoBasic
   {
      
      public var id:int;
      
      public var targetFashionId:int;
      
      public var quality:int;
      
      public var fashionList:String;
      
      public var originalFashionId:int;
      
      public var itemId:String;
      
      public var num:String;
      
      public var part:String;
      
      public var roleConditions:int;
      
      public var itemIds:Array;
      
      public var nums:Array;
      
      public function FashionTransformVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         itemIds = itemId.split(";");
         nums = num.split(";");
         itemIds.unshift(originalFashionId);
         nums.unshift(1);
         itemIds.push(targetFashionId);
         nums.push(1);
      }
   }
}

