package modules.activity.view
{
   import flash.display.MovieClip;
   import models.configs.CommonConfig;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class QixiView extends EveryDayCopyView
   {
      
      private var tabMcBar:McTabBar;
      
      private var dataDic:Object = {
         1:{
            "ids":[159,160],
            "btnName":"btn_qx_"
         },
         2:{
            "ids":[440,441],
            "btnName":"btn_rw_"
         }
      };
      
      private var btnName:String;
      
      private var ids:Array = [171,172];
      
      public function QixiView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         ids = dataDic[CommonConfig.qixiZhongqiu].ids;
         btnName = dataDic[CommonConfig.qixiZhongqiu].btnName;
         overrideRender();
         createTarBar();
         offsetX();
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
      }
      
      private function offsetX() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 30;
         mainPanel["btn_zctz"].x += _loc1_;
         mainPanel["btn_zdfb"].x += _loc1_;
         mainPanel["btn_jrfb"].x += _loc1_;
         text.x += _loc1_;
         container.x += _loc1_;
         _loc2_ = 0;
         while(_loc2_ < propNum)
         {
            propMessage.propBodys[_loc2_].x += _loc1_;
            _loc2_++;
         }
      }
      
      private function createTarBar() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:McButton = null;
         tabMcBar = new McTabBar();
         _loc3_ = 1;
         while(_loc3_ <= 2)
         {
            _loc2_ = getMovieClip(btnName + _loc3_);
            _loc2_.x = 136;
            _loc2_.y = 40 + 100 * _loc3_;
            mainPanel.addChild(_loc2_);
            _loc1_ = new McButton();
            _loc1_.buttonmc = _loc2_;
            tabMcBar.addMcItem(_loc1_);
            _loc3_++;
         }
         tabMcBar.newAddEventListener("change",onTabbarChange);
         tabMcBar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc3_:int = tabMcBar.tabbarIndex;
         var _loc2_:int = int(ids[_loc3_]);
         if(_loc2_ == -1)
         {
            CreateComponent.createAutoWarnBar("暂未开放");
            return;
         }
         text.y -= txtY;
         setData(_loc2_);
      }
      
      override public function setData(param1:Object) : void
      {
         removeLoadAction();
         super.setData(param1);
      }
   }
}

