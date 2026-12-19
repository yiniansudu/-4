package modules.skill
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.NewGuidManager;
   import models.managers.SkillModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class SkillModule extends ModuleBasic
   {
      
      private var tabbar:McTabBar;
      
      private var data:Object;
      
      private var flyBtnMc:MovieClip;
      
      public function SkillModule(param1:Object)
      {
         this.data = param1;
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         var _loc1_:Array = ["btn_zdjn","btn_bdjn"];
         if(checkFlySkill)
         {
            _loc1_.push("btn_fxjn");
         }
         tabbar = getMcTabBar(_loc1_,mainContent);
         if(data == null)
         {
            tabbar.tabbarIndex = 0;
         }
         else
         {
            tabbar.tabbarIndex = int(data);
         }
         updateSpirit();
      }
      
      public function updateRedPoint() : void
      {
         var _loc1_:Boolean = SkillModelManager.getIns().hasRed;
         var _loc2_:MovieClip = mainContent["btn_bdjn"];
         var _loc3_:Sprite = _loc2_.getChildByName("redPoint") as Sprite;
         if(_loc3_)
         {
            _loc2_.removeChild(_loc3_);
         }
         if(_loc1_)
         {
            _loc3_ = Unify.redPoint(5,5);
            _loc3_.name = "redPoint";
            _loc2_.addChild(_loc3_);
         }
      }
      
      override public function initialization() : void
      {
         this.moduleName = "skill";
         mainContent = getMovieClip("skill_panel");
         this.addChild(mainContent);
         initPlayerHead(true,new Point(16,0),new Point(117,0));
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.dispatchEvent(new Event("change"));
      }
      
      public function get tabBarIndex() : int
      {
         if(tabbar)
         {
            return tabbar.tabbarIndex;
         }
         return -1;
      }
      
      public function updateSpirit() : void
      {
         mainContent["txt_lh"].text = "" + UserModelManager.getIns().getCurretPlayerInfo().spirit;
         updateRedPoint();
      }
      
      private function get checkFlySkill() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(38);
         if(_loc2_.passNum > 0)
         {
            _loc1_ = true;
         }
         else
         {
            flyBtnMc = mainContent["btn_fxjn"];
            flyBtnMc.gotoAndStop(1);
            flyBtnMc.addEventListener("mouseOver",showTips);
            CreateComponent.displayObjectGrey(flyBtnMc);
         }
         return _loc1_;
      }
      
      protected function showTips(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(TipsManager.white(ItemVoManager.getIns().getTipsContentById(124)),flyBtnMc);
      }
      
      override public function destroy() : void
      {
         if(flyBtnMc)
         {
            flyBtnMc.removeEventListener("mouseOver",showTips);
            flyBtnMc = null;
         }
         super.destroy();
         NewGuidManager.getIns().remove();
      }
   }
}

