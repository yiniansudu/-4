package modules.shop.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ShopVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   
   public class ShopItemBasic extends BasicView
   {
      
      public var vo:ShopVo;
      
      protected var type:int;
      
      protected var backMc:McButton;
      
      protected var propBody:PropBody;
      
      protected var nameTxt:TextField;
      
      protected var priceTxt:TextField;
      
      protected var limitTxt:TextField;
      
      protected var limitBg:MovieClip;
      
      protected var isOpen:Boolean = false;
      
      public var data:Object;
      
      protected var mcNumberBar:McNumberBar;
      
      protected var icon:MovieClip;
      
      public function ShopItemBasic()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "shop";
         this.initView();
      }
      
      protected function initView() : void
      {
         mainPanel = getMovieClip("BuyItem");
         this.addChild(mainPanel);
         addPropBody(20,13);
         nameTxt = createText(85,17,16777215,"left");
         priceTxt = createText(85,43,0,false,"left",14);
         limitBg = this.getMc("limitBg");
         this.addChild(limitBg);
         limitTxt = CreateComponent.createTextField(3,33,22,20,"center",14,16777215,true);
         this.addChild(limitTxt);
         if(mainPanel.btn_dh)
         {
            mainPanel.btn_dh.addEventListener("click",onClick);
         }
         if(mainPanel.btn_gm)
         {
            mainPanel.btn_gm.addEventListener("click",onClick);
         }
         icon = getMc("icon");
         if(icon)
         {
            icon.addEventListener("mouseOver",onMover);
         }
         mcNumberBar = getMcNumberBar();
      }
      
      protected function onMover(param1:MouseEvent) : void
      {
         var _loc2_:String = Unify.getTimeString(vo.underTime) + "后下架";
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),getMc("icon"));
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc3_:ItemVo = null;
         var _loc2_:int = int(mainPanel.txt_sl.text);
         if(_loc2_ <= 0)
         {
            alert(0,"请输入正确的数值");
            return;
         }
         if(vo.consumeSpirit > 0)
         {
            if(vo.consumeSpirit > UserModelManager.getIns().getCurretPlayerInfo().spirit)
            {
               CreateComponent.createAutoWarnBar("灵魂不足");
               return;
            }
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(int(vo.changeID));
            if(_loc3_ == null || int(vo.purchaseNum) > _loc3_.count)
            {
               CreateComponent.createAutoWarnBar("道具不足");
               return;
            }
         }
         data = {
            "goodsId":vo.id,
            "type":type,
            "num":_loc2_
         };
         this.newDispatchEvent("BUY",data);
         mcNumberBar.reset();
      }
      
      protected function addPropBody(param1:int, param2:int) : void
      {
         propBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
         propBody.addEvent();
         propBody.newAddEventListener("mouseOver",onMouseOver);
         propBody.x = param1;
         propBody.y = param2;
         mainPanel.addChild(propBody);
      }
      
      protected function onMouseOver(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop)
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"mall");
         }
      }
      
      protected function createText(param1:int, param2:int, param3:uint, param4:Boolean = true, param5:String = "left", param6:int = 18) : TextField
      {
         var _loc7_:TextField = CreateComponent.createTextField(param1,param2,110,25,param5,param6,param3,param4);
         mainPanel.addChild(_loc7_);
         return _loc7_;
      }
      
      public function setData(param1:Object, param2:int = 0) : void
      {
         var _loc3_:String = null;
         vo = ShopVo(param1);
         this.type = param2;
         var _loc4_:Prop = new Prop(vo.itemId);
         propBody.addProp(_loc4_);
         propBody.addFenShu(vo.num.toString());
         setOfferName(_loc4_);
         if(mainPanel.btn_dh)
         {
            mainPanel.btn_dh.visible = false;
         }
         if(vo.consumeSpirit > 0)
         {
            priceTxt.text = vo.consumeSpirit.toString() + "灵魂";
         }
         else
         {
            if(mainPanel.btn_dh && int(vo.changeID) > 0)
            {
               mainPanel.btn_dh.visible = true;
            }
            _loc3_ = ItemVoManager.getIns().getPropName(int(vo.changeID));
            priceTxt.text = _loc3_ + "x" + vo.purchaseNum;
            isOpen = true;
         }
         if(mcNumberBar)
         {
            mcNumberBar.reset();
         }
         checkShopLimit();
         checkShopTime();
         if(vo.canMoreBuy == 1)
         {
            this.shows(["numBg","btn_1","btn_2","txt_sl"]);
         }
         else
         {
            this.hides(["numBg","btn_1","btn_2","txt_sl"]);
         }
      }
      
      protected function setOfferName(prop:Prop) : void
      {
         nameTxt.text = prop.Name || vo.name;
         fitOfferLine(nameTxt,18);
      }

      protected function fitOfferLine(field:TextField, size:int, scale:Number = 1) : void
      {
         // autoSize=left 的 width 是字串实际宽度，不能把短行横拉到整栏。
         var fmt:flash.text.TextFormat = field.defaultTextFormat;
         fmt.size = size;
         field.setTextFormat(fmt);
         if(size > 14 && (field.textWidth + 4) * scale > 110)
         {
            fmt.size = 14;
            field.setTextFormat(fmt);
         }
         var ratio:Number = Math.min(scale,110 / (field.textWidth + 4));
         field.scaleX = field.scaleY = ratio;
      }

      protected function checkShopTime() : void
      {
         if(icon)
         {
            if(vo.shelfTime == "-1")
            {
               icon.visible = false;
            }
            else
            {
               icon.visible = true;
            }
         }
      }
      
      public function checkShopLimit() : void
      {
         var _loc2_:int = 0;
         var _loc5_:* = undefined;
         var _loc6_:* = undefined;
         var _loc4_:Object = null;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         mainPanel.btn_gm.visible = !(mainPanel.btn_dh && mainPanel.btn_dh.visible);
         if(vo.weekPurchaseMaxNum > 0 || vo.purchaseMaxNum > 0)
         {
            if(vo.weekPurchaseMaxNum > 0)
            {
               limitBg.gotoAndStop(2);
               _loc2_ = vo.weekPurchaseMaxNum;
               _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().weekBuyGoodsNum;
               if(_loc5_)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.length)
                  {
                     _loc4_ = _loc5_[_loc6_];
                     if(_loc4_.itemId == vo.itemId)
                     {
                        _loc2_ -= _loc4_.num;
                        break;
                     }
                     _loc6_++;
                  }
               }
            }
            else
            {
               limitBg.gotoAndStop(1);
               _loc2_ = vo.purchaseMaxNum;
               _loc5_ = RecordNewManager.getIns().shopBuyNum;
               for(_loc6_ in _loc5_)
               {
                  _loc1_ = _loc6_;
                  _loc3_ = int(_loc5_[_loc6_]);
                  if(_loc1_ == vo.id)
                  {
                     _loc2_ -= _loc3_;
                     break;
                  }
               }
            }
            if(_loc2_ > 0)
            {
               limitTxt.text = String(_loc2_);
            }
            else
            {
               limitTxt.text = "0";
            }
         }
         else
         {
            limitTxt.text = "";
         }
         limitBg.visible = limitTxt.text != "";
         mcNumberBar.totalPage = limitBg.visible ? _loc2_ : 99;
         mcNumberBar.reset();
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
         _loc3_.maxValue = 2;
         _loc3_.totalPage = 99;
         mainPanel.txt_sl.text = 1;
         return _loc3_;
      }
      
      public function removeBackEvent() : void
      {
      }
      
      public function playSecredTX() : void
      {
      }
      
      public function close() : void
      {
      }
      
      override public function dispose() : void
      {
         if(mainPanel.icon)
         {
            getMc("icon").removeEventListener("mouseOver",onMover);
         }
         if(mainPanel.btn_dh)
         {
            mainPanel.btn_dh.removeEventListener("click",onClick);
         }
         mainPanel.btn_gm.removeEventListener("click",onClick);
         propBody.removeEvent();
         propBody.newRemoveEventListener("mouseOver",onMouseOver);
         super.dispose();
      }
   }
}

