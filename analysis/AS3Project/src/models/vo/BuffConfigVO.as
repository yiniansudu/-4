package models.vo
{
   import com.game.utils.VoBasic;
   import flash.geom.Point;
   
   public class BuffConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var type:int;
      
      public var name:String;
      
      public var time:int;
      
      public var isDebuff:int;
      
      public var interval:int;
      
      public var resourcesId:int;
      
      public var attributeT:String;
      
      public var attributeV1:Number;
      
      public var attributeV3:Number;
      
      public var attributeV2:Number;
      
      public var attributeV2Old:Number;
      
      public var describe:String;
      
      public var target:int;
      
      public var stackMax:int;
      
      public var offset:Point;
      
      public var changeType:int;
      
      public var range:Point;
      
      public var sceneBuffId:int;
      
      public var triggerNum:int;
      
      public var toward:int = 0;
      
      public var effectDirection:int = 0;
      
      public var group:int = 0;
      
      public var inherit:int;
      
      public var cd:int;
      
      public var pool:Boolean;
      
      public var orderDisplay:int;
      
      public var startNoCd:int;
      
      public function BuffConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         this.attributeV2Old = this.attributeV2;
      }
      
      public function setAttributeV2(param1:Number) : void
      {
         switch(attributeT)
         {
            case "atk":
               attributeV2 = Math.ceil(param1);
               break;
            case "reHP":
               attributeV2 = Math.ceil(param1);
               break;
            case "reMP":
               attributeV2 = Math.ceil(param1);
               break;
            default:
               attributeV2 = param1;
         }
         attributeV2Old = attributeV2;
      }
      
      public function clone() : BuffConfigVO
      {
         var _loc1_:BuffConfigVO = new BuffConfigVO();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
   }
}

