package modules.notice
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.NoticeVo;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import org.moon.ScrollBar;
   
   public class NoticeModule extends ModuleBasic
   {
      
      public var text:TextField;
      
      private var scrollBar:ScrollBar;
      
      public function NoticeModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "notice";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         text = CreateComponent.createTextMultiline(200,155,525,330,"none",18);
         text.mouseEnabled = true;
         mainContent.addChild(text);
         var _loc2_:NoticeVo = ItemVoManager.getIns().noticeVos[0];
         var _loc1_:String = "<textformat leading=\'3\'><font color=\'#FF6600\'>" + _loc2_.title + "</font><br></textformat>";
         _loc1_ = _loc1_ + "<font color=\'#FFFFFF\'>" + _loc2_.content + "</font><br>";
         _loc1_ = _loc1_ + "<font color=\'#FFFF00\'><u><a href=\'" + _loc2_.url + "\' target=\'_blank\'>【前往群组查看详情】</a></u></font>";
         _loc1_ = "<textformat leading=\'3\'>" + _loc1_ + "</textformat>";
         text.htmlText = _loc1_;
         scrollBar = CreateComponent.createScroll(null,text.x + text.width,text.y,525,320,text);
         this.addChild(scrollBar);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         this.scrollBar.removeFromParent(true);
         this.scrollBar = null;
         this.text = null;
         super.destroy();
      }
   }
}

