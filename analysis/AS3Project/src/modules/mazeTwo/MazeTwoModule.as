package modules.mazeTwo
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.mazeTwo.model.MazeTwoModelManager;
   import modules.mazeTwo.view.WalkGrid;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   
   public class MazeTwoModule extends ModuleBasic
   {
      
      public var mazeTwoView:WalkGrid;
      
      public const PROP_ID:int = 143200006;
      
      private var propMessage:PropMessage;
      
      private var timeTxt:TextField;
      
      private var remainTxt:TextField;
      
      public function MazeTwoModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "mazeTwo";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         mazeTwoView = new WalkGrid();
         mazeTwoView.newAddEventListener("change",onUpdate);
         mazeTwoView.newAddEventListener("onStart",onInitStartBtn);
         mainContent.container.addChild(mazeTwoView);
         propMessage = createPropBodyMessage(720,420);
         mainContent.addChild(propMessage);
         updateProp();
         timeTxt = CreateComponent.createTextField(633,370,215,27,"center",20,16777164);
         mainContent.addChild(timeTxt);
         remainTxt = CreateComponent.createTextField(810,370,215,27,"left",16,16777164);
         mainContent.addChild(remainTxt);
         setSaiziAnimation(false);
         mainContent.saiziAnimation.addFrameScript(mainContent.saiziAnimation.totalFrames - 1,stopHandler);
      }
      
      private function onClick(param1:*) : void
      {
         onStart();
      }
      
      private function stopHandler() : void
      {
         var _loc1_:int = Math.ceil(Math.random() * 6);
         mainContent.saizi.gotoAndStop(_loc1_);
         mazeTwoView.step = _loc1_;
         setSaiziAnimation(false);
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
      
      public function onStart() : void
      {
         if(mazeTwoView.isStop)
         {
            setStartBtn(false);
            setSaiziAnimation(true);
         }
      }
      
      private function onUpdate(param1:MoonEvent) : void
      {
         if(mazeTwoView.isStop == false)
         {
            setStartBtn(false);
         }
      }
      
      private function onInitStartBtn(param1:MoonEvent) : void
      {
         setStartBtn(true);
      }
      
      public function setStartBtn(param1:Boolean) : void
      {
         mainContent.btn_start.mouseEnabled = param1;
         mainContent.btn_close.mouseEnabled = param1;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:int = int(param1.curNum);
         var _loc3_:int = int(param1.curGrid);
         var _loc2_:Number = Number(param1.nextTime);
         mazeTwoView.initMap(_loc3_);
         setTimeData(param1);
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
         MazeTwoModelManager.getIns().setData(param1);
         MazeTwoModelManager.getIns().updateHandler = updateTime;
         updateTime(MazeTwoModelManager.getIns().remainTime);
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
         var _loc2_:int = 0;
         mainContent.btn_get.visible = param1;
         mainContent.btn_removeCd.visible = !param1;
         mainContent.txtBg.visible = !param1;
         timeTxt.text = "";
         if(mainContent.btn_get.visible == true)
         {
            _loc2_ = MazeTwoModelManager.getIns().remainItemNum;
            remainTxt.text = "剩余领取次数:" + _loc2_;
         }
         else
         {
            remainTxt.text = "";
         }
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
      
      public function get hasProp() : Boolean
      {
         return propMessage.propBodys[0].prop != null;
      }
      
      override public function destroy() : void
      {
         mazeTwoView.newRemoveEventListener("change",onUpdate);
         mazeTwoView.newRemoveEventListener("onStart",onInitStartBtn);
         MazeTwoModelManager.getIns().removeTime();
         MazeTwoModelManager.getIns().updateHandler = null;
         mazeTwoView.removeFromParent(true);
         mazeTwoView = null;
         super.destroy();
      }
   }
}

