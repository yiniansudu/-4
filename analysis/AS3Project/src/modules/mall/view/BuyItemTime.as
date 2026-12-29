package modules.mall.view
{
   import models.managers.UserModelManager;
   import models.vo.module.MallVo;
   
   public class BuyItemTime extends BuyItemGiftBag
   {
      
      public function BuyItemTime()
      {
         super();
      }
      
      override public function set mallVo(param1:MallVo) : void
      {
         var _loc3_:int = 0;
         super.mallVo = param1;
         maxNum = _mallVo.purchaseMaxNum;
         var _loc2_:Array = UserModelManager.getIns().getCurretPlayerInfo().specialItemBuyNum;
         if(_loc2_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               if(_loc2_[_loc3_].goodsId == _mallVo.id)
               {
                  maxNum = _mallVo.purchaseMaxNum - _loc2_[_loc3_].num;
               }
               _loc3_++;
            }
         }
         remainTxt.text = maxNum < 0 ? "" : "还可购买" + maxNum + "次";
         if(_mallVo.consumeSpirit > 0)
         {
            priceTxt.text = "" + _mallVo.consumeSpirit + "灵魂";
            oldPriceTxt.appendText("灵魂");
         }
         else
         {
            priceTxt.text = "" + _mallVo.consumeYB + "点券";
            oldPriceTxt.appendText("点券");
         }
         if(_mallVo.purchaseMaxNum != -1)
         {
            if(maxNum <= 0)
            {
               imageIsGray(mainPanel["btn_gm"],true);
               mainPanel["btn_gm"].mouseEnabled = false;
            }
            else
            {
               imageIsGray(mainPanel["btn_gm"],false);
               mainPanel["btn_gm"].mouseEnabled = true;
            }
         }
         else
         {
            imageIsGray(mainPanel["btn_gm"],false);
            mainPanel["btn_gm"].mouseEnabled = true;
            remainTxt.text = "";
         }
         nameTxt.y = 120;
         priceTxt.y = 150;
         remainTxt.y = 180;
         timeTxt.y = 210;
         mainPanel.line.visible = false;
         mainPanel.sign_mc.visible = false;
         oldPriceTxt.text = "";
         discountTxt.text = "";
      }
   }
}

