package models.vo.module
{
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   
   public class SoulVo extends EquipmentVo
   {
      
      public var refineMax:int = 6;
      
      public var pos:String;
      
      public function SoulVo()
      {
         super();
      }
      
      public function get cloneSoul() : SoulVo
      {
         var _loc3_:SoulVo = new SoulVo();
         var _loc1_:Object = this.cloneToObject();
         for(var _loc2_:String in _loc1_)
         {
            if(AttributeValue.isPercent(_loc2_))
            {
               if(Number(_loc1_[_loc2_]) > 0)
               {
                  _loc1_[_loc2_] = Unify.round(Number(_loc1_[_loc2_]) * 1000000) / 1000000;
               }
            }
         }
         _loc3_.buildFromObject(_loc1_);
         return _loc3_;
      }
   }
}

