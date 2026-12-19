package org.moon
{
   import flash.display.MovieClip;
   
   public class SimpleCustomTips extends BasicTips
   {
      
      private var view:MovieClip;
      
      public function SimpleCustomTips(param1:MovieClip)
      {
         super();
         this.view = param1;
         this.addChild(param1);
      }
      
      override public function dispose() : void
      {
         if(this.contains(view))
         {
            this.removeChild(view);
            view = null;
         }
      }
   }
}

