package modules.chat.mvc.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.proxys.RequestProxy;
   import modules.chat.mvc.model.ChatModelManager;
   import modules.chat.utils.RTF.RichTextField;
   import modules.utils.MenuManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McScrollTextBar;
   import org.moon.utils.Scale9Image;
   
   public class OutputView extends InputView
   {
      
      private var btnAdd:McButton;
      
      private var btnRemove:McButton;
      
      private var background1:Scale9Image;
      
      private var orgHeight:int = 0;
      
      private var addHeight:int = 80;
      
      private var scrollBar:McScrollTextBar;
      
      public var txt:TextField;
      
      private var report:Object;
      
      private var isClick:Boolean;
      
      public function OutputView()
      {
         super();
         setTextFormat();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "chat";
         background1 = new Scale9Image(getMovieClip("output_panel"));
         this.addChild(background1);
         orgHeight = background1.height;
         background1.y = 80;
         btnAdd = createMcButton1(getMovieClip("btn_add"),0,86);
         btnRemove = createMcButton1(getMovieClip("btn_remove"),0,242);
         _text = new RichTextField();
         _text.setSize(277,174);
         this.addChild(_text);
         _text.x = 22;
         _text.y = 88;
         _text.autoScroll = true;
         _text.html = true;
         _text.callBack = callBack;
         createScroll();
         this.addEventListener("click",onClickMenu);
      }
      
      private function onClickMenu(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         if(isClick)
         {
            MenuManager.getIns().lookPersonMenu(this,["举报"]);
            MenuManager.getIns().backFunction = (function():*
            {
               var callBack:Function;
               return callBack = function(param1:Object):void
               {
                  var _loc2_:RequestProxy = new RequestProxy();
                  _loc2_.openModule("reportMessage",{
                     "type":1,
                     "data":report
                  });
               };
            })();
            isClick = false;
         }
      }
      
      private function callBack(param1:Object) : void
      {
         report = param1;
         isClick = true;
      }
      
      private function createScroll() : void
      {
         scrollBar = new McScrollTextBar();
         scrollBar.setSkin("scroll-up-over",getBitmap("scroll-up-over"));
         scrollBar.setSkin("scroll-up-down",getBitmap("scroll-up-down"));
         scrollBar.setSkin("scroll-up-up",getBitmap("scroll-up-up"));
         scrollBar.setSkin("scroll-body-over",getScale9Image("scroll-body-up"));
         scrollBar.setSkin("scroll-body-down",getScale9Image("scroll-body-up"));
         scrollBar.setSkin("scroll-body-up",getScale9Image("scroll-body-up"));
         scrollBar.setSkin("scroll-bar-over",getScale9Image("scroll-bar-over"));
         scrollBar.setSkin("scroll-bar-down",getScale9Image("scroll-bar-down"));
         scrollBar.setSkin("scroll-bar-up",getScale9Image("scroll-bar-up"));
         scrollBar.setSkin("scroll-down-over",getBitmap("scroll-down-over"));
         scrollBar.setSkin("scroll-down-down",getBitmap("scroll-down-down"));
         scrollBar.setSkin("scroll-down-up",getBitmap("scroll-down-up"));
         scrollBar.setSize(277,133);
         scrollBar.scrollTextTarget = _text.textfield;
         scrollBar.x = 1;
         scrollBar.y = 108;
         this.addChild(scrollBar);
      }
      
      private function getScale9Image(param1:String) : Scale9Image
      {
         return new Scale9Image(getBitmap(param1));
      }
      
      private function createMcButton1(param1:MovieClip, param2:int, param3:int) : McButton
      {
         var _loc4_:McButton = new McButton();
         _loc4_.buttonmc = param1;
         _loc4_.isButtonModel = true;
         _loc4_.addEvent();
         _loc4_.newAddEventListener("event-down",onClick1);
         this.addChild(param1);
         param1.x = param2;
         param1.y = param3;
         return _loc4_;
      }
      
      private function onClick1(param1:MoonEvent) : void
      {
         if(param1.currentTarget == btnAdd)
         {
            background1.height = orgHeight + addHeight;
            background1.y = 0;
            btnAdd.buttonmc.y = 4;
            _text.setSize(277,254);
            scrollBar.resetSize(215);
            scrollBar.y = 26;
            _text.y = 4;
            ChatModelManager.getIns().addHeight = 0;
         }
         else
         {
            background1.height = orgHeight;
            background1.y = 80;
            btnAdd.buttonmc.y = 84;
            _text.setSize(277,174);
            scrollBar.resetSize(133);
            scrollBar.y = 108;
            _text.y = 88;
            ChatModelManager.getIns().addHeight = addHeight;
         }
      }
      
      public function setVisible(param1:Boolean) : void
      {
         background1.visible = param1;
         btnAdd.buttonmc.visible = param1;
         btnRemove.buttonmc.visible = param1;
         scrollBar.visible = param1;
      }
   }
}

