package modules.utils.prop
{
   import modules.basic.BasicSprite;
   
   public class PropMessage extends BasicSprite
   {
      
      protected var _propBodys:Vector.<PropBody> = new Vector.<PropBody>();
      
      protected var _array:Array = [];
      
      protected var xDis:Number;
      
      public function PropMessage(param1:Class = null, param2:int = 1, param3:int = 0, param4:Number = 0, param5:Number = 0)
      {
         var _loc6_:PropBody = null;
         var _loc7_:int = 0;
         super();
         this.xDis = param4;
         if(param1 != null)
         {
            _loc7_ = 0;
            while(_loc7_ < param2)
            {
               _loc6_ = new PropBody(new param1());
               _loc6_.pos = _loc7_;
               this.addChild(_loc6_);
               _loc6_.x = int(_loc7_ % param3) * (param4 + _loc6_.width);
               _loc6_.y = int(_loc7_ / param3) * (param5 + _loc6_.height);
               _propBodys.push(_loc6_);
               _array.push(_loc6_);
               _loc7_++;
            }
         }
      }
      
      public function get propBodys() : Vector.<PropBody>
      {
         return _propBodys;
      }
      
      public function get array() : Array
      {
         return _array;
      }
      
      public function propVisible(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _propBodys.length)
         {
            _propBodys[_loc2_].visible = param1;
            _loc2_++;
         }
      }
      
      public function setCenterRank(param1:int) : void
      {
         var _loc2_:PropBody = null;
         var _loc4_:int = 0;
         var _loc3_:Number = NaN;
         _loc4_ = param1;
         while(_loc4_ < propBodys.length)
         {
            propBodys[_loc4_].visible = false;
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc2_ = propBodys[_loc4_];
            _loc2_.x = int(_loc4_ % param1) * (xDis + _loc2_.width);
            _loc2_.visible = true;
            _loc4_++;
         }
         _loc3_ = (_loc2_.x + _loc2_.width) / 2;
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc2_ = propBodys[_loc4_];
            _loc2_.x -= _loc3_;
            _loc4_++;
         }
      }
      
      public function removePropAll() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _propBodys.length)
         {
            _propBodys[_loc1_].removeProp();
            _loc1_++;
         }
      }
      
      public function get hasEmpty() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _propBodys.length)
         {
            if(_propBodys[_loc2_].hasProp)
            {
               _loc1_++;
            }
            _loc2_++;
         }
         return _loc1_ < _propBodys.length;
      }
      
      public function get nextEmpty() : PropBody
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _propBodys.length)
         {
            if(!_propBodys[_loc1_].hasProp)
            {
               return _propBodys[_loc1_];
            }
            _loc1_++;
         }
         return null;
      }
      
      override public function dispose() : void
      {
         if(_propBodys)
         {
            for each(var _loc1_:PropBody in _propBodys)
            {
               _loc1_.removeFromParent(true);
               _loc1_ = null;
            }
            _propBodys.length = 0;
            _propBodys = null;
         }
      }
   }
}

