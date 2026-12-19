package modules.shop
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   
   public class ShopModule extends ModuleBasic
   {
      
      private var describeTxt:TextField;
      
      public function ShopModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "shop";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         describeTxt = CreateComponent.createTextField(390,220,330,120,"none",16);
         describeTxt.multiline = true;
         describeTxt.wordWrap = true;
         mainContent.addChild(describeTxt);
         describeTxt.text = ItemVoManager.getIns().getTipsContentById(54);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function set viewVisible(param1:Boolean) : void
      {
         mainContent.visible = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

