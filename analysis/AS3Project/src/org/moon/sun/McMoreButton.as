package org.moon.sun
{
   public class McMoreButton extends McTabButton
   {
      
      public function McMoreButton()
      {
         super();
      }
      
      override public function set currentStatc(param1:String) : void
      {
         _currentStatc = param1;
         if(param1 == "button-up")
         {
            currentFrame = 1 + _currentPage * 3;
         }
         else if(param1 == "button-over")
         {
            if(isGray == false)
            {
               currentFrame = 2 + _currentPage * 3;
            }
         }
         else if(param1 == "button-down")
         {
            if(isGray == false)
            {
               currentFrame = 3 + _currentPage * 3;
            }
         }
      }
   }
}

