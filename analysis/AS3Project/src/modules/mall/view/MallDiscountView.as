package modules.mall.view
{
   import modules.mall.model.MallModelManager;
   
   public class MallDiscountView extends MallBasicView
   {
      
      public function MallDiscountView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         showBuyItem(1);
         setMallVo(MallModelManager.getIns().discountVos);
      }
   }
}

