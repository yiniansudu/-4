package org.moon.sun
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   import org.moon.ProgressBar;
   
   public class McProgressBar extends ProgressBar
   {
      
      protected var _progressmc:MovieClip;
      
      protected var txt:TextField;
      
      public function McProgressBar()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override public function set value(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         _value = param1;
         _progressmc.gotoAndStop(int(param1 * _progressmc.totalFrames));
      }
      
      public function get progressmc() : MovieClip
      {
         return _progressmc;
      }
      
      public function set progressmc(param1:MovieClip) : void
      {
         _progressmc = param1;
      }
      
      public function get totalFrames() : int
      {
         return _progressmc.totalFrames;
      }
      
      public function setText(param1:String, param2:int, param3:int, param4:int) : void
      {
         if(txt == null)
         {
            txt = CreateComponent.createTextField(param2,param3,param4,23,"center",16);
            _progressmc.parent.addChild(txt);
         }
         txt.text = param1;
      }
   }
}

