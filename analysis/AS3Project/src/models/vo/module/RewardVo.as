package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class RewardVo extends VoBasic
   {
      
      public var id:int;
      
      public var spirit:int;
      
      public var pointTicket:int;
      
      public var exp:int;
      
      public var jjcMoney:int;

      public var petjjcMoney:int;
      
      public var itemId:String;
      
      public var num:String;
      
      public var equipId:String;
      
      public var fashionId:String;
      
      public var soulBeadId:String;
      
      public var describe:String;
      
      public var progress:Number;
      
      public var fishProgress:Number;
      
      public var featherId:String;
      
      public var itemIds:Array;
      
      public var nums:Array;
      
      public var returnScore:int;

      public var baoQuan:int;
      
      public function RewardVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:Array = null;
         var _loc3_:Array = null;
         super.buildFormXML(param1);
         itemIds = [];
         nums = [];
         if(itemId != "-1")
         {
            itemIds = itemId.split(";");
            nums = num.split(";");
         }
         if(equipId != "-1")
         {
            _loc4_ = equipId.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               itemIds.push(_loc4_[_loc6_]);
               nums.push(1);
               _loc6_++;
            }
         }
         if(fashionId != "-1")
         {
            _loc2_ = fashionId.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               itemIds.push(_loc2_[_loc6_]);
               nums.push(1);
               _loc6_++;
            }
         }
         if(featherId != "-1")
         {
            _loc5_ = featherId.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               itemIds.push(_loc5_[_loc6_]);
               nums.push(1);
               _loc6_++;
            }
         }
         if(soulBeadId != "-1")
         {
            _loc3_ = soulBeadId.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               itemIds.push(_loc3_[_loc6_]);
               nums.push(1);
               _loc6_++;
            }
         }
      }
   }
}

