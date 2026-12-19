package modules.unionDecorate
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import modules.ModuleBasic;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class UnionDecModule extends ModuleBasic
   {
      
      private var mcTabBar:McTabBar;
      
      private var txtSm:TextField;
      
      private var txtGx:TextField;
      
      private var txtZq:TextField;
      
      private var txtXu:TextField;
      
      public function UnionDecModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "unionDecorate";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         mcTabBar = getMcTabBar(["btn_gmz","btn_fqgm"],mainContent);
         txtGx = CreateComponent.createTextField(711,519,139,25,"left",18,16776960,true);
         mainContent.addChild(txtGx);
         txtZq = CreateComponent.createTextField(595,86,139,25,"left",18,16776960,true);
         mainContent.addChild(txtZq);
         txtXu = CreateComponent.createTextField(735,86,139,25,"left",18,16776960,true);
         mainContent.addChild(txtXu);
         updateGx();
         txtSm = CreateComponent.createTextField(90,517,234,25,"left",14,0,false);
         mainContent.addChild(txtSm);
         txtSm.text = "只能由盟主或副盟主进行发起购买";
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(mcTabBar)
         {
            this.backFunction(mcTabBar.tabbarIndex);
         }
      }
      
      public function set tabbarIndex(param1:int) : void
      {
         mcTabBar.tabbarIndex = param1;
      }
      
      public function updateGx() : void
      {
         txtGx.text = "个人贡献：" + UnionModelManager.getIns().personData.totalContribution;
         txtXu.text = "玄武令：" + Unify.getItemNumById(173300001);
         txtZq.text = "朱雀令：" + Unify.getItemNumById(173300003);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function get mainViewer() : MovieClip
      {
         return mainContent;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

