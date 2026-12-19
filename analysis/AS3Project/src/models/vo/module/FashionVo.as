package models.vo.module
{
   public class FashionVo extends EquipmentVo
   {
      
      public var suitId:int;
      
      public var renewTime:String;
      
      public var renewYB:String;
      
      public var usefulLife:String;
      
      public var isRenew:int;
      
      public var isSell:int;
      
      public var originalFashionId:Number;
      
      public function FashionVo()
      {
         super();
      }
      
      public function get cloneFashion() : FashionVo
      {
         var _loc1_:FashionVo = new FashionVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

