package utils
{
   public class LogicRandom
   {
      
      private var seed:Number = 0;
      
      public function LogicRandom(param1:Number)
      {
         super();
         this.seed = param1;
      }
      
      public function random() : Number
      {
         this.seed = (this.seed * 16807 + 0) % 2147483647;
         return Math.random() / LocalServerMethod.equProbability;
      }
      
      public function randomOcced(param1:Number) : Boolean
      {
         return this.random() <= param1;
      }
      
      public function getArrayRand(param1:*) : Number
      {
         var _loc2_:Number = 0;
         for(var _loc5_ in param1)
         {
            _loc2_ += Number(param1[Number(_loc5_)]);
         }
         var _loc3_:Number = this.random() * _loc2_;
         for(var _loc4_ in param1)
         {
            if(_loc3_ <= Number(param1[int(_loc4_)]))
            {
               return Number(_loc4_);
            }
            _loc3_ -= Number(param1[_loc4_]);
         }
         return 0;
      }
   }
}

