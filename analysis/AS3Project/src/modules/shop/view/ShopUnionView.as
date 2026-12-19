package modules.shop.view
{
   import modules.union.model.UnionModelManager;
   
   public class ShopUnionView extends ShopArenaView
   {
      
      public function ShopUnionView()
      {
         super();
         setTitle(2);
      }
      
      override public function updateMoney() : void
      {
         if(UnionModelManager.getIns().personData)
         {
            moneyTxt.text = "" + UnionModelManager.getIns().personData.totalContribution;
         }
      }
   }
}

