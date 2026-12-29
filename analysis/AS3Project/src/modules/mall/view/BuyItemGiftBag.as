package modules.mall.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.MallVo;
   import modules.mall.model.MallModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropBody;
   
   public class BuyItemGiftBag extends BuyItem
   {
      
      protected var remainTxt:TextField;
      
      public var maxNum:int;
      
      public function BuyItemGiftBag()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         mainPanel = getMovieClip("item_panel_bag");
         this.addChild(mainPanel);
         nameTxt = CreateComponent.createTextField(19,101,160,24,"center",16);
         oldPriceTxt = CreateComponent.createTextField(19,130,160,24,"center",16,0,false);
         priceTxt = CreateComponent.createTextField(19,160,160,24,"center",18,16776960);
         remainTxt = CreateComponent.createTextField(19,190,160,24,"center",16,0,false);
         timeTxt = CreateComponent.createTextField(19,220,160,24,"center",16,16737792,false);
         discountTxt = CreateComponent.createTextField(25,240,50,24,"center",16,16774656,false);
         discountTxt.rotation = 45;
         mainPanel.addChild(nameTxt);
         mainPanel.addChild(oldPriceTxt);
         mainPanel.addChild(priceTxt);
         mainPanel.addChild(remainTxt);
         mainPanel.addChild(timeTxt);
         mainPanel.addChild(discountTxt);
         var _loc1_:MovieClip = mainPanel["propBg"];
         _loc1_.x = _loc1_.y = 0;
         propBody = new PropBody(_loc1_);
         propBody.x = 65;
         propBody.y = 35;
         this.addChild(propBody);
         mainPanel["btn_gm"].addEventListener("click",onClick);
         propBody.addEvent();
         propBody.newAddEventListener("mouseOver",onMouseOver);
         propBody.newAddEventListener("click",onClickProp);
         mainPanel.sign_mc.gotoAndStop(mainPanel.sign_mc.totalFrames);
      }
      
      override protected function addTime() : void
      {
         if(!_mallVo.offlineGiftSale)
         {
            super.addTime();
         }
      }

      override public function set mallVo(param1:MallVo) : void
      {
         var _loc3_:int = 0;
         super.mallVo = param1;
         maxNum = _mallVo.purchaseMaxNum;
         var _loc2_:Array = UserModelManager.getIns().getCurretPlayerInfo().specialItemBuyNum;
         if(!_mallVo.offlineGiftSale && _loc2_)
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
         if(_mallVo.offlineGiftSale)
         {
            timeTxt.text = "";
            remainTxt.text = "可重复购买";
         }
         else if(maxNum < 0)
         {
            remainTxt.text = "";
         }
         else
         {
            remainTxt.text = "还可购买" + maxNum + "次";
         }
         if(mainPanel.line.visible)
         {
            oldPriceTxt.text = "原价：" + _mallVo.originalPrice;
            mainPanel.line.width = 160;
         }
         if(_mallVo.consumeSpirit > 0)
         {
            priceTxt.text = "现价：" + _mallVo.consumeSpirit + "灵魂";
            oldPriceTxt.appendText("灵魂");
         }
         else
         {
            priceTxt.text = "现价：" + _mallVo.consumeYB + "点券";
            oldPriceTxt.appendText("点券");
         }
         if(!_mallVo.offlineGiftSale && maxNum == 0)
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
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         if(_mallVo.offlineGiftSale || MallModelManager.getIns().canBuyCheck(_mallVo))
         {
            _loc2_ = {
               "itemId":_mallVo.id,
               "num":1,
               "name":nameTxt.text,
               "price":_mallVo.consumeYB
            };
            _loc2_.consumeSpirit = _mallVo.consumeSpirit;
            this.newDispatchEvent("event-up",_loc2_);
         }
      }
   }
}

