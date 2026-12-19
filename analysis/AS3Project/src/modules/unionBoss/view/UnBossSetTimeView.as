package modules.unionBoss.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.unionBoss.model.UnBossManager;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class UnBossSetTimeView extends BasicView
   {
      
      private var timeTabbar:McTabBar;
      
      private var ampmTabbar:McTabBar;
      
      private var circleArr:Array;
      
      private var selectArr:Array;
      
      private var txtTime:TextField;
      
      public function UnBossSetTimeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc5_:int = 0;
         this.moduleName = "unionBoss";
         mainPanel = getMovieClip("settime_panel");
         this.addChild(mainPanel);
         txtTime = CreateComponent.createTextField(329,420,280,25,"center",18,0,false);
         this.addChild(txtTime);
         var _loc4_:TextField = CreateComponent.createTextMultiline(325,122,280,55,"none",18,0,false);
         this.addChild(_loc4_);
         _loc4_.text = "请点击时间刻度进行设定,只能选择8点-22点为入侵时间！";
         selectArr = [];
         selectArr.push([7,8,9,10,11]);
         selectArr.push([0,1,2,3,4,5,6,7,8,9]);
         circleArr = [];
         _loc5_ = 1;
         while(_loc5_ <= 12)
         {
            circleArr.push("btn_" + _loc5_);
            _loc5_++;
         }
         timeTabbar = getMcTabBar(circleArr,mainPanel);
         ampmTabbar = getMcTabBar(["am","pm"],mainPanel);
         var _loc2_:int = Math.floor(Math.random() * 2);
         var _loc3_:Array = selectArr[_loc2_];
         var _loc1_:int = int(_loc3_[Math.floor(Math.random() * _loc3_.length)]);
         ampmTabbar.tabbarIndex = _loc2_;
         timeTabbar.tabbarIndex = _loc1_;
         trace(_loc4_.text);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:McTabBar = param1.currentTarget as McTabBar;
         if(_loc2_ == ampmTabbar)
         {
            checkTimeIsRight();
         }
         else
         {
            mainPanel.arrow.rotation = 30 * (timeTabbar.tabbarIndex - 2);
         }
         setSelectTime();
         updateTimeTxt();
      }
      
      private function checkTimeIsRight() : void
      {
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:int = ampmTabbar.tabbarIndex;
         var _loc4_:Array = selectArr[_loc2_];
         var _loc3_:Boolean = false;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(_loc4_[_loc5_] == timeTabbar.tabbarIndex)
            {
               _loc3_ = true;
            }
            _loc5_++;
         }
         if(_loc3_ == false)
         {
            _loc1_ = int(_loc4_[Math.floor(Math.random() * _loc4_.length)]);
            timeTabbar.tabbarIndex = _loc1_;
         }
      }
      
      private function setSelectTime() : void
      {
         var _loc1_:McButton = null;
         var _loc4_:int = 0;
         var _loc2_:int = ampmTabbar.tabbarIndex;
         var _loc3_:Array = selectArr[_loc2_];
         _loc4_ = 0;
         while(_loc4_ < circleArr.length)
         {
            _loc1_ = timeTabbar.getMcButtonByIndex(_loc4_);
            _loc1_.removeEvent();
            _loc1_.buttonmc.addEventListener("mouseOver",onMouseOver);
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = timeTabbar.getMcButtonByIndex(_loc3_[_loc4_]);
            _loc1_.buttonmc.removeEventListener("mouseOver",onMouseOver);
            _loc1_.addEvent();
            _loc4_++;
         }
         _loc1_ = timeTabbar.getMcButtonByIndex(timeTabbar.tabbarIndex);
         _loc1_.removeEvent();
         _loc1_.isButtonModel = false;
         _loc1_.buttonmc.gotoAndStop(3);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         TipsManager.getIns().showSimple(TipsManager.white("不在规定的时间范围内"),_loc2_);
      }
      
      private function updateTimeTxt() : void
      {
         var _loc3_:String = null;
         var _loc1_:int = 0;
         if(ampmTabbar.tabbarIndex == 0)
         {
            _loc3_ = "上午";
            _loc1_ = timeTabbar.tabbarIndex + 1;
         }
         else
         {
            _loc3_ = "下午";
            _loc1_ = timeTabbar.tabbarIndex + 1;
         }
         var _loc2_:String = TipsManager.black("涛杌将于星期六" + _loc3_) + "<font color=\'#E05423\'>" + _loc1_ + ":00</font>" + TipsManager.black("入侵");
         txtTime.htmlText = _loc2_;
      }
      
      public function get data() : Object
      {
         var _loc1_:int = UnBossManager.getIns().get24Time(ampmTabbar.tabbarIndex,timeTabbar.tabbarIndex);
         return {"time":_loc1_};
      }
      
      public function get warnStr() : String
      {
         return "确定设置联盟BOSS于星期六" + data.time + "点开启?";
      }
   }
}

