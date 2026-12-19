package modules.moduleNotice
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.vo.module.ModuleNoticeVo;
   import models.vo.task.TaskInfoVo;
   import modules.BasicModule;
   import modules.moduleNotice.model.MNProxy;
   import modules.task.model.TaskModelManager;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class ModuleNoticeModule extends BasicModule
   {
      
      private var mcbtn:McButton;
      
      private var container:MovieClip;
      
      private var txt:TextField;
      
      private var icon:IconLoad;
      
      private var redPoint:Sprite;
      
      public function ModuleNoticeModule()
      {
         super(false);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         mcbtn = this.createMcButton("mcbtn",mainPanel);
         container = mcbtn.buttonmc;
         txt = this.createTextField(0,63,82,21,"center",14,16777113,true);
         container.addChild(txt);
         icon = new IconLoad();
         icon.x = 2;
         icon.y = -7;
         container.addChild(icon);
         redPoint = Unify.redPoint();
         redPoint.y = txt.y - 5;
         update();
      }
      
      public function update() : void
      {
         var _loc3_:Array = null;
         var _loc2_:Object = MNProxy.getCurrTask();
         var _loc1_:Boolean = false;
         if(_loc2_ == null)
         {
            _loc3_ = Unify.vos("ModuleNotice.xml");
            Unify.arraySortByParam(_loc3_,"order");
            _loc2_ = {"configVo":_loc3_[_loc3_.length - 1]};
            _loc1_ = true;
         }
         var _loc4_:ModuleNoticeVo = _loc2_.configVo;
         txt.text = _loc1_ ? "领取奖励" : _loc4_.title1;
         if(!updateRedPoint())
         {
            icon.load(icon.getIconUrlByType("moduleNotice",_loc4_.iconId));
         }
      }
      
      private function updateRedPoint() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:TaskInfoVo = null;
         var _loc2_:Array = Unify.vos("ModuleNotice.xml");
         Unify.arraySortByParam(_loc2_,"order");
         if(redPoint.parent)
         {
            container.removeChild(redPoint);
         }
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = TaskModelManager.getIns().getModuleNoticeData(_loc2_[_loc3_].id);
            if(_loc1_.taskState == 1)
            {
               icon.load(icon.getIconUrlByType("moduleNotice",_loc2_[_loc3_].iconId));
               container.addChild(redPoint);
               txt.text = "领取奖励";
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

