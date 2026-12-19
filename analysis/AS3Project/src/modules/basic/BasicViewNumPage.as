package modules.basic
{
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   import org.moon.sun.McTabBar;
   
   public class BasicViewNumPage extends BasicView
   {
      
      protected var onePageNum:int = 8;
      
      protected var pageNum:int = 9;
      
      protected var numPagebar:McTabBar;
      
      protected var recordPage:int = 0;
      
      protected var total:int = 0;
      
      protected var mcPageBar:McNextPrevNumBar;
      
      public function BasicViewNumPage()
      {
         super();
      }
      
      protected function createNumPageBar(param1:int, param2:int, param3:int) : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         this.total = param1;
         var _loc4_:int = Math.ceil(param1 / onePageNum);
         recordPage = 0;
         if(_loc4_ >= 2)
         {
            numPagebar = getNumMcTabBar(param2,param3,_loc4_);
            numPagebar.tabbarIndex = 0;
         }
         else
         {
            onNumTabBarHandler(null);
         }
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         if(numPagebar)
         {
            recordPage = numPagebar.tabbarIndex;
         }
         updateViewer(recordPage);
      }
      
      protected function updateViewer(param1:int) : void
      {
      }
      
      protected function removeMcPageBar() : void
      {
         if(mcPageBar)
         {
            mcPageBar.removeFromParent(true);
            mcPageBar = null;
         }
      }
      
      protected function createPageBar(param1:Number, param2:Number, param3:int) : McNextPrevNumBar
      {
         mcPageBar = new McNextPrevNumBar();
         mcPageBar.setPageNum(pageNum);
         mcPageBar.setData(param3);
         mcPageBar.createPageBar(param1,param2);
         return mcPageBar;
      }
      
      protected function createNextPrevNumPage(param1:int, param2:int) : void
      {
         removeMcPageBar();
         total = Math.ceil(total / onePageNum);
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(param1,param2,total);
               mcPageBar.newAddEventListener("change",onPageChange);
               this.addChild(mcPageBar);
            }
         }
         updateViewer(0);
      }
      
      protected function onPageChange(param1:MoonEvent) : void
      {
         recordPage = int(param1.data) - 1;
         this.updateViewer(recordPage);
      }
      
      protected function getIndex(param1:*) : int
      {
         return recordPage * onePageNum + param1;
      }
      
      override public function dispose() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
      }
   }
}

