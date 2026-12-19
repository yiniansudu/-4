package modules.neZhaNew
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.ActivityTaskManager;
   import models.vo.module.ActivityTaskDataVo;
   import modules.BasicModule;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class NeZhaNewModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      public function NeZhaNewModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         tabbar = this.getMcTabBar(["btn1","btn2","btn3","btn4"],mainPanel,false);
         tabbar.tabbarIndex = 0;
         this.createEndTimeText(553,517,300,NeZhaNewProxy.helpVo.activityId);
         update();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc2_:Sprite = null;
         var _loc3_:ActivityTaskDataVo = null;
         var _loc6_:Array = tabbar.buttonmcs;
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc5_];
            _loc2_ = _loc4_.red;
            if(!_loc2_)
            {
               _loc2_ = Unify.redPoint();
               _loc4_.addChild(_loc2_);
               _loc4_.red = _loc2_;
            }
            _loc2_.visible = false;
            _loc5_++;
         }
         if(NeZhaNewProxy.getBuffIsGet() == 0)
         {
            _loc6_[0].red.visible = true;
         }
         var _loc1_:Array = NeZhaNewProxy.fightTask;
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc3_ = ActivityTaskManager.getIns().getTaskDataVo(_loc1_[_loc5_].id);
            if(_loc3_ && _loc3_.canGetReward)
            {
               _loc6_[1].red.visible = true;
            }
            _loc5_++;
         }
         _loc1_ = NeZhaNewProxy.onlineTask;
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc3_ = ActivityTaskManager.getIns().getTaskDataVo(_loc1_[_loc5_].id);
            if(_loc3_ && _loc3_.canGetReward)
            {
               _loc6_[2].red.visible = true;
            }
            _loc5_++;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

