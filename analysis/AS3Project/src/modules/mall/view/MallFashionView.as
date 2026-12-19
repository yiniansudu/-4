package modules.mall.view
{
   import modules.mall.model.MallModelManager;
   
   public class MallFashionView extends MallBasicView
   {
      
      public function MallFashionView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         showBuyItem(2);
         setMallVo(MallModelManager.getIns().fashionVos);
      }
   }
}

