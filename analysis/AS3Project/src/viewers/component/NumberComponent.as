package viewers.component
{
   import com.game.view.component.Component;
   import flash.display.MovieClip;
   
   public class NumberComponent extends Component
   {
      
      protected var _number:int = 0;
      
      protected var _ts:Class;
      
      protected var _items:Vector.<MovieClip>;
      
      protected var _intervel:Number = 0;
      
      public function NumberComponent()
      {
         super();
      }
      
      public function setTextures(param1:Class) : void
      {
         _ts = param1;
      }
      
      override public function initialization() : void
      {
         super.initialization();
         _items = new Vector.<MovieClip>();
      }
      
      public function get number() : int
      {
         return _number;
      }
      
      public function set number(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         _number = param1;
         var _loc3_:Array = _number.toString().split("");
         clear();
         var _loc4_:Number = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = new _ts();
            _loc2_.cacheAsBitmap = true;
            _loc2_.mouseChildren = _loc2_.mouseEnabled = false;
            _loc2_.x = _loc4_;
            _loc2_.gotoAndStop(int(_loc3_[_loc5_]) + 1);
            addChild(_loc2_);
            _items.push(_loc2_);
            _loc4_ += _loc2_.width + _intervel;
            _loc5_++;
         }
      }
      
      protected function clear() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         _loc2_ = 0;
         while(_loc2_ < _items.length)
         {
            _loc1_ = _items[_loc2_];
            this.removeChild(_loc1_);
            _loc2_++;
         }
         _items.splice(0,_items.length);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._ts = null;
         _items = null;
      }
      
      public function get intervel() : Number
      {
         return _intervel;
      }
      
      public function set intervel(param1:Number) : void
      {
         _intervel = param1;
      }
      
      public function fly() : void
      {
      }
   }
}

