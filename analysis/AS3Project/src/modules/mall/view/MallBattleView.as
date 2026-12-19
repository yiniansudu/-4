package modules.mall.view
{
   import modules.mall.model.MallModelManager;
   
   public class MallBattleView extends MallBasicView
   {
      
      public function MallBattleView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         showBuyItem(1);
         setMallVo(MallModelManager.getIns().battleVos);
      }
   }
}

