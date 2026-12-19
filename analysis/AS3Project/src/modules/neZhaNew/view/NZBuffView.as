package modules.neZhaNew.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.neZhaNew.model.NeZhaNewProxy;
   
   public class NZBuffView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      public function NZBuffView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("buffView");
         super.render();
         this.update();
      }
      
      public function update() : void
      {
         var _loc1_:Boolean = NeZhaNewProxy.getBuffIsGet() > 0;
         this.getMc("getIcon").visible = _loc1_;
         this.getBtn("btn_getReward").visible = !_loc1_;
      }
   }
}

