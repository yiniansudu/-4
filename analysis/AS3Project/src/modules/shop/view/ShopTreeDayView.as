package modules.shop.view
{
   import models.managers.UserModelManager;
   
   public class ShopTreeDayView extends ShopArenaView
   {
      
      public function ShopTreeDayView()
      {
         super();
         setTitle(6);
      }
      
      override public function updateMoney() : void
      {
         var _loc1_:int = int(UserModelManager.getIns().getCurretPlayerInfo().composeSeed.points);
         moneyTxt.text = "灵液：" + _loc1_;
      }
   }
}

