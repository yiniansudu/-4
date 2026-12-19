package modules.utils
{
   import flash.display.MovieClip;
   import viewers.component.NumberComponent;
   
   public class NumberCom extends NumberComponent
   {
      
      public var isCenter:Boolean = false;
      
      public var digit:int = 1;
      
      protected var _size:Number = 1;
      
      public function NumberCom()
      {
         super();
      }
      
      public function set size(param1:Number) : void
      {
         _size = param1;
      }
      
      override public function set number(param1:int) : void
      {
         var _loc2_:MovieClip = null;
         var _loc6_:int = 0;
         _number = param1 < 0 ? 0 : param1;
         var _loc3_:Array = _number.toString().split("");
         clear();
         var _loc5_:Number = 0;
         var _loc4_:int = int(_loc3_.length);
         if(isCenter == true)
         {
            _loc2_ = new _ts();
            _loc2_.scaleX = _loc2_.scaleY = _size;
            _loc5_ = -(_loc4_ - 1) * _loc2_.width / 2;
            _loc2_ = null;
         }
         if(digit > _loc3_.length)
         {
            _loc6_ = 1;
            while(_loc6_ < digit)
            {
               _loc3_.unshift(0);
               _loc6_++;
            }
         }
         _loc4_ = int(_loc3_.length);
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc2_ = new _ts();
            _loc2_.scaleX = _loc2_.scaleY = _size;
            _loc2_.x = _loc5_;
            _loc2_.gotoAndStop(int(_loc3_[_loc6_]) + 1);
            addChild(_loc2_);
            _items.push(_loc2_);
            _loc5_ += _loc2_.width + _intervel;
            _loc6_++;
         }
      }
   }
}

