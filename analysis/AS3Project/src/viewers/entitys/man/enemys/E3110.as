package viewers.entitys.man.enemys
{
   public class E3110 extends E3034
   {
      
      private var hpper:Array = [0.75,0.5,0.25];
      
      private var _created:Array = [false,false,false];
      
      public function E3110()
      {
         super();
      }
      
      override protected function getSons() : Array
      {
         return [3115,3114,3113];
      }
      
      override protected function onHurt() : void
      {
         var _loc2_:int = 0;
         super.onHurt();
         var _loc1_:Number = 1 - this.userVo.hp / this.userVo.hpMax;
         _loc2_ = 0;
         while(_loc2_ < hpper.length)
         {
            if(_loc1_ > hpper[_loc2_] && _created[_loc2_] == false)
            {
               _created[_loc2_] = true;
               _sons[_loc2_].goToDie();
            }
            _loc2_++;
         }
      }
      
      override public function setToDie() : void
      {
         toddd();
      }
      
      override protected function toddd() : void
      {
         super.toddd();
      }
   }
}

