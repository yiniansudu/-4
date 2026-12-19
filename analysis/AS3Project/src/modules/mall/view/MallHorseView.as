package modules.mall.view
{
   import modules.mall.model.MallModelManager;
   
   public class MallHorseView extends MallBasicView
   {
      
      public function MallHorseView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         showBuyItem(1);
         setMallVo(MallModelManager.getIns().horseVos);
      }
   }
}

