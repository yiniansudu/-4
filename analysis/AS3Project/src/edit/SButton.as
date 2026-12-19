package edit
{
   import com.bit101.components.PushButton;
   import flash.display.DisplayObjectContainer;
   
   public class SButton extends PushButton
   {
      
      public var data:*;
      
      public function SButton(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0, param4:String = "", param5:Function = null)
      {
         super(param1,param2,param3,param4,param5);
      }
      
      override public function set label(param1:String) : void
      {
         super.label = param1;
         this.width = this._label.width + 10;
      }
   }
}

