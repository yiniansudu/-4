package modules.mall.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import models.managers.UserModelManager;
   import models.vo.module.MallVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.mall.model.MallModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   
   public class BuyItem extends BasicView
   {
      
      protected var nameTxt:TextField;
      
      protected var priceTxt:TextField;
      
      protected var oldPriceTxt:TextField;
      
      protected var timeTxt:TextField;
      
      protected var discountTxt:TextField;
      
      protected var _mallVo:MallVo;
      
      protected var propBody:PropBody;
      
      protected var timer:Timer;
      
      protected var mcNumberBar:McNumberBar;
      
      public function BuyItem()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         mainPanel = getMovieClip("item_panel");
         this.addChild(mainPanel);
         this.createChild();
      }
      
      protected function createChild() : void
      {
         nameTxt = CreateComponent.createTextField(89,11,125,24,"left",16);
         priceTxt = CreateComponent.createTextField(89,33,83,24,"left",16,0,false);
         oldPriceTxt = CreateComponent.createTextField(178,33,83,24,"left",16,0,false);
         timeTxt = CreateComponent.createTextField(43,87,108,24,"left",16,16750848);
         discountTxt = CreateComponent.createTextField(26,38,50,24,"center",16,16774656,false);
         discountTxt.rotation = 45;
         mainPanel.addChild(nameTxt);
         mainPanel.addChild(priceTxt);
         mainPanel.addChild(oldPriceTxt);
         mainPanel.addChild(timeTxt);
         mainPanel.addChild(discountTxt);
         var _loc1_:MovieClip = mainPanel["propBg"];
         _loc1_.x = _loc1_.y = 0;
         propBody = new PropBody(_loc1_);
         propBody.x = 16;
         propBody.y = 11;
         this.addChild(propBody);
         mainPanel["btn_gm"].addEventListener("click",onClick);
         propBody.addEvent();
         propBody.newAddEventListener("mouseOver",onMouseOver);
         propBody.newAddEventListener("click",onClickProp);
         mainPanel.sign_mc.gotoAndStop(mainPanel.sign_mc.totalFrames);
         mcNumberBar = getMcNumberBar();
      }
      
      protected function removeTime() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onTimer);
            timer = null;
         }
      }
      
      protected function addTime() : void
      {
         removeTime();
         timer = new Timer(1000);
         timer.addEventListener("timer",onTimer);
         timer.start();
      }
      
      protected function getMcNumberBar() : McNumberBar
      {
         var _loc3_:McNumberBar = new McNumberBar();
         var _loc2_:McButton = new McButton();
         _loc2_.buttonmc = mainPanel.btn_1;
         var _loc1_:McButton = new McButton();
         _loc1_.buttonmc = mainPanel.btn_2;
         _loc3_.addMcItem(_loc2_,"remove");
         _loc3_.addMcItem(_loc1_,"add");
         _loc3_.addTextItem(mainPanel.txt_sl);
         _loc3_.maxValue = 3;
         _loc3_.totalPage = 999;
         mainPanel.txt_sl.text = 1;
         return _loc3_;
      }
      
      protected function onTimer(param1:TimerEvent) : void
      {
         var _loc2_:String = Unify.getTimeString(_mallVo.underTime);
         timeTxt.text = _loc2_ + "后下架";
         if(_loc2_ == "-1")
         {
            timeTxt.text = "商品过期已下架";
            mainPanel["btn_gm"].visible = false;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Boolean = false;
         var _loc5_:MovieClip = null;
         var _loc2_:int = 0;
         if(MallModelManager.getIns().canBuyCheck(_mallVo))
         {
            _loc3_ = {
               "itemId":_mallVo.id,
               "num":int(mainPanel.txt_sl.text),
               "name":nameTxt.text,
               "price":_mallVo.consumeYB
            };
            _loc4_ = mallVo.purchaseMaxNum > 0;
            _loc3_["isLimit"] = _loc4_;
            if(_loc4_)
            {
               _loc5_ = mainPanel.limitBg;
               if(_loc5_)
               {
                  _loc2_ = int(_loc5_.remainTxt.text);
                  if(_loc3_.num > _loc2_)
                  {
                     CreateComponent.createAutoWarnBar("购买次数不足");
                     return;
                  }
               }
            }
            this.newDispatchEvent("event-up",_loc3_);
         }
      }
      
      protected function onClickProp(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",{
            "itemId":_mallVo.itemId,
            "price":_mallVo.consumeYB,
            "mallId":_mallVo.id
         });
      }
      
      protected function onMouseOver(param1:MoonEvent) : void
      {
         if(propBody.prop)
         {
            TipsManager.getIns().ShowPropTips(propBody.prop,propBody,"mall");
         }
      }
      
      public function get mallVo() : MallVo
      {
         return _mallVo;
      }
      
      public function set mallVo(param1:MallVo) : void
      {
         _mallVo = param1;
         timeTxt.text = "";
         discountTxt.text = "";
         oldPriceTxt.text = "";
         removeTime();
         nameTxt.text = _mallVo.name;
         priceTxt.text = String(_mallVo.consumeYB) + "点券";
         var _loc2_:ItemVo = new ItemVo();
         _loc2_.id = _mallVo.itemId;
         propBody.addPropByItemVo(_loc2_,8,8);
         if(_mallVo.originalPrice > 0)
         {
            if(_mallVo.consumeYB > 0)
            {
               propBody.prop.data.YB = _mallVo.originalPrice + "点券";
            }
            else
            {
               propBody.prop.data.YB = _mallVo.originalPrice + "灵魂";
            }
         }
         else if(_mallVo.consumeYB > 0)
         {
            propBody.prop.data.YB = _mallVo.consumeYB + "点券";
         }
         if(_mallVo.shelfTime != "-1")
         {
            addTime();
            timeTxt.text = Unify.getTimeString(_mallVo.underTime) + "后下架";
         }
         if(_mallVo.label == 0)
         {
            mainPanel.sign_mc.gotoAndStop(4);
         }
         else
         {
            mainPanel.sign_mc.gotoAndStop(_mallVo.label);
         }
         if(_mallVo.originalPrice > 0 && _mallVo.label == 3)
         {
            discountTxt.text = _mallVo.discount + "折";
            oldPriceTxt.text = _mallVo.originalPrice + "";
            mainPanel.line.width = oldPriceTxt.width + 3;
            mainPanel.setChildIndex(mainPanel.line,mainPanel.numChildren - 1);
            mainPanel.line.visible = true;
         }
         else
         {
            mainPanel.line.visible = false;
         }
         if(_mallVo.itemType == 3)
         {
            if(_mallVo.usefulLife == -1)
            {
               nameTxt.appendText("(永久)");
            }
            else
            {
               nameTxt.appendText("(" + _mallVo.usefulLife + "天)");
            }
         }
         if(mcNumberBar)
         {
            mcNumberBar.reset();
         }
         this.updateLimit();
      }
      
      public function updateLimit() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:MovieClip = mainPanel.limitBg;
         if(_loc3_)
         {
            _loc3_.visible = false;
         }
         if(_loc3_ && _mallVo.purchaseMaxNum > 0)
         {
            _loc3_.visible = true;
            _loc2_ = _mallVo.purchaseMaxNum;
            _loc1_ = UserModelManager.getIns().getCurretPlayerInfo().specialItemBuyNum;
            if(_loc1_)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc1_.length)
               {
                  if(_loc1_[_loc4_].goodsId == _mallVo.id)
                  {
                     _loc2_ = _mallVo.purchaseMaxNum - _loc1_[_loc4_].num;
                  }
                  _loc4_++;
               }
            }
            _loc2_ = _loc2_ > 0 ? _loc2_ : 0;
            _loc3_.remainTxt.text = "" + _loc2_;
         }
      }
      
      public function setBtnVisible(param1:Boolean) : void
      {
         mainPanel["btn_gm"].visible = param1;
      }
      
      override public function dispose() : void
      {
         removeTime();
         propBody.removeEvent();
         propBody.newRemoveEventListener("mouseOver",onMouseOver);
         propBody.newRemoveEventListener("click",onClickProp);
         propBody.dispose();
         mainPanel["btn_gm"].removeEventListener("click",onClick);
         super.dispose();
         propBody = null;
         nameTxt = null;
         priceTxt = null;
         timeTxt = null;
         _mallVo = null;
      }
   }
}

