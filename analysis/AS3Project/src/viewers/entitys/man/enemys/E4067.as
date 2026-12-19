package viewers.entitys.man.enemys
{
   public class E4067 extends LZEntity
   {
      
      public function E4067()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         super.advanceTime(param1);
         _time += param1;
         if(_time >= 1000)
         {
            _time -= 1000;
            _loc2_ = -this.userVo.hpMax * 0.05;
            this.userVo.updateHP(_loc2_,true);
         }
      }
   }
}

