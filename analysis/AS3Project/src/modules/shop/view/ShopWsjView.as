package modules.shop.view
{
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   
   public class ShopWsjView extends ShopArenaView
   {
      
      public function ShopWsjView()
      {
         super();
         setTitle(4);
         createCloseTimeTxt(ItemVoManager.getIns().getTipsContentById(132));
      }
      
      override public function updateMoney() : void
      {
         var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143100003);
         var _loc1_:int = 0;
         if(_loc2_)
         {
            _loc1_ = _loc2_.count;
         }
         moneyTxt.text = "" + _loc1_;
      }
   }
}

