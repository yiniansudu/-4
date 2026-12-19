package modules.basic
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.managers.UserModelManager;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class BasicViewRoleHead extends BasicView
   {
      
      protected var _p1mc:McButton;
      
      protected var _p2mc:McButton;
      
      protected var array:Array = [];
      
      protected var tabBar:McTabBar;
      
      public function BasicViewRoleHead()
      {
         super();
      }
      
      public function createRoleHead(param1:Point, param2:Point) : void
      {
         if(UserModelManager.getIns().playerUserVo2)
         {
            initPlayerHead(false,param1,param2);
            createMcTabBar();
         }
      }
      
      protected function createMcTabBar() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:McButton = null;
         tabBar = new McTabBar();
         _loc3_ = 0;
         while(_loc3_ < array.length)
         {
            _loc2_ = array[_loc3_];
            _loc1_ = new McButton();
            _loc1_.buttonmc = _loc2_;
            tabBar.addMcItem(_loc1_);
            _loc3_++;
         }
         tabBar.tabbarIndex = 0;
         tabBar.newAddEventListener("change",onTabbarChange);
      }
      
      public function initPlayerHeadP1(param1:Point) : void
      {
         _p1mc = new McButton();
         _p1mc.buttonmc = MaterialManager.getIns().getMovieClip("role_head_panel");
         _p1mc.buttonmc.txt_dj.text = UserModelManager.getIns().playerUserVo1.level + "";
         _p1mc.buttonmc.pMc.stop();
         addHead(_p1mc.buttonmc.roleMc,UserModelManager.getIns().playerUserVo1.charID);
         _p1mc.buttonmc.x = param1.x;
         _p1mc.buttonmc.y = param1.y;
         _p1mc.addEvent();
         _p1mc.isButtonModel = true;
         _p1mc.newAddEventListener("event-up",onClickHeadP1);
         this.addChild(_p1mc.buttonmc);
      }
      
      protected function initPlayerHead(param1:Boolean = false, param2:Point = null, param3:Point = null) : void
      {
         _p1mc = new McButton();
         _p1mc.buttonmc = MaterialManager.getIns().getMovieClip("role_head_panel");
         _p1mc.buttonmc.txt_dj.text = UserModelManager.getIns().playerUserVo1.level + "";
         _p1mc.buttonmc.pMc.stop();
         addHead(_p1mc.buttonmc.roleMc,UserModelManager.getIns().playerUserVo1.charID);
         _p1mc.buttonmc.x = param2.x;
         _p1mc.buttonmc.y = param2.y;
         this.addChild(_p1mc.buttonmc);
         if(UserModelManager.getIns().playerUserVo2)
         {
            _p2mc = new McButton();
            _p2mc.buttonmc = MaterialManager.getIns().getMovieClip("role_head_panel");
            _p2mc.buttonmc.txt_dj.text = UserModelManager.getIns().playerUserVo2.level + "";
            _p2mc.buttonmc.pMc.gotoAndStop(2);
            addHead(_p2mc.buttonmc.roleMc,UserModelManager.getIns().playerUserVo2.charID);
            _p2mc.buttonmc.x = param3.x;
            _p2mc.buttonmc.y = param3.y;
            this.addChild(_p2mc.buttonmc);
            _p1mc.buttonmc.visible = true;
            _p2mc.buttonmc.visible = true;
         }
         else
         {
            _p1mc.buttonmc.visible = false;
            if(_p2mc)
            {
               _p2mc.buttonmc.visible = false;
            }
         }
         if(param1)
         {
            _p1mc.buttonmc.visible = true;
         }
         array.push(_p1mc.buttonmc,_p2mc.buttonmc);
      }
      
      private function addHead(param1:MovieClip, param2:int) : void
      {
         var _loc3_:MovieClip = MaterialManager.getIns().getMovieClip("role_circle_head");
         _loc3_.gotoAndStop(Unify.getRoleType(param2));
         param1.addChild(_loc3_);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",tabBar.tabbarIndex);
      }
      
      protected function onClickHeadP1(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      public function set tabbarIndex(param1:int) : void
      {
         tabBar && (tabBar.tabbarIndex = param1);
      }
      
      override public function dispose() : void
      {
         array.length = 0;
         array = null;
         if(tabBar)
         {
            tabBar.newRemoveEventListener("change",onTabbarChange);
            tabBar.dispose();
            tabBar = null;
         }
         else if(_p1mc)
         {
            _p1mc.newRemoveEventListener("event-up",onClickHeadP1);
            _p1mc.dispose();
            _p1mc = null;
         }
      }
   }
}

