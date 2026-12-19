package modules.mall.view
{
   import flash.display.MovieClip;
   import models.vo.module.MallVo;
   import modules.mall.model.MallModelManager;
   
   public class MallWingView extends MallBasicView
   {
      
      private var mvos:Array = [];
      
      public function MallWingView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var i:int;
         this.moduleName = "mall";
         showBuyItem(2);
         setMallVo(MallModelManager.getIns().wingVos);
         i = 0;
         while(i < vos.length)
         {
            mvos.push(vos[i]);
            i = i + 1;
         }
         mvos.sort(function(param1:MallVo, param2:MallVo):Number
         {
            var _loc5_:Number = MallModelManager.getIns().canBuyCheck(param1,false) ? 0 : 1;
            var _loc4_:Number = MallModelManager.getIns().canBuyCheck(param2,false) ? 0 : 1;
            if(_loc5_ == 0 && _loc5_ == _loc4_)
            {
               return param1.order - param2.order;
            }
            return _loc5_ - _loc4_;
         });
      }
      
      override protected function onNumPageHandler(param1:int = 0) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BuyItem = null;
         var _loc2_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < buyItems.length)
         {
            _loc3_ = buyItems[_loc4_];
            _loc3_.visible = false;
            _loc2_ = param1 * onePageNum + _loc4_;
            if(_loc2_ < mvos.length)
            {
               _loc3_.mallVo = mvos[_loc2_];
               _loc3_.visible = true;
            }
            _loc4_++;
         }
         this.updateNext();
      }
      
      override protected function updateNext() : void
      {
         var _loc3_:int = 0;
         var _loc2_:BuyItem = null;
         var _loc1_:MovieClip = null;
         _loc3_ = 0;
         while(_loc3_ < buyItems.length)
         {
            _loc2_ = buyItems[_loc3_];
            _loc2_.setBtnVisible(true);
            if(!_loc2_.getMainPanel().ownIcon)
            {
               _loc1_ = this.getMovieClip("ownIcon");
               _loc1_.x = 224;
               _loc1_.y = 30;
               _loc2_.getMainPanel().ownIcon = _loc1_;
               _loc2_.addChild(_loc1_);
            }
            _loc1_ = _loc2_.getMainPanel().ownIcon;
            if(_loc2_.visible)
            {
               _loc1_.visible = !MallModelManager.getIns().canBuyCheck(_loc2_.mallVo,false);
               _loc2_.setBtnVisible(!_loc1_.visible);
            }
            _loc3_++;
         }
      }
   }
}

