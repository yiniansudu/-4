package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class UnionLowIndexVo extends VoBasic
   {
      
      public var id:int;
      
      public var newUnionDay:int;
      
      public var newUnionMaxLev:int;
      
      public var newUnionIndex:String;
      
      public var newUnionIndexs:Array;
      
      public function UnionLowIndexVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         newUnionIndexs = newUnionIndex.split(";");
      }
   }
}

