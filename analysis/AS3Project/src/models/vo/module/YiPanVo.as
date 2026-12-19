package models.vo.module
{
   public class YiPanVo extends EquipmentVo
   {
      
      public var panQuality:Number;
      
      public var fixedAttribut:Number;
      
      public var attributAdd:Number;
      
      public var stonePropType:String;
      
      public var tipsId:int;
      
      public var value:Number;
      
      public var injectValue:Number;
      
      public var showType:String = "易盘";
      
      public var level:int = 0;
      
      public var maxLevel:int = 0;
      
      public function YiPanVo()
      {
         super();
      }
      
      public function get stonePropTypes() : Array
      {
         return stonePropType.split(";");
      }
      
      public function get cloneYiPan() : YiPanVo
      {
         var _loc1_:YiPanVo = new YiPanVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

