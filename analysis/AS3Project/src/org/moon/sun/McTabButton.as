package org.moon.sun
{
   public class McTabButton extends McButton
   {
      
      protected var _currentPage:int = 0;
      
      public function McTabButton()
      {
         super();
      }
      
      override protected function set currentFrame(param1:int) : void
      {
         buttonmc.gotoAndStop(param1);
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
            _currentPage = _currentPage == 0 ? 1 : 0;
         }
      }
      
      public function setCurrentFame(param1:int) : void
      {
         _currentPage = param1;
         currentFrame = 1 + _currentPage * 3;
      }
      
      public function set currentPage(param1:int) : void
      {
         _currentPage = param1;
         currentFrame = 1 + _currentPage * 3;
      }
      
      public function get currentPage() : int
      {
         return _currentPage;
      }
   }
}

