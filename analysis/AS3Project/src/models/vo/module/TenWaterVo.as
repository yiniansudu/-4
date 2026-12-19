package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class TenWaterVo extends VoBasic
   {
      
      public var id:int;
      
      public var water:String;
      
      public var num:String;
      
      public function TenWaterVo()
      {
         super();
      }
      
      public function getData() : Array
      {
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc9_:Array = [];
         var _loc2_:Array = water.split(";");
         var _loc3_:Array = num.split(";");
         var _loc5_:int = 0;
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc5_ += int(_loc3_[_loc8_]);
            _loc8_++;
         }
         _loc5_ = 36 - _loc5_;
         _loc2_.unshift(0);
         _loc3_.unshift(_loc5_);
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc4_ = int(_loc3_[_loc8_]);
            _loc7_ = 0;
            while(_loc7_ < _loc4_)
            {
               _loc6_ = {"water":_loc2_[_loc8_]};
               _loc9_.push(_loc6_);
               _loc7_++;
            }
            _loc8_++;
         }
         var _loc1_:Array = [];
         while(_loc9_.length > 0)
         {
            _loc8_ = Math.floor(Math.random() * _loc9_.length);
            _loc1_.push(_loc9_[_loc8_]);
            _loc9_.splice(_loc8_,1);
         }
         return _loc1_;
      }
   }
}

