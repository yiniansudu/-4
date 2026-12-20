package modules.mall.view
{
   import models.vo.module.MallVo;
   import modules.basic.BasicViewNumPage;
   import modules.mall.model.MallModelManager;
   
   public class MallBasicView extends BasicViewNumPage
   {
      
      protected var buyItems:Vector.<BuyItem> = new Vector.<BuyItem>();
      
      protected var vos:Vector.<MallVo>;
      
      public function MallBasicView()
      {
         super();
      }
      
      protected function showBuyItem(param1:int = 1) : void
      {
         var _loc5_:BuyItem = null;
         if(param1 == 1)
         {
            onePageNum = 9;
         }
         else
         {
            onePageNum = 6;
         }
         var _loc6_:int = 0;
         var _loc4_:int = 3;
         var _loc2_:int = 1;
         var _loc3_:int = 3;
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc5_ = new BuyItem();
            this.addChild(_loc5_);
            buyItems.push(_loc5_);
            if(param1 == 1)
            {
               _loc5_.x = 84 + int(_loc6_ % _loc4_) * (_loc2_ + _loc5_.width);
               _loc5_.y = 113 + int(_loc6_ / _loc4_) * (_loc3_ + _loc5_.height);
            }
            else
            {
               _loc4_ = 2;
               _loc5_.x = 345 + int(_loc6_ % _loc4_) * (_loc2_ + _loc5_.width);
               _loc5_.y = 113 + int(_loc6_ / _loc4_) * (_loc3_ + _loc5_.height);
            }
            _loc6_++;
         }
      }
      
      protected function setMallVo(param1:Vector.<MallVo>) : void
      {
         this.vos = param1;
      }
      
      protected function createNumPageBarNew(param1:int = 640, param2:int = 517) : void
      {
         recordPage = 0;
         total = this.vos.length;
         pageNum = 10;
         createNextPrevNumPage(param1,param2);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         onNumPageHandler(param1);
      }
      
      protected function onNumPageHandler(param1:int = 0) : void
      {
         var _loc3_:BuyItem = null;
         var _loc4_:int = 0;
         removeBuyItem();
         var _loc2_:Vector.<MallVo> = MallModelManager.getIns().getCurrentPageVector(vos,onePageNum,param1);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            if(_loc4_ < onePageNum)
            {
               _loc3_ = buyItems[_loc4_];
               _loc3_.mallVo = _loc2_[_loc4_];
               _loc3_.visible = true;
            }
            _loc4_++;
         }
         this.updateNext();
      }
      
      protected function updateNext() : void
      {
      }
      
      public function update() : void
      {
         createNumPageBarNew();
      }
      
      public function updateSeek(param1:String) : void
      {
      }
      
      protected function removeBuyItem() : void
      {
         for each(var _loc1_:BuyItem in buyItems)
         {
            _loc1_.visible = false;
         }
      }
      
      public function getBuyItems() : Vector.<BuyItem>
      {
         return buyItems;
      }
      
      override public function dispose() : void
      {
         for each(var _loc1_:BuyItem in buyItems)
         {
            _loc1_.removeFromParent(true);
            _loc1_ = null;
         }
         buyItems.length = 0;
         buyItems = null;
         super.dispose();
      }
   }
}

