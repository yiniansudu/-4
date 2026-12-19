package modules.timeBoat
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.activity.model.ActivityModelManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class TimeBoatModule extends ModuleBasic
   {
      
      private var mcbtn:McButton;
      
      public function TimeBoatModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "timeBoat";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         createButton();
      }
      
      private function createBtnSetPos(param1:String, param2:int) : void
      {
         mcbtn = createMcButton(null,null,param1);
         mcbtn.newRemoveEventListener("event-down",onMoonHandler);
         mcbtn.newAddEventListener("event-up",onMoonHandler);
         mcbtn.name = param1;
         if(param2 > 0)
         {
            mcbtn.buttonmc.x = mainContent["btnBg" + param2].x;
            mcbtn.buttonmc.y = mainContent["btnBg" + param2].y;
         }
         else
         {
            mcbtn.buttonmc.visible = false;
         }
         mainContent.addChild(mcbtn.buttonmc);
      }
      
      private function createButton() : void
      {
         var _loc2_:ActivityVo = null;
         var _loc1_:int = 0;
         _loc1_ = 101;
         if(isOpen(_loc1_))
         {
            _loc2_ = ItemVoManager.getIns().getActivityById(_loc1_);
            createBtnSetPos("btn_tzxt",_loc2_.timePos);
         }
         _loc1_ = 248;
         if(isOpen(_loc1_))
         {
            _loc2_ = ItemVoManager.getIns().getActivityById(_loc1_);
            createBtnSetPos("btn_tzgm",_loc2_.timePos);
         }
         _loc1_ = 250;
         if(isOpen(_loc1_))
         {
            _loc2_ = ItemVoManager.getIns().getActivityById(_loc1_);
            createBtnSetPos("btn_tzpy",_loc2_.timePos);
         }
         _loc1_ = 260;
         if(isOpen(_loc1_))
         {
            _loc2_ = ItemVoManager.getIns().getActivityById(_loc1_);
            createBtnSetPos("btn_jjnl",_loc2_.timePos);
         }
         _loc1_ = 261;
         if(isOpen(_loc1_))
         {
            _loc2_ = ItemVoManager.getIns().getActivityById(_loc1_);
            createBtnSetPos("btn_jjzn",_loc2_.timePos);
         }
         _loc1_ = 262;
         if(isOpen(_loc1_))
         {
            _loc2_ = ItemVoManager.getIns().getActivityById(_loc1_);
            createBtnSetPos("btn_tzns",_loc2_.timePos);
         }
         _loc1_ = 264;
         if(isOpen(_loc1_))
         {
            _loc2_ = ItemVoManager.getIns().getActivityById(_loc1_);
            createBtnSetPos("btn_nssd",_loc2_.timePos);
         }
         _loc1_ = 473;
         if(isOpen(_loc1_))
         {
            _loc2_ = ItemVoManager.getIns().getActivityById(_loc1_);
            createBtnSetPos("btn_bsgy",_loc2_.timePos);
         }
      }
      
      private function isOpen(param1:int) : Boolean
      {
         return ActivityModelManager.getIns().activityIsOpenById(param1);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.backFunction(param1.currentTarget.name);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function get viewer() : MovieClip
      {
         return mainContent;
      }
      
      public function set viewvisible(param1:Boolean) : void
      {
         mainContent.visible = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

