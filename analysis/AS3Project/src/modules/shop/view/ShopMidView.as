package modules.shop.view
{
   import models.managers.UserModelManager;
   import models.vo.players.ItemVo;
   
   public class ShopMidView extends ShopArenaView
   {
      
      public function ShopMidView()
      {
         super();
         setTitle(3);
      }
      
      override public function updateMoney() : void
      {
         var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143200001);
         var _loc1_:int = 0;
         if(_loc2_)
         {
            _loc1_ = _loc2_.count;
         }
         moneyTxt.text = "" + _loc1_;
      }
   }
}

