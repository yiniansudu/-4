package modules.shop.view
{
   import models.managers.UserModelManager;
   import models.vo.players.ItemVo;
   
   public class ShopHdsdView extends ShopArenaView
   {
      
      public function ShopHdsdView()
      {
         super();
         setTitle(6);
      }
      
      override public function updateMoney() : void
      {
         var _loc1_:int = 0;
         var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143000008);
         if(_loc2_)
         {
            _loc1_ = _loc2_.count;
         }
         moneyTxt.x = 690;
         moneyTxt.text = "粮食:" + _loc1_;
      }
   }
}

