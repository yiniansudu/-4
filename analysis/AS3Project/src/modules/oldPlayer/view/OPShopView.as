package modules.oldPlayer.view
{
   import flash.text.TextField;
   import models.vo.module.MallVo;
   import modules.basic.BasicViewNumPage;
   import modules.mall.model.MallModelManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class OPShopView extends BasicViewNumPage
   {
      
      protected var txtCurr:TextField;
      
      protected var items:Array = [];
      
      protected var datas:Vector.<MallVo>;
      
      public function OPShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.initView();
         super.render();
         initItem();
      }
      
      protected function initView() : void
      {
         MallModelManager.getIns().updateMallVo();
         mainPanel = addMovieClip("shop_panel");
      }
      
      protected function initItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MallItem = null;
         onePageNum = 9;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new MallItem(this.moduleName);
            _loc1_.newAddEventListener("event-up",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,1,-1,135,155);
         datas = MallModelManager.getIns().oldPlayerReturnVos;
         total = datas.length;
         createNextPrevNumPage(483,487);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-up",param1.data);
      }
      
      public function update() : void
      {
         updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:MallItem = null;
         Unify.hide(items);
         var _loc3_:Vector.<MallVo> = MallModelManager.getIns().getCurrentPageVector(datas,onePageNum,param1);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc4_ < onePageNum)
            {
               _loc2_ = items[_loc4_];
               _loc2_.mallVo = _loc3_[_loc4_];
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
   }
}

import flash.display.MovieClip;
import modules.mall.view.BuyItem;
import modules.utils.CreateComponent;
import modules.utils.prop.PropBody;

class MallItem extends BuyItem
{
   
   public function MallItem(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = getMovieClip("shopItem");
      this.addChild(mainPanel);
      nameTxt = CreateComponent.createTextField(86,10,125,24,"left",16);
      priceTxt = CreateComponent.createTextField(90,50,83,24,"center",16,0,false);
      oldPriceTxt = CreateComponent.createTextField(90,30,83,24,"center",16,0,false);
      timeTxt = CreateComponent.createTextField(43,87,108,24,"left",16,16750848);
      discountTxt = CreateComponent.createTextField(28,22,50,24,"center",16,16774656,false);
      discountTxt.rotation = 45;
      mainPanel.addChild(nameTxt);
      mainPanel.addChild(priceTxt);
      mainPanel.addChild(oldPriceTxt);
      mainPanel.addChild(timeTxt);
      mainPanel.addChild(discountTxt);
      var _loc1_:MovieClip = mainPanel["propBg"];
      _loc1_.x = _loc1_.y = 0;
      propBody = new PropBody(_loc1_);
      propBody.x = 22;
      propBody.y = 8;
      this.addChild(propBody);
      mainPanel["btn_gm"].addEventListener("click",onClick);
      propBody.addEvent();
      propBody.newAddEventListener("mouseOver",onMouseOver);
      propBody.newAddEventListener("click",onClickProp);
      mainPanel.sign_mc.gotoAndStop(mainPanel.sign_mc.totalFrames);
      mainPanel.txt_sl.text = "1";
   }
}
