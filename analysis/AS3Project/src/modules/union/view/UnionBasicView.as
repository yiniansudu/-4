package modules.union.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McPageBar;
   
   public class UnionBasicView extends BasicView
   {
      
      protected var listNum:int = 10;
      
      protected var buttons:Vector.<McButton> = new Vector.<McButton>();
      
      protected const PAGE_NUM:int = 9;
      
      protected var pageNum:int = 9;
      
      protected var half:int = Math.ceil(pageNum / 2);
      
      protected var current:int = 1;
      
      protected var total:int = 5;
      
      protected var mcPageBar:McPageBar;
      
      public function UnionBasicView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "union";
      }
      
      override protected function render() : void
      {
         if(mainPanel)
         {
            mainPanel.btn_close.removeEventListener("click",onClick);
            mainPanel.btn_close.addEventListener("click",onClick);
         }
      }
      
      public function setData(param1:Object) : void
      {
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget == mainPanel.btn_close)
         {
            this.newDispatchEvent("CLOSE_MAIN");
         }
      }
      
      protected function createPageBar(param1:int, param2:int) : McPageBar
      {
         var _loc8_:int = 0;
         var _loc4_:McButton = null;
         var _loc5_:TextField = null;
         removeMcPageBar();
         var _loc6_:McPageBar = new McPageBar();
         var _loc3_:McButton = new McButton();
         _loc3_.buttonmc = getMovieClip("btn_prev");
         var _loc9_:McButton = new McButton();
         _loc9_.buttonmc = getMovieClip("btn_next");
         _loc6_.addMcItem(_loc3_,"remove");
         _loc6_.addMcItem(_loc9_,"add");
         this.addChild(_loc3_.buttonmc);
         this.addChild(_loc9_.buttonmc);
         _loc3_.buttonmc.y = _loc9_.buttonmc.y = param2;
         _loc6_.totalPage = total;
         _loc6_.reset();
         _loc6_.newAddEventListener("nextPage",onNextPage);
         _loc6_.newAddEventListener("prevPage",onNextPage);
         pageNum = 9;
         if(total <= pageNum)
         {
            _loc3_.buttonmc.visible = false;
            _loc9_.buttonmc.visible = false;
            pageNum = total;
         }
         var _loc7_:Number = param1 - 40 * pageNum / 2;
         _loc8_ = 0;
         while(_loc8_ < pageNum)
         {
            _loc4_ = new McButton();
            _loc4_.setSkin("button-movieclip",getMovieClip("btn_num"));
            _loc4_.isButtonModel = true;
            _loc4_.addEvent();
            _loc4_.newAddEventListener("event-down",onNextPage2);
            this.addChild(_loc4_);
            _loc5_ = CreateComponent.createTextField(0,2,42,20,"center",16);
            _loc5_.name = "label";
            _loc4_.buttonmc.addChild(_loc5_);
            _loc4_.x = _loc7_ + _loc4_.buttonmc.width * _loc8_;
            _loc4_.y = param2 + 2;
            buttons.push(_loc4_);
            _loc8_++;
         }
         _loc3_.buttonmc.x = _loc7_ - _loc3_.buttonmc.width;
         _loc9_.buttonmc.x = _loc4_.x + _loc4_.buttonmc.width;
         onNextPage();
         return _loc6_;
      }
      
      protected function onNextPage(param1:MoonEvent = null) : void
      {
         if(param1 != null)
         {
            current = int(param1.data);
         }
         else
         {
            current = 1;
         }
         updateNextPage();
      }
      
      protected function onNextPage2(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         var _loc3_:TextField = _loc2_.buttonmc.getChildByName("label") as TextField;
         current = int(_loc3_.text);
         mcPageBar.currentPage = current;
         updateNextPage();
      }
      
      protected function updateNextPage() : void
      {
         var _loc3_:int = 0;
         var _loc1_:McButton = null;
         var _loc2_:TextField = null;
         _loc3_ = 0;
         while(_loc3_ < pageNum)
         {
            _loc1_ = buttons[_loc3_];
            _loc2_ = _loc1_.buttonmc.getChildByName("label") as TextField;
            if(current <= half)
            {
               _loc2_.text = String(_loc3_ + 1);
            }
            else if(current > total - half)
            {
               _loc2_.text = String(total - pageNum + _loc3_ + 1);
            }
            else
            {
               _loc2_.text = String(current - half + _loc3_ + 1);
            }
            _loc1_.isButtonModel = true;
            _loc1_.removeEvent();
            _loc1_.addEvent();
            _loc1_.buttonmc.gotoAndStop(1);
            _loc3_++;
         }
         if(current <= half)
         {
            _loc1_ = buttons[current - 1];
         }
         else if(current > total - half)
         {
            _loc1_ = buttons[pageNum - (total - current) - 1];
         }
         else
         {
            _loc1_ = buttons[half - 1];
         }
         _loc1_.isButtonModel = false;
         _loc1_.removeEvent();
         _loc1_.buttonmc.gotoAndStop(3);
      }
      
      protected function removeMcPageBar() : void
      {
         var _loc2_:int = 0;
         var _loc1_:McButton = null;
         if(mcPageBar)
         {
            mcPageBar.newRemoveEventListener("nextPage",onNextPage);
            mcPageBar.newRemoveEventListener("prevPage",onNextPage);
            mcPageBar.removeFromParent(true);
            mcPageBar = null;
         }
         _loc2_ = 0;
         while(_loc2_ < buttons.length)
         {
            _loc1_ = buttons[_loc2_];
            _loc1_.removeEvent();
            _loc1_.newRemoveEventListener("event-down",onNextPage2);
            if(_loc1_.buttonmc)
            {
               _loc1_.buttonmc.parent.removeChild(_loc1_.buttonmc);
            }
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         buttons.length = 0;
      }
      
      override public function dispose() : void
      {
         removeMcPageBar();
         buttons = null;
         if(mainPanel.btn_close)
         {
            mainPanel.btn_close.removeEventListener("click",onClick);
         }
         super.dispose();
      }
   }
}

