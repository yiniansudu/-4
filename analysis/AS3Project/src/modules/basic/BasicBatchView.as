package modules.basic
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class BasicBatchView extends BasicView
   {
      
      protected var mcNumberBar:McNumberBar;
      
      protected var totalPage:int = 1;
      
      protected var data:Object;
      
      protected var propMessage:PropMessage;
      
      public function BasicBatchView()
      {
         super();
      }
      
      public function ItemResolveView(param1:String) : void
      {
         this.moduleName = param1;
         this.mainPanel = this.addMovieClip("main_panel");
         this.addBtnEventByName("btn_close");
         this.addBtnEventByName("btnMax");
         this.addBtnEventByName("btnStart");
         createMcNumberBar();
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:String = param1.target.name;
         if(_loc2_ == "btnMax")
         {
            mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
         }
         else if(_loc2_ == "btnStart")
         {
            this.newDispatchEvent("event-click",_loc2_);
         }
         else
         {
            this.newDispatchEvent("event-click",_loc2_);
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         setPropMessage();
      }
      
      protected function setPropMessage() : void
      {
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createInputTextField(120,1,44,23,"none",16,16777215);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
         mcNumberBar.newAddEventListener("chage",onUpdatePage);
      }
      
      protected function onUpdatePage(param1:MoonEvent) : void
      {
      }
      
      public function setTotalPage(param1:int) : void
      {
         this.totalPage = param1;
         mcNumberBar.totalPage = totalPage;
         mcNumberBar.setCurrentPageAndUpdatePage(1);
      }
      
      public function getTotalPage() : int
      {
         return mcNumberBar.currentPage;
      }
      
      public function get param() : Object
      {
         return {};
      }
      
      override public function dispose() : void
      {
         this.removeBtnEventByName("btn_close");
         this.removeBtnEventByName("btnMax");
         this.removeBtnEventByName("btnStart");
         super.dispose();
      }
   }
}

