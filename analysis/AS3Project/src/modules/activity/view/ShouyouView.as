package modules.activity.view
{
   import models.vo.module.ActivityVo;
   import modules.basic.BasicView;
   
   public class ShouyouView extends BasicView
   {
      
      public var vo:ActivityVo;
      
      public function ShouyouView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("mc_shouyou");
         trace(mainPanel);
         this.addChild(mainPanel);
      }
      
      public function setData(param1:Object) : void
      {
         vo = ActivityVo(param1);
         trace(vo);
      }
      
      override public function dispose() : void
      {
         vo = null;
      }
   }
}

