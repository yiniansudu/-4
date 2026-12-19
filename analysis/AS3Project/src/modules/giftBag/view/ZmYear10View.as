package modules.giftBag.view
{
   import models.configs.CommonConfig;
   import modules.shop.model.ShopModelManager;
   import modules.shop.view.ShopArenaView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class ZmYear10View extends ShopArenaView
   {
      
      private var items:Array = [];
      
      public function ZmYear10View()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "giftBag";
         mainPanel = addMovieClipAt("zmYear10");
         this.createItem();
         this.createTitleText(375,194,158,"",239,"center",16,268100531,true);
         this.createTitleText(180,517,180,"",240,"left",16,268100531,true);
      }
      
      private function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:Array = CommonConfig.jiZiShowShopId.split(";");
         var _loc1_:Array = ShopModelManager.getIns().getShopVosByArray(_loc2_);
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = new Item(this.moduleName);
            _loc3_.setData(_loc1_[_loc4_]);
            _loc3_.newAddEventListener("event-click",onClick);
            this.addChild(_loc3_);
            items.push(_loc3_);
            _loc4_++;
         }
         Unify.displayRank(items,1,2,2,127,223);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("BUY",param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      override public function updateMoney() : void
      {
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.RecordNewManager;
import models.managers.UserModelManager;
import models.vo.module.ShopVo;
import models.vo.players.BagVO;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import modules.utils.prop.PropMessage;

class Item extends BasicView
{
   
   private var items:Array = [];
   
   private var txtRemain:TextField;
   
   private var vo:ShopVo;
   
   private var propMessage:PropMessage;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClipAt("zmYear10Item");
      this.propMessage = this.createPropBodyMessage(502,7);
      this.createItem();
      txtRemain = this.createTextField(606,2,54,21,"center",15,16766976,true);
      this.getBtn("btn").addEventListener("click",onClick);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:Object = {
         "goodsId":vo.id,
         "num":1
      };
      this.newDispatchEvent("event-click",_loc2_);
   }
   
   private function createItem() : void
   {
      var _loc3_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc1_:int = 5;
      _loc3_ = 0;
      while(_loc3_ < _loc1_)
      {
         _loc2_ = addMovieClipAt("zmYear10ItemChild");
         items.push(_loc2_);
         _loc3_++;
      }
      Unify.hide(items);
      Unify.displayRank(items,items.length,5);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as ShopVo;
      this.update();
   }
   
   public function update() : void
   {
      var _loc11_:int = 0;
      var _loc17_:MovieClip = null;
      var _loc14_:int = 0;
      var _loc5_:Prop = null;
      var _loc10_:int = 0;
      var _loc9_:int = 0;
      var _loc6_:Object = null;
      var _loc12_:int = 0;
      var _loc15_:int = 0;
      var _loc8_:Object = null;
      var _loc4_:int = 0;
      var _loc2_:Array = vo.changeID.split(";");
      var _loc16_:Array = vo.purchaseNum.split(";");
      var _loc1_:int = int(_loc2_.length);
      var _loc3_:Object = UserModelManager.getIns().getCurretPlayerInfo();
      var _loc13_:BagVO = _loc3_.itemsBag;
      _loc11_ = 0;
      while(_loc11_ < _loc1_)
      {
         _loc17_ = items[_loc11_];
         _loc14_ = int(_loc2_[_loc11_]);
         _loc5_ = new Prop(_loc14_);
         _loc17_.visible = true;
         _loc17_.container.removeChildren();
         _loc17_.container.addChild(_loc5_);
         _loc10_ = int(_loc16_[_loc11_]);
         _loc9_ = int(vo.changeID.split(";")[_loc11_]);
         _loc6_ = _loc13_.hasItemById(_loc9_);
         _loc12_ = int(_loc6_ == null ? 0 : _loc6_.count);
         _loc17_.txtNum.text = _loc12_ + "/" + _loc10_;
         _loc11_++;
      }
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(Number(vo.itemId),Number(vo.num)));
      this.addPropBodyEvent(propMessage);
      if(vo.purchaseMaxNum > 0)
      {
         _loc15_ = int(vo.purchaseMaxNum);
         _loc8_ = RecordNewManager.getIns().shopBuyNum;
         for(var _loc7_:String in _loc8_)
         {
            _loc14_ = int(_loc7_);
            _loc4_ = int(_loc8_[_loc7_]);
            if(_loc14_ == vo.id)
            {
               _loc15_ -= _loc4_;
               break;
            }
         }
         txtRemain.text = "剩余：" + _loc15_;
      }
      else
      {
         txtRemain.text = "";
      }
   }
}
