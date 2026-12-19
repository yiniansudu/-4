package org.moon.sun
{
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import org.moon.basic.BasicContent;
   import org.moon.event.MoonEvent;
   
   public class McNextPrevNumBar extends BasicContent
   {
      
      protected var pageNum:int = 9;
      
      protected var buttons:Vector.<McButton> = new Vector.<McButton>();
      
      protected var half:int = Math.ceil(pageNum / 2);
      
      protected var current:int = 1;
      
      protected var total:int = 5;
      
      protected var mcPageBar:McPageBar;
      
      public function McNextPrevNumBar()
      {
         super();
      }
      
      public function setData(param1:int) : void
      {
         total = param1;
      }
      
      public function setPageNum(param1:int) : void
      {
         pageNum = param1;
         half = Math.ceil(pageNum / 2);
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
      
      public function createPageBar(param1:int, param2:int) : void
      {
         var _loc8_:int = 0;
         var _loc4_:McButton = null;
         var _loc5_:TextField = null;
         removeMcPageBar();
         var _loc6_:McPageBar = new McPageBar();
         var _loc3_:McButton = new McButton();
         _loc3_.buttonmc = MaterialManager.getIns().getMovieClip("btn_prev");
         var _loc9_:McButton = new McButton();
         _loc9_.buttonmc = MaterialManager.getIns().getMovieClip("btn_next");
         _loc6_.addMcItem(_loc3_,"remove");
         _loc6_.addMcItem(_loc9_,"add");
         this.addChild(_loc3_.buttonmc);
         this.addChild(_loc9_.buttonmc);
         _loc3_.buttonmc.y = _loc9_.buttonmc.y = param2;
         _loc6_.totalPage = total;
         _loc6_.reset();
         _loc6_.newAddEventListener("nextPage",onNextPage);
         _loc6_.newAddEventListener("prevPage",onNextPage);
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
            _loc4_.setSkin("button-movieclip",MaterialManager.getIns().getMovieClip("button_num_bg"));
            _loc4_.isButtonModel = true;
            _loc4_.addEvent();
            _loc4_.newAddEventListener("event-down",onNextPage2);
            this.addChild(_loc4_);
            _loc5_ = CreateComponent.createTextField(0,4,31,20,"center",16);
            _loc5_.name = "label";
            _loc4_.buttonmc.addChild(_loc5_);
            _loc4_.x = _loc7_ + (_loc4_.buttonmc.width + 4) * _loc8_;
            _loc4_.y = param2 + 2;
            buttons.push(_loc4_);
            _loc8_++;
         }
         _loc3_.buttonmc.x = _loc7_ - _loc3_.buttonmc.width;
         _loc9_.buttonmc.x = _loc4_.x + _loc4_.buttonmc.width;
         onNextPage();
         mcPageBar = _loc6_;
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
         this.newDispatchEvent("change",current);
      }
      
      public function setCurrentPaget(param1:int) : void
      {
         current = param1;
         mcPageBar.currentPage = current;
         updateNextPage();
      }
      
      public function getCurrentPaget() : int
      {
         return current;
      }
      
      override public function dispose() : void
      {
         removeMcPageBar();
      }
   }
}

