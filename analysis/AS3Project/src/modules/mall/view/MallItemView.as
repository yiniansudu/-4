package modules.mall.view
{
   import modules.mall.model.MallModelManager;
   
   public class MallItemView extends MallBasicView
   {
      
      public function MallItemView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         showBuyItem(1);
         setMallVo(MallModelManager.getIns().itemVos);
      }
   }
}

