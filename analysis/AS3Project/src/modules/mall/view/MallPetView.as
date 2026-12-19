package modules.mall.view
{
   import modules.mall.model.MallModelManager;
   
   public class MallPetView extends MallBasicView
   {
      
      public function MallPetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         showBuyItem(1);
         setMallVo(MallModelManager.getIns().petVos);
      }
   }
}

