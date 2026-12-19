package modules.shop.view
{
   import models.managers.UserModelManager;
   import models.vo.players.ItemVo;
   
   public class ShopStoneView extends ShopArenaView
   {
      
      public function ShopStoneView()
      {
         super();
         setTitle(8);
      }
      
      override public function updateMoney() : void
      {
         var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(173000001);
         var _loc1_:int = 0;
         if(_loc2_)
         {
            _loc1_ = _loc2_.count;
         }
         moneyTxt.text = "" + _loc1_;
      }
   }
}

