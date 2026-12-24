package models.vo.wing
{
   import models.vo.module.EquipmentVo;
   
   public class FeatherVo extends EquipmentVo
   {
      
      public var attributeNum:int;
      
      public var attributeDetails:String;

      public var attributeNum2:int;

      public var attributeDetails2:String;
      
      public var washItemId:int;
      
      public var washNum:int;
      
      public var resolveNum:int;
      
      public var advanced:int;
      
      public var soar:String;
      
      public var giveLucky:int;
      
      public var luckyReset:int;
      
      public function FeatherVo()
      {
         super();
      }
      
      public function get cloneFeather() : FeatherVo
      {
         var _loc1_:FeatherVo = new FeatherVo();
         _loc1_.buildFromObject(this.cloneToObject());
         return _loc1_;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         hpMax = mpMax = atk = phyDef = magRes = reduceMagDef = hit = dodge = null;
         critical = toughness = lucky = guardian = reHP = reMP = soar = sprint = null;
         suckBlood = backLash = null;
         super.buildFromObject(param1);
      }
   }
}

