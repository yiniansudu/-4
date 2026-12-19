package modules.collect.view
{
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.CollectVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   
   public class CollectAnimationView extends BasicView
   {
      
      private var collectVo:CollectVo;
      
      private var remainTime:Number;
      
      private var timer:Timer;
      
      private var startTime:Number;
      
      private var role:MovieClip;
      
      private var tipTxt:TextField;
      
      private var preTxt:TextField;
      
      private var propName:String;
      
      private var collectTotal:int;
      
      private var collectNum:int;
      
      public function CollectAnimationView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "collect";
         mainPanel = getMovieClip("animation_panel");
         this.addChild(mainPanel);
         tipTxt = CreateComponent.createTextField(195,384,549,25,"center",18);
         this.addChild(tipTxt);
         preTxt = CreateComponent.createTextField(429,347,82,25,"center",18);
         this.addChild(preTxt);
      }
      
      public function setData(param1:Object) : void
      {
         collectVo = ItemVoManager.getIns().getCollectVoById(param1.id);
         propName = ItemVoManager.getIns().getPropName(collectVo.propId);
         remainTime = param1.time / 1000;
         collectTotal = remainTime / collectVo.collectTime;
         var _loc2_:Date = new Date();
         startTime = _loc2_.getTime();
         addTime();
         addRole();
      }
      
      private function removeRole() : void
      {
         if(role)
         {
            this.removeChild(role);
            role = null;
         }
      }
      
      private function addRole() : void
      {
         removeRole();
         role = getMovieClip(UserModelManager.getIns().getCurretPlayerInfo().p1.charID + "_" + collectVo.propType);
         role.x = 940 / 2;
         role.y = 300;
         this.addChild(role);
      }
      
      private function addTime() : void
      {
         removeTime();
         timer = new Timer(1000);
         timer.addEventListener("timer",onTimer);
         timer.start();
         onTimer();
      }
      
      protected function onTimer(param1:TimerEvent = null) : void
      {
         var _loc8_:Date = new Date();
         var _loc2_:Number = _loc8_.getTime();
         var _loc6_:Number = (_loc2_ - startTime) / 1000;
         var _loc5_:int = Math.ceil(remainTime - _loc6_);
         var _loc7_:Number = _loc6_ / remainTime;
         collectNum = int(_loc6_) / collectVo.collectTime;
         var _loc3_:int = collectVo.collectNum * collectNum;
         preTxt.text = int(_loc7_ * 100) + "%";
         mainPanel.preMc.gotoAndStop(Math.ceil(_loc7_ * mainPanel.preMc.totalFrames));
         trace("采集次数:",collectNum,"倒计时:",_loc5_,"百分比:",_loc7_);
         var _loc4_:String = "";
         if(VipModelManager.getIns().vipVo.id >= 5)
         {
            _loc4_ = TipsManager.yellow("+" + _loc3_ * VipModelManager.getIns().getVIPVoById(5).collectNumAdd);
         }
         if(collectNum > 0)
         {
            tipTxt.htmlText = TipsManager.white("已进行" + collectNum + "次采集，获得" + _loc3_) + _loc4_ + TipsManager.white("个" + propName + "。(总共" + collectTotal + "次)");
         }
         else
         {
            tipTxt.text = "正在采集中...";
         }
         if(_loc5_ <= 0)
         {
            this.newDispatchEvent("TIME_OVER");
            removeTime();
         }
      }
      
      private function removeTime() : void
      {
         if(timer)
         {
            timer.removeEventListener("timer",onTimer);
            timer = null;
         }
      }
      
      public function get remainCollectNum() : int
      {
         return collectTotal - collectNum;
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         removeTime();
         removeRole();
         super.removeFromParent(param1);
      }
      
      override public function dispose() : void
      {
         removeTime();
         removeRole();
         super.dispose();
      }
   }
}

