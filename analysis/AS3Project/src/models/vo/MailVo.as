package models.vo
{
   import com.game.utils.VoBasic;
   
   public class MailVo extends VoBasic
   {
      
      public var id:String;
      
      public var title:String;
      
      public var sender:String;
      
      public var status:int;
      
      public var content:String;
      
      public var type:String;
      
      public var subType:String;
      
      public var count:String;
      
      public var expireTime:Number;
      
      public var createTime:Number;
      
      public function MailVo()
      {
         super();
      }
      
      public function get subTypes() : Array
      {
         var _loc6_:int = 0;
         var _loc1_:String = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Array = subType.split(";");
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc6_];
            _loc3_ = _loc1_.split(",");
            if(_loc3_.length >= 2)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc1_ = _loc3_[_loc5_];
                  _loc2_.push(_loc1_);
                  _loc5_++;
               }
            }
            else
            {
               _loc2_.push(_loc1_);
            }
            _loc6_++;
         }
         return _loc2_;
      }
      
      public function get counts() : Array
      {
         var _loc6_:int = 0;
         var _loc1_:String = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Array = count.split(";");
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc6_];
            _loc3_ = _loc1_.split(",");
            if(_loc3_.length >= 2)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc1_ = _loc3_[_loc5_];
                  _loc2_.push(_loc1_);
                  _loc5_++;
               }
            }
            else
            {
               _loc2_.push(_loc1_);
            }
            _loc6_++;
         }
         return _loc2_;
      }
   }
}

