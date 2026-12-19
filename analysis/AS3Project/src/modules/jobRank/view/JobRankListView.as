package modules.jobRank.view
{
   import modules.basic.BasicView;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class JobRankListView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var datas:Object = {};
      
      protected var page:int;
      
      protected var type:*;
      
      protected var current:int;
      
      public function JobRankListView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.addCover(1);
      }
      
      override protected function initialization() : void
      {
         createItem();
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:RankItem = null;
         onePageNum = 8;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new RankItem(this,"jobRank");
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,252,190);
         Unify.hide(items);
      }
      
      public function setTypePage(param1:Object) : void
      {
         type = param1.type;
         page = param1.page;
         current = page;
         removeMcPageBar();
         var _loc2_:Array = datas[type] == null ? null : datas[type][page];
         if(_loc2_)
         {
            showList();
         }
         else
         {
            requestData();
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:Array = null;
         if(!datas.hasOwnProperty(type))
         {
            datas[type] = {};
         }
         if(param1.hasOwnProperty("type"))
         {
            type = param1.type;
         }
         if(param1.hasOwnProperty("page"))
         {
            page = param1.page;
         }
         datas[type]["total"] = param1.maxCount;
         datas[type][page] = param1.rows;
         var _loc2_:int = 0;
         while(param1.rows.length > 8)
         {
            if(param1.rows.length > 8)
            {
               _loc3_ = param1.rows.splice(0,8);
               datas[type][page + _loc2_] = _loc3_;
            }
            _loc2_++;
            if(param1.rows.length <= 8)
            {
               datas[type][page + _loc2_] = param1.rows;
            }
         }
         showList();
      }
      
      protected function showList() : void
      {
         total = datas[type]["total"];
         total = Math.ceil(total / onePageNum);
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(560,486,total);
               mcPageBar.newAddEventListener("change",onPageChange);
               this.addChild(mcPageBar);
            }
         }
         updateNextPage();
      }
      
      override protected function onPageChange(param1:MoonEvent) : void
      {
         var _loc2_:int = mcPageBar.tabIndex;
         if(datas[type][_loc2_ + 1])
         {
            requestData();
         }
         else
         {
            updateNextPage();
         }
      }
      
      protected function updateNextPage() : void
      {
         if(mcPageBar)
         {
            current = mcPageBar.getCurrentPaget();
         }
         updateViewer(current);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:RankItem = null;
         Unify.hide(items);
         var _loc6_:Array = datas[type][param1];
         var _loc2_:int = param1 - 1;
         if(_loc6_)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc6_.length)
            {
               _loc4_ = _loc5_ + _loc2_ * onePageNum;
               _loc3_ = items[_loc5_];
               _loc3_.visible = true;
               _loc3_.setData(_loc6_[_loc5_]);
               _loc5_++;
            }
         }
         else
         {
            requestData();
         }
      }
      
      protected function requestData() : void
      {
         var _loc1_:int = mcPageBar != null ? mcPageBar.getCurrentPaget() : current;
         this.newDispatchEvent("change",{
            "type":type,
            "page":_loc1_
         });
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BasicView = null;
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
         datas = null;
         super.dispose();
      }
   }
}

