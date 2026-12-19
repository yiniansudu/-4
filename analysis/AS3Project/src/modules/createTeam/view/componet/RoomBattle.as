package modules.createTeam.view.componet
{
   import modules.utils.IconLoad;
   import org.moon.sun.McTabBar;
   
   public class RoomBattle extends RoomSet
   {
      
      private var tabbar:McTabBar;
      
      private var data:Object;
      
      public function RoomBattle(param1:String)
      {
         super(param1);
      }
      
      override protected function initView() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IconLoad = null;
         this.mainPanel = this.addMovieClip("roomBattle");
         this.addBtnEventByName("btnSure");
         this.addBtnEventByName("btnCancel");
         tabbar = this.getMcTabBar(["btn1","btn2","btn3"],mainPanel);
         _loc2_ = 1;
         while(_loc2_ <= 3)
         {
            _loc1_ = new IconLoad();
            mainPanel["btn" + _loc2_].addChildAt(_loc1_,0);
            mainPanel["btn" + _loc2_].iconLoad = _loc1_;
            _loc2_++;
         }
      }
      
      override public function setData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc3_:IconLoad = null;
         var _loc4_:String = null;
         this.data = param1;
         var _loc2_:Array = param1.childIcons;
         _loc5_ = 1;
         while(_loc5_ <= 3)
         {
            _loc3_ = mainPanel["btn" + _loc5_].iconLoad;
            _loc4_ = _loc2_[_loc5_ - 1];
            _loc3_.load(_loc3_.getIconUrlByType("createTeam",_loc4_));
            _loc5_++;
         }
         tabbar.tabbarIndex = param1.select;
      }
      
      override protected function onSure() : void
      {
         this.sendMessage();
      }
      
      override protected function get param() : Object
      {
         return {"id":data.childIds[tabbar.tabbarIndex]};
      }
   }
}

