package modules.chat
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import modules.ModuleBasic;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabButton;
   
   public class ChatModule extends ModuleBasic
   {
      
      public var mcTabBtn:McTabButton;
      
      private var red:Sprite;
      
      public function ChatModule()
      {
         super(false);
      }
      
      override public function initialization() : void
      {
         this.moduleName = "chat";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         mainContent.y = 170;
         mcTabBtn = new McTabButton();
         mcTabBtn.buttonmc = mainContent.arrow;
         mcTabBtn.isButtonModel = true;
         mcTabBtn.addEvent();
         mcTabBtn.newAddEventListener("event-down",onArrow);
         Unify.noShow(this);
         red = Unify.redPoint(18,28);
         mainContent.arrow.addChild(red);
         red.visible = false;
      }
      
      private function onArrow(param1:MoonEvent = null) : void
      {
         red.visible = false;
         if(mcTabBtn.currentPage == 0)
         {
            mainContent.x = 0;
         }
         else
         {
            mainContent.x = mainContent.arrow.width - mainContent.width;
         }
         this.backFunction && this.backFunction(mcTabBtn.currentPage);
      }
      
      public function windowMin() : void
      {
         if(mcTabBtn.currentPage == 0)
         {
            mcTabBtn.currentPage = 1;
            onArrow();
         }
      }
      
      public function windowMax() : void
      {
         if(mcTabBtn.currentPage == 1)
         {
            mcTabBtn.currentPage = 0;
            onArrow();
         }
      }
      
      public function updateRed() : void
      {
         if(mcTabBtn.currentPage == 1)
         {
            red.visible = true;
         }
      }
      
      public function get mainView() : MovieClip
      {
         return mainContent;
      }
      
      public function devChatInit() : void
      {
         mcTabBtn.buttonmc.visible = true;
         windowMin();
      }
   }
}

