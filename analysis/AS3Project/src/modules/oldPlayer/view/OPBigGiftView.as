package modules.oldPlayer.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.MallVo;
   import models.vo.players.ItemVo;
   import modules.oldPlayer.model.OldPlayerProxy;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   
   public class OPBigGiftView extends OPShopView
   {
      
      protected var propMessage:PropMessage;
      
      protected var vo:MallVo;
      
      protected var numTxt:TextField;
      
      protected var priceTxt:TextField;
      
      protected var oldPriceTxt:TextField;
      
      public var maxNum:int;
      
      public function OPBigGiftView()
      {
         super();
      }
      
      override protected function render() : void
      {
         super.render();
      }
      
      override protected function initView() : void
      {
         mainPanel = addMovieClip("bigGift_panel");
      }
      
      override protected function initItem() : void
      {
         var _loc3_:int = 0;
         numTxt = this.createTextField(421,476,116,25,"center",18,0,false);
         oldPriceTxt = this.createTextField(285,384,195,58,"center",20,16777215);
         priceTxt = this.createTextField(482,384,195,58,"center",20,16776960);
         this.addChild(this.getMc("line"));
         propMessage = this.createPropBodyMessage(0,0,5);
         Unify.displayRank(propMessage.array,5,25,25,258,283);
         propMessage.propBodys[0].x = 455;
         propMessage.propBodys[0].y = 200;
         vo = Unify.vo(OldPlayerProxy.help.mallId,"Mall.xml");
         var _loc1_:Array = [vo.itemId];
         var _loc2_:Array = [1];
         _loc1_ = _loc1_.concat(vo.giveId.split(";"));
         _loc2_ = _loc2_.concat(vo.giveNum.split(";"));
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            propMessage.propBodys[_loc3_].addPropByItemVo(new ItemVo(_loc1_[_loc3_],_loc2_[_loc3_]));
            _loc3_++;
         }
         this.addPropBodyEvent(propMessage);
         oldPriceTxt.text = "原价：" + Unify.ticketUni(vo.originalPrice);
         priceTxt.text = "现价：" + Unify.ticketUni(vo.consumeYB);
         this.updateLimit();
      }
      
      override public function update() : void
      {
         this.updateLimit();
      }
      
      public function updateLimit() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = UserModelManager.getIns().getCurretPlayerInfo().specialItemBuyNum;
         maxNum = vo.purchaseMaxNum;
         if(_loc1_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               if(_loc1_[_loc2_].goodsId == vo.id)
               {
                  maxNum = vo.purchaseMaxNum - _loc1_[_loc2_].num;
               }
               _loc2_++;
            }
         }
         maxNum = maxNum > 0 ? maxNum : 0;
         numTxt.text = "限购" + maxNum + "次";
         if(maxNum == 0)
         {
            this.buttonIsGray(this.getBtn("btn_buy"),true);
         }
      }
      
      public function get param() : Object
      {
         return {
            "itemId":vo.id,
            "num":1,
            "name":vo.name,
            "price":vo.consumeYB
         };
      }
   }
}

