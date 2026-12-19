package models
{
   public class ProtectedData
   {
      
      private var _random:int;
      
      private var _o:Object;
      
      private var _pname:Array;
      
      public function ProtectedData()
      {
         super();
         _random = Math.random() * 1001;
         _o = {};
      }
      
      public function get pname() : Array
      {
         return _pname;
      }
      
      public function build(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         _pname = ["atk","hpMax","hp","mpMax","mp","phyDef","magRes","reduceMagDef","dodge","critical","toughness","lucky","guardian","reHP","reMP"];
         _loc3_ = 0;
         while(_loc3_ < pname.length)
         {
            _loc2_ = pname[_loc3_];
            this._o[_loc2_] = param1[_loc2_] + _random;
            _loc3_++;
         }
      }
      
      public function updateV(param1:String, param2:Number) : void
      {
         var _loc3_:String = param1;
         var _loc4_:Number = this._o[_loc3_] + param2;
         this._o[_loc3_] = _loc4_;
      }
      
      public function getValue(param1:String) : Number
      {
         return this._o[param1] - _random;
      }
      
      public function setValue(param1:String, param2:Number) : void
      {
         this._o[param1] = param2 + _random;
      }
   }
}

