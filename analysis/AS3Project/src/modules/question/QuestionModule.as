package modules.question
{
   import flash.display.SimpleButton;
   import modules.ModuleBasic;
   
   public class QuestionModule extends ModuleBasic
   {
      
      public function QuestionModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "question";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

