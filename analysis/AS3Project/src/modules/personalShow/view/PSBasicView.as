package modules.personalShow.view
{
   import models.vo.players.BagVO;
   import modules.basic.BasicViewNumPage;
   import modules.personalShow.model.PSDataManager;
   import modules.utils.Unify;
   
   public class PSBasicView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var datas:Array = [];
      
      protected var listNum:int;
      
      protected var bagVo:BagVO;
      
      public function PSBasicView()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      public function setData(param1:Object) : void
      {
         datas = [];
         bagVo = PSDataManager.getIns().getBag(int(param1)) as BagVO;
         bagVo.iterator.reset();
         while(bagVo.iterator.hasNext())
         {
            datas.push(bagVo.iterator.next());
         }
         this.total = datas.length;
         this.sortDatas();
         this.createNumPage();
      }
      
      protected function sortDatas() : void
      {
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PSBasicItem = null;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = this.getItem();
            this.addChild(_loc1_);
            this.items.push(_loc1_);
            _loc2_++;
         }
      }
      
      protected function getItem() : PSBasicItem
      {
         return new PSBasicItem();
      }
      
      protected function createNumPage() : void
      {
         listNum = onePageNum;
         this.createNumPageBar(total,470,492);
         this.updateNextPage();
      }
      
      protected function updateNextPage() : void
      {
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:PSBasicItem = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = _loc5_ + param1 * listNum;
            if(_loc4_ < datas.length)
            {
               _loc3_ = datas[_loc4_];
               _loc2_ = items[_loc5_];
               _loc2_.visible = true;
               _loc2_.setData(_loc3_);
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PSBasicItem = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

