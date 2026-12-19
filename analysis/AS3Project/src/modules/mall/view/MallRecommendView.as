package modules.mall.view
{
   import modules.mall.model.MallModelManager;
   
   public class MallRecommendView extends MallBasicView
   {
      
      public function MallRecommendView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         showBuyItem(1);
         setMallVo(MallModelManager.getIns().recommendVos);
      }
      
      override public function update() : void
      {
         setMallVo(MallModelManager.getIns().recommendVos);
         super.update();
      }
      
      override public function updateSeek(param1:String) : void
      {
         setMallVo(MallModelManager.getIns().seekMallVo(param1));
         createNumPageBarNew();
      }
   }
}

