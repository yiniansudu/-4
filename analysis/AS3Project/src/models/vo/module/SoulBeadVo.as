package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class SoulBeadVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var itemType:Number;
      
      public var quality:Number;
      
      public var order:Number;
      
      public var propType:Number;
      
      public var pos:Number;
      
      public var isUse:Number;
      
      public var price:Number;
      
      public var describe:String = "";
      
      public var resourceId:Number;
      
      public var composeId:String;
      
      public var composeNum:String;
      
      public var resolveId:Number;
      
      public var resolveNum:Number;
      
      public var composeSpirit:Number;
      
      public var resolveSpirit:Number;
      
      public var exchangeId:String;
      
      public var attribute:String;
      
      public var attributeT1:Number;
      
      public var buffScene:Number = 0;
      
      public var soulStoneId:Number = 0;
      
      public var soulType:Number = 0;
      
      public var originalSoulBeadId:Number;
      
      public var showType:String = "莲珠";
      
      public function SoulBeadVo()
      {
         super();
      }
      
      public function get cloneSoulBead() : SoulBeadVo
      {
         var _loc1_:SoulBeadVo = new SoulBeadVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
      
      public function isZhu() : Boolean
      {
         return buffScene == 0 && soulStoneId == 0;
      }
   }
}

