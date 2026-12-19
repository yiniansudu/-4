package modules.midAutumn.view
{
   import modules.basic.BasicView;
   
   public class MidRuleView extends BasicView
   {
      
      public function MidRuleView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "midAutumn";
         mainPanel = getMovieClip("mid_rule");
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
      }
      
      override public function dispose() : void
      {
      }
   }
}

