package modules.shop.view
{
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.players.ItemVo;
   
   public class ShopShareView extends ShopArenaView
   {
      
      public function ShopShareView()
      {
         super();
      }
      
      override public function setType(param1:int) : void
      {
         super.setType(param1);
         switch(param1 - 12)
         {
            case 0:
               setTitle(10);
               break;
            case 1:
               setTitle(11);
               break;
            default:
               setTitle(param1);
         }
         updateMoney();
      }
      
      override public function updateMoney() : void
      {
         var _loc2_:ItemVo = null;
         var _loc1_:int = 0;
         switch(type - 12)
         {
            case 0:
               _loc1_ = RecordNewManager.getIns().yuanxiaoCoin;
               moneyTxt.x = 590;
               moneyTxt.text = "元宵积分：" + _loc1_;
               break;
            case 1:
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143200009);
               if(_loc2_)
               {
                  _loc1_ = _loc2_.count;
               }
               moneyTxt.x = 590;
               moneyTxt.text = "主题币：" + _loc1_;
               break;
            case 5:
               bg.gotoAndStop(4);
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143300016);
               _loc1_ = _loc2_ ? _loc2_.count : 0;
               moneyTxt.x = 590;
               moneyTxt.text = "周年庆糖果：" + _loc1_;
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143300017);
               _loc1_ = _loc2_ ? _loc2_.count : 0;
               pointText.text = "周年庆贺卡：" + _loc1_;
               break;
            case 6:
               bg.gotoAndStop(5);
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143100012);
               _loc1_ = _loc2_ ? _loc2_.count : 0;
               moneyTxt.x = 590;
               moneyTxt.text = "香蕉：" + _loc1_;
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143200012);
               _loc1_ = _loc2_ ? _loc2_.count : 0;
               pointText.text = "猴儿酒：" + _loc1_;
         }
      }
   }
}

