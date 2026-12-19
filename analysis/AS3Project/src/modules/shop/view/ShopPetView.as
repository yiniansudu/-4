package modules.shop.view
{
   import models.managers.UserModelManager;
   
   public class ShopPetView extends ShopArenaView
   {
      
      public function ShopPetView()
      {
         super();
         setTitle(5);
      }
      
      override public function updateMoney() : void
      {
         var _loc1_:int = UserModelManager.getIns().getCurretPlayerInfo().petArenaCoin;
         moneyTxt.text = "" + _loc1_;
      }
   }
}

