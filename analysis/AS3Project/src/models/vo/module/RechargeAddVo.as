package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class RechargeAddVo extends VoBasic
   {
      
      public var id:int;
      
      public var recharge:int;
      
      public var propId:String;
      
      public var num:String;
      
      public var icon:String;
      
      public var featherId:int;
      
      public var itemIds:Array;
      
      public var nums:Array;
      
      public function RechargeAddVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         itemIds = [];
         nums = [];
         itemIds = propId.split(";");
         nums = num.split(";");
         if(featherId > 0)
         {
            itemIds.push(featherId);
            nums.push(1);
         }
      }
   }
}

