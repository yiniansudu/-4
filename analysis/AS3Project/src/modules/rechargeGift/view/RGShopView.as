package modules.rechargeGift.view
{
   import flash.text.TextField;
   import models.vo.module.ShopVo;
   import modules.basic.BasicViewNumPage;
   import modules.shop.model.ShopModelManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class RGShopView extends BasicViewNumPage
   {
      
      protected var txtCurr:TextField;
      
      protected var items:Array = [];
      
      protected var vos:Vector.<ShopVo>;
      
      public function RGShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ShopItem = null;
         mainPanel = addMovieClip("shop_panel");
         super.render();
         onePageNum = 4;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ShopItem(this.moduleName);
            _loc1_.newAddEventListener("BUY",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,onePageNum,2,2,122,157);
         createNumPageBar(ShopModelManager.getIns().newShopVos.length,476,472);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function update() : void
      {
         onNumTabBarHandler(null);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ShopItem = null;
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = items[_loc4_];
            _loc3_.visible = false;
            _loc4_++;
         }
         var _loc2_:Vector.<ShopVo> = ShopModelManager.getIns().getCurrentPageVector(onePageNum,numPagebar ? numPagebar.tabbarIndex : 0);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = items[_loc4_];
            _loc3_.visible = visible;
            _loc3_.setData(_loc2_[_loc4_]);
            _loc4_++;
         }
      }
   }
}

import com.ywxgame.models.manager.RechargeManager;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.RecordNewManager;
import models.managers.UserModelManager;
import modules.shop.view.ShopItemBasic;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import org.moon.TipsManager;

class ShopItem extends ShopItemBasic
{
   
   protected var total:int;
   
   protected var txtSm:TextField;
   
   public function ShopItem(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = getMovieClip("shopItem");
      this.addChild(mainPanel);
      addPropBody(59,36);
      nameTxt = createText(35,111,16776960,true,"center",18);
      priceTxt = createText(35,141,0,false,"center",16);
      limitTxt = createText(25,268,0,false,"center",15);
      limitTxt.name = "limitTxt";
      mainPanel.addChild(limitTxt);
      txtSm = this.createtTitleTextMultiline(15,180,145,110,"",0,16,16729344);
      txtSm.name = "txtSm";
      mainPanel.addChild(txtSm);
      limitBg = this.getMc("limitBg");
      mainPanel.btn_gm.addEventListener("click",onClick);
      mainPanel.tip.addEventListener("mouseOver",onMover);
      mcNumberBar = getMcNumberBar();
      mcNumberBar.maxValue = 3;
      mcNumberBar.totalPage = 999;
   }
   
   override protected function onMover(param1:MouseEvent) : void
   {
      var _loc2_:String = Unify.tip(vo.tipId);
      TipsManager.getIns().showSimple(TipsManager.white(_loc2_),getMc("tip"));
   }
   
   override public function setData(param1:Object, param2:int = 0) : void
   {
      super.setData(param1);
      priceTxt.text = "价值：" + vo.baoQuan.toString() + "宝券";
      var _loc3_:Array = ["numBg","txt_sl","btn_1","btn_2","btn_gm","limitBg","tip","limitTxt"];
      if(total == 0)
      {
         this.hides(_loc3_);
         this.show("txtSm");
      }
      else
      {
         this.shows(_loc3_);
         this.hide("txtSm");
      }
      if(vo.tipId <= 0)
      {
         this.hide("tip");
         limitTxt.x = 12;
      }
      else
      {
         limitTxt.x = 25;
      }
      checkShopLimit();
   }
   
   override protected function onClick(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      var num:int = int(mainPanel.txt_sl.text);
      if(num <= 0)
      {
         alert(0,"请输入正确的数值");
         return;
      }
      if(vo.baoQuan > 0)
      {
         if(vo.baoQuan * num > UserModelManager.getIns().getCurretPlayerInfo().baoQuan)
         {
            CreateComponent.createAutoWarnBar("宝券不足");
            return;
         }
      }
      againSure(0,Unify.tip(321,[vo.baoQuan * num,num,vo.name])).backFunction = function():void
      {
         data = {
            "goodsId":vo.id,
            "type":type,
            "num":num
         };
         newDispatchEvent("BUY",data);
         mcNumberBar.reset();
      };
   }
   
   override public function checkShopLimit() : void
   {
      var _loc5_:Array = vo.extGem.split(";");
      var _loc3_:Array = vo.extNum.split(";");
      total = vo.voucherLimit;
      if(total < 0)
      {
         limitTxt.text = "";
         txtSm.text = "";
         this.hide("tip");
         this.buttonIsGray(mainPanel.btn_gm,false);
         mcNumberBar.totalPage = 999;
         mcNumberBar.reset();
         return;
      }
      var _loc6_:int = int(RecordNewManager.getIns().shopBuyNum[vo.id] || 0);
      limitTxt.text = "总限购：" + _loc6_ + "/" + total;
      txtSm.htmlText = TipsManager.align("充满" + _loc5_[1] + "点券<br>限购+" + _loc3_[1]);
      this.buttonIsGray(mainPanel.btn_gm,_loc6_ >= total);
      var _loc1_:int = total - _loc6_;
      mcNumberBar.totalPage = Math.max(0,Math.min(999,_loc1_));
      mcNumberBar.reset();
   }
}
