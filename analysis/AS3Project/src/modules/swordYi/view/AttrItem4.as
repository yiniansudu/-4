package modules.swordYi.view
{
   import flash.display.MovieClip;
   
   public class AttrItem4 extends AttrItem
   {
      
      public var arrow:MovieClip;
      
      public function AttrItem4(param1:String, param2:String)
      {
         super(param1,param2);
      }
      
      override protected function renderNext() : void
      {
         this.removeChild(txtValue);
         txtValue = this.createTextField(45,2,63,20);
         arrow = this.getMc("arrow");
         arrow.gotoAndStop(3);
      }
   }
}

