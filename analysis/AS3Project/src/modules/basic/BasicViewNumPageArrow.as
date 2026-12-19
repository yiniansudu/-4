package modules.basic
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   
   public class BasicViewNumPageArrow extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var lists:Array;
      
      protected var mcNumberBar:McNumberBar;
      
      protected var btnStart:McButton;
      
      protected var btnEnd:McButton;
      
      protected var numMc:MovieClip;
      
      public function BasicViewNumPageArrow()
      {
         super();
      }
      
      public function createMcNumberBar(param1:Number, param2:Number) : void
      {
         mcNumberBar = new McNumberBar();
         var _loc3_:TextField = TextManager.createTextField(72,6,32,23,"center",16,16776960);
         numMc = createNumMc();
         this.addChild(numMc);
         numMc.x = param1;
         numMc.y = param2;
         numMc.addChild(_loc3_);
         _loc3_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",numMc),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",numMc),"add");
         mcNumberBar.addTextItem(_loc3_);
         mcNumberBar.newAddEventListener("chage",onChangePage);
         btnStart = createMcButton("btn_start",numMc);
         btnEnd = createMcButton("btn_end",numMc);
      }
      
      private function createNumMc() : MovieClip
      {
         var _loc2_:MovieClip = new MovieClip();
         var _loc1_:MovieClip = MaterialManager.getIns().getMovieClip("btn_prev");
         var _loc6_:MovieClip = MaterialManager.getIns().getMovieClip("btn_next");
         var _loc4_:MovieClip = MaterialManager.getIns().getMovieClip("btn_prev_prev");
         var _loc5_:MovieClip = MaterialManager.getIns().getMovieClip("btn_next_next");
         var _loc3_:MovieClip = MaterialManager.getIns().getMovieClip("next_prev_page_bg");
         _loc1_.name = "btn_remove";
         _loc6_.name = "btn_add";
         _loc4_.name = "btn_start";
         _loc5_.name = "btn_end";
         _loc2_.addChild(_loc1_);
         _loc2_.addChild(_loc6_);
         _loc2_.addChild(_loc4_);
         _loc2_.addChild(_loc5_);
         _loc1_.x = 34;
         _loc6_.x = 109;
         _loc5_.x = 143;
         _loc2_.addChild(_loc3_);
         _loc3_.x = 67;
         return _loc2_;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(param1.currentTarget == btnStart)
         {
            mcNumberBar.setCurrentPageAndUpdatePage(1);
         }
         else if(param1.currentTarget == btnEnd)
         {
            mcNumberBar.setCurrentPageAndUpdatePage(mcNumberBar.totalPage);
         }
      }
      
      private function setStartEndBtn() : void
      {
         btnStart.buttonIsEnabled(true);
         btnEnd.buttonIsEnabled(true);
         if(mcNumberBar.currentPage == 1)
         {
            btnStart.buttonIsEnabled(false);
            if(mcNumberBar.totalPage == 1)
            {
               btnEnd.buttonIsEnabled(false);
            }
         }
         else if(mcNumberBar.currentPage == mcNumberBar.totalPage)
         {
            btnEnd.buttonIsEnabled(false);
         }
      }
      
      protected function onChangePage(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:IData = null;
         recordPage = int(param1.data) - 1;
         setStartEndBtn();
         Unify.hide(items);
         if(lists)
         {
            _loc4_ = 0;
            while(_loc4_ < onePageNum)
            {
               _loc3_ = _loc4_ + recordPage * onePageNum;
               if(_loc3_ < lists.length)
               {
                  _loc2_ = items[_loc4_];
                  DisplayObject(_loc2_).visible = true;
                  _loc2_.setData(lists[_loc3_]);
               }
               _loc4_++;
            }
         }
      }
   }
}

