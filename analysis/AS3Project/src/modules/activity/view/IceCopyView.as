package modules.activity.view
{
   import com.game.net.AssetItem;
   import flash.utils.setTimeout;
   import models.managers.LevelModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class IceCopyView extends EveryDayCopyView
   {
      
      private var tabMcBarLeft:McTabBar;
      
      private var tabMcBar:McTabBar;
      
      private var tabMcBar2:McTabBar;
      
      private var tabMcBar3:McTabBar;
      
      private var tabMcBar4:McTabBar;
      
      private var ids:Array = [4,22,57];
      
      private var id2s:Array = [900,912,913,914];
      
      private var id3s:Array = [928,929,930,931];
      
      private var id4s:Array = [1118,1119,1120,1121];
      
      public function IceCopyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("ice_copy_panel");
         createPropMessage();
         overrideRender();
         createTarBar();
         offsetX();
         this.createTitleText(280,456,480,"",295,"left",16,16777215,true);
      }
      
      protected function overrideRender() : void
      {
         container = mainPanel["container"];
         this.addChild(mainPanel);
         btnfrfb = new McButton();
         btnfrfb.buttonmc = mainPanel["btn_jrfb"];
         btnfrfb.isButtonModel = true;
         btnfrfb.addEvent();
         btnfrfb.newAddEventListener("event-up",onMouseUp);
         text = CreateComponent.createTextField(241,310,240,30,"left",20,16776960);
         mainPanel.addChild(text);
         this.createButtonTime(672,152);
      }
      
      private function offsetX() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 30;
         mainPanel["btn_zctz"].x += _loc1_;
         mainPanel["btn_zdfb"].x += _loc1_;
         mainPanel["btn_jrfb"].x += _loc1_;
         text.x += _loc1_;
         _loc2_ = 0;
         while(_loc2_ < propNum)
         {
            propMessage.propBodys[_loc2_].x += _loc1_;
            _loc2_++;
         }
      }
      
      private function createTarBar() : void
      {
         var _loc2_:int = 0;
         tabMcBarLeft = this.getMcTabBar(["btn_01","btn_02","btn_03","btn_04"],mainPanel);
         tabMcBar = this.getMcTabBar(["btn_11","btn_12","btn_13"],mainPanel);
         var _loc1_:Array = ["btn_21","btn_22","btn_23","btn_24"];
         tabMcBar2 = this.getMcTabBar(_loc1_,mainPanel);
         _loc1_ = ["btn_31","btn_32","btn_33","btn_34"];
         tabMcBar3 = this.getMcTabBar(_loc1_,mainPanel);
         _loc1_ = ["btn_41","btn_42","btn_43","btn_44"];
         tabMcBar4 = this.getMcTabBar(_loc1_,mainPanel);
         tabMcBarLeft.newAddEventListener("change",onTabbarChange);
         tabMcBarLeft.tabbarIndex = 0;
         tabMcBar.newAddEventListener("change",onTabbarChange);
         tabMcBar.tabbarIndex = 0;
         tabMcBar2.newAddEventListener("change",onTabbarChange);
         tabMcBar3.newAddEventListener("change",onTabbarChange);
         tabMcBar4.newAddEventListener("change",onTabbarChange);
         _loc2_ = 0;
         while(_loc2_ < tabMcBar2.mcButtons.length)
         {
            tabMcBar2.mcButtons[_loc2_].y = tabMcBar.mcButtons[0].y;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < tabMcBar3.mcButtons.length)
         {
            tabMcBar3.mcButtons[_loc2_].y = tabMcBar.mcButtons[0].y;
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < tabMcBar4.mcButtons.length)
         {
            tabMcBar4.mcButtons[_loc2_].y = tabMcBar.mcButtons[0].y;
            _loc2_++;
         }
      }
      
      override public function setParam(param1:Object) : void
      {
         var ts:Array;
         var ts0:int;
         var ts1:int;
         var param:Object = param1;
         trace(param);
         if(param && param.tabar)
         {
            ts = param.tabar.split("-");
            ts0 = int(ts[0]);
            ts1 = int(ts[1]);
            tabMcBarLeft.tabbarIndex = ts0;
            setTimeout(function():void
            {
               switch(ts0)
               {
                  case 0:
                     tabMcBar.tabbarIndex = ts1;
                     break;
                  case 1:
                     tabMcBar2.tabbarIndex = ts1;
                     break;
                  case 2:
                     tabMcBar3.tabbarIndex = ts1;
                     break;
                  case 3:
                     tabMcBar4.tabbarIndex = ts1;
               }
            },200);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:McTabBar = param1.currentTarget as McTabBar;
         if(_loc4_ == tabMcBarLeft)
         {
            Unify.hide(tabMcBar.mcButtons);
            Unify.hide(tabMcBar2.mcButtons);
            Unify.hide(tabMcBar3.mcButtons);
            Unify.hide(tabMcBar4.mcButtons);
            if(_loc4_.tabbarIndex == 0)
            {
               Unify.show(tabMcBar.mcButtons);
               tabMcBar.tabbarIndex = 0;
            }
            else if(_loc4_.tabbarIndex == 1)
            {
               Unify.show(tabMcBar2.mcButtons);
               tabMcBar2.tabbarIndex = 0;
            }
            else if(_loc4_.tabbarIndex == 2)
            {
               Unify.show(tabMcBar3.mcButtons);
               tabMcBar3.tabbarIndex = 0;
            }
            else if(_loc4_.tabbarIndex == 3)
            {
               Unify.show(tabMcBar4.mcButtons);
               tabMcBar4.tabbarIndex = 0;
            }
         }
         else if(_loc4_ == tabMcBar)
         {
            _loc3_ = _loc4_.tabbarIndex;
            _loc2_ = int(ids[_loc3_]);
            setData(_loc2_);
         }
         else if(_loc4_ == tabMcBar2)
         {
            _loc3_ = _loc4_.tabbarIndex;
            _loc2_ = int(id2s[_loc3_]);
            setData(_loc2_);
         }
         else if(_loc4_ == tabMcBar3)
         {
            _loc3_ = _loc4_.tabbarIndex;
            _loc2_ = int(id3s[_loc3_]);
            setData(_loc2_);
         }
         else if(_loc4_ == tabMcBar4)
         {
            _loc3_ = _loc4_.tabbarIndex;
            _loc2_ = int(id4s[_loc3_]);
            setData(_loc2_);
         }
      }
      
      override protected function addComplete() : void
      {
         this.removeCover();
      }
      
      override public function setData(param1:Object) : void
      {
         this.addCover(5);
         removeLoadAction();
         super.setData(param1);
         text.y = 370;
         var _loc2_:int = LevelModelManager.getIns().getShareDungeonNum(vo.dungeonId);
         text.text = "今日可挑战次数:" + _loc2_;
         if(_loc2_ <= 0)
         {
            btnfrfb.buttonmc.visible = false;
            mainPanel.btn_zctz.visible = true;
            text.appendText(" 可花费" + pointTicket + "点券再次挑战");
         }
      }
      
      override protected function onComplete(... rest) : void
      {
         removeLoadAction();
         removeIcon();
         var _loc2_:AssetItem = rest[0];
         icon = _loc2_.bitmap;
         addIcon();
      }
      
      override protected function addIcon() : void
      {
         if(container && icon)
         {
            container.addChild(icon);
         }
         addComplete();
      }
   }
}

