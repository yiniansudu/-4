package modules.stoneMelt
{
   import flash.display.SimpleButton;
   import modules.ModuleBasic;
   import modules.basic.BasicHelp;
   
   public class StoneJoinMeltModule extends ModuleBasic
   {
      
      public function StoneJoinMeltModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "stoneJoinMelt";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         help = new BasicHelp(mainContent);
         help.setHelpTipId(483);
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

