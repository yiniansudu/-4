package models.vo.wing
{
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   
   public class WingVo extends EquipmentVo
   {
      
      public var consumeItemId:int;
      
      public var num:int;
      
      public var featherNum:int;
      
      public var facadeId:String;
      
      public var attributeT:String;
      
      public var attributV:String;
      
      public var openT:String;
      
      public var openV:String;
      
      public var wingFacade:int;
      
      public var evolveProp:int;
      
      public var evolvePropNum:int;
      
      public var nextWingId:int;
      
      public var prevWingId:int;
      
      public var taskId:int;
      
      public var facadeIds:Array;
      
      public var attributeTs:Array;
      
      public var attributVs:Array;
      
      public var openTs:Array;
      
      public var openVs:Array;
      
      public function WingVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         facadeIds = facadeId.split(";");
         attributeTs = attributeT.split(";");
         attributVs = attributV.split(";");
         openTs = openT.split(";");
         openVs = openV.split(";");
         resourceId = ItemVoManager.getIns().getWingFacadeVoById(wingFacade).resourceId;
      }
   }
}

