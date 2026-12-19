package modules.union
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class UnionModule extends ModuleBasic
   {
      
      private var describeTxt:TextField;
      
      public function UnionModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "union";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         describeTxt = CreateComponent.createTextField(195,45,330,120,"none",16);
         describeTxt.multiline = true;
         describeTxt.wordWrap = true;
         mainContent.main.addChild(describeTxt);
         describeTxt.text = ItemVoManager.getIns().getTipsContentById(45);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent.main[param1];
      }
      
      public function hideMain() : void
      {
         mainContent.main.visible = false;
      }
      
      public function showMain(param1:int) : void
      {
         mainContent.main.visible = true;
         if(param1 == 1)
         {
            mainContent.main.btn_cjlm.visible = false;
            mainContent.main.btn_jrlm.visible = false;
         }
         else
         {
            mainContent.main.btn_wdlm.visible = false;
            mainContent.main.btn_lmlb.visible = false;
         }
      }
      
      private function createBtn() : void
      {
         var _loc3_:TextField = CreateComponent.createTextField(0,5,90,25,"center",18);
         _loc3_.text = "拜师";
         var _loc2_:MovieClip = MaterialManager.getIns().getMovieClip("menu_button_background");
         var _loc1_:McButton = new McButton();
         _loc1_.buttonmc = _loc2_;
         _loc1_.addEvent();
         _loc1_.isButtonModel = true;
         _loc1_.newAddEventListener("event-down",onMoonHandler);
         mainContent.main.addChild(_loc2_);
         _loc2_.addChild(_loc3_);
         _loc2_.x = 67;
         _loc2_.y = 180;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.backFunction();
      }
      
      public function get npcMain() : MovieClip
      {
         return mainContent.main;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

