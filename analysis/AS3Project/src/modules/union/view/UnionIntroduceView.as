package modules.union.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   
   public class UnionIntroduceView extends BasicView
   {
      
      private var describeTxt:TextField;
      
      public function UnionIntroduceView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         this.moduleName = "union";
         mainPanel = getMovieClip("introduce");
         this.addChild(mainPanel);
         describeTxt = CreateComponent.createInputTextMultiline(288,230,363,127,"none",18,0,false);
         describeTxt.maxChars = 50;
         mainPanel.addChild(describeTxt);
         describeTxt.text = "联盟介绍";
         var _loc1_:TextField = CreateComponent.createTextField(277,381,247,25,"left",18,16750848);
         _loc1_.text = "联盟介绍不超过50个字";
         this.addChild(_loc1_);
      }
      
      public function get data() : String
      {
         return describeTxt.text;
      }
      
      public function update() : void
      {
         describeTxt.text = UnionModelManager.getIns().unionData.inviteNotice;
      }
   }
}

