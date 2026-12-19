package modules.walkNumber
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropMessage;
   import modules.walkNumber.model.WalkNumberManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class WalkNumberModule extends BasicModule
   {
      
      protected var container:MovieClip;
      
      protected var gameBg:MovieClip;
      
      protected var saizi:MovieClip;
      
      protected var saiziAnimation:MovieClip;
      
      private var propMessage:PropMessage;
      
      private var timeTxt:TextField;
      
      private var remainTxt:TextField;
      
      private var tabbar:McTabBar;
      
      private var paramData:Object;
      
      public function WalkNumberModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         container = this.getMc("container");
         gameBg = this.getMc("gameBg");
         saizi = this.getMc("saizi");
         saiziAnimation = this.getMc("saiziAnimation");
         super.render();
         timeTxt = CreateComponent.createTextField(633,370,215,27,"center",20,16777164);
         mainContent.addChild(timeTxt);
         remainTxt = CreateComponent.createTextField(810,370,215,27,"left",16,16777164);
         mainContent.addChild(remainTxt);
         propMessage = createPropBodyMessage(720,420);
         mainContent.addChild(propMessage);
         updateProp();
         setSaiziAnimation(false);
         mainContent.saiziAnimation.addFrameScript(mainContent.saiziAnimation.totalFrames - 1,stopHandler);
         tabbar = this.getMcTabBar(["btn_1","btn_2"],mainContent,false);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         gameBg.gotoAndStop(tabbar.tabbarIndex + 1);
         this.newDispatchEvent("change");
      }
      
      public function setData() : void
      {
         setTimeData(WalkNumberManager.getIns().getData());
      }
      
      public function setTimeData(param1:Object) : void
      {
         updateProp();
         setShowBtnGet(false);
         if(param1.nextTime == -1)
         {
            timeTxt.text = "今日骰子领取完";
            mainContent.btn_removeCd.visible = false;
            return;
         }
         WalkNumberManager.getIns().setTimeAndNum(param1);
         WalkNumberManager.getIns().updateHandler = updateTime;
         updateTime(WalkNumberManager.getIns().remainTime);
      }
      
      private function updateTime(param1:int) : void
      {
         var _loc2_:String = DateModelManager.getIns().getTimeFormatByNum(param1,":",2);
         timeTxt.text = _loc2_ + "后可领取1个骰子";
         if(param1 == 0)
         {
            setShowBtnGet(true);
         }
      }
      
      private function setShowBtnGet(param1:Boolean) : void
      {
         mainContent.btn_get.visible = param1;
         mainContent.btn_removeCd.visible = !param1;
         mainContent.txtBg.visible = !param1;
         timeTxt.text = "";
         var _loc2_:int = WalkNumberManager.getIns().remainItemNum;
         if(mainContent.btn_get.visible == true)
         {
            remainTxt.text = "剩余领取次数:" + _loc2_;
         }
         else
         {
            remainTxt.text = "";
         }
         this.buttonIsGray(mainContent.btn_get,_loc2_ == 0);
      }
      
      public function get mapContainer() : MovieClip
      {
         return container;
      }
      
      public function get gridKey() : int
      {
         var _loc1_:int = int([4399,9981][tabbar.tabbarIndex]);
         WalkNumberManager.getIns().gridKey = _loc1_;
         return _loc1_;
      }
      
      public function startGo(param1:Object) : void
      {
         this.paramData = param1;
         this.setSaiziAnimation(true);
         this.updateProp();
      }
      
      private function setSaiziAnimation(param1:Boolean) : void
      {
         mainContent.saiziAnimation.visible = param1;
         mainContent.saizi.visible = !param1;
         if(param1 == true)
         {
            mainContent.saiziAnimation.gotoAndPlay(1);
         }
         else
         {
            mainContent.saiziAnimation.gotoAndStop(1);
         }
      }
      
      private function stopHandler() : void
      {
         var _loc1_:int = int(this.paramData.gridNum);
         mainContent.saizi.gotoAndStop(_loc1_);
         setSaiziAnimation(false);
      }
      
      public function updateProp() : void
      {
         removePropBodyAll(propMessage);
         var _loc1_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143200006);
         if(_loc1_)
         {
            propMessage.propBodys[0].addPropByItemVo(_loc1_);
         }
         addPropBodyEvent(propMessage);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

