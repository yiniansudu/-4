package modules.moreManBattle
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   
   public class MoreManBattleModule extends ModuleBasic
   {
      
      private var txt:TextField;
      
      public function MoreManBattleModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "moreManBattle";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         txt = CreateComponent.createTextMultiline(369,225,320,105,"none",16);
         mainContent.addChild(txt);
         txt.text = ItemVoManager.getIns().getTipsContentById(78);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function get npcMain() : MovieClip
      {
         return mainContent;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

