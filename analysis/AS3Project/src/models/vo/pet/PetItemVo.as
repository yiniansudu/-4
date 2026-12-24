package models.vo.pet
{
   import models.vo.players.ItemVo;
   
   public class PetItemVo extends ItemVo
   {
      
      public var hpQualification:int;
      
      public var atkQualification:int;
      
      public var defQualification:int;
      
      public var capacity:int;
      
      public var bone:int;
      
      public var wakan:int;
      
      public var capacityMin:int;
      
      public var boneMin:int;
      
      public var wakanMin:int;
      
      public var fosterList:Array;
      
      public var fosters:Array;
      
      public var newName:String = "";
      
      public var lock:int = 0;
      
      public function PetItemVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc2_:Array = null;
         entityId = param1.entityId;
         if(entityId.indexOf(";") > 0)
         {
            _loc2_ = entityId.split(";");
            param1.entityId = _loc2_[0];
            newName = _loc2_.length == 2 ? _loc2_[1] : "";
         }
         super.buildFromObject(param1);
         capacityMin = capacity;
         boneMin = bone;
         wakanMin = wakan;
         if(!fosters) fosters = [0,0,0];
         if(!fosterList) fosterList = [0,0,0];
         capacity += fosters[0];
         bone += fosters[1];
         wakan += fosters[2];
      }
      
      public function getFosterByIndex(param1:int) : String
      {
         var _loc2_:int = int(fosters[param1]);
         if(_loc2_ == 0)
         {
            return "";
         }
         return "(+" + _loc2_ + ")";
      }
      
      public function getFosterValue() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < fosters.length)
         {
            _loc1_ += fosters[_loc2_];
            _loc2_++;
         }
         return _loc1_;
      }
   }
}

