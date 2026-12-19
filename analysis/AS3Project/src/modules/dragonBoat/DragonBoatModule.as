package modules.dragonBoat
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.DragonBoatVo;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.dragonBoat.model.DragonBoatManager;
   import modules.utils.CreateComponent;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   
   public class DragonBoatModule extends ModuleBasic
   {
      
      private var txtMyDis:TextField;
      
      private var txtTotalDis:TextField;
      
      private var smView:SMView;
      
      private var mcMoreBtn:McMoreButton;
      
      private var mcBtns:Vector.<McButton>;
      
      private var tipEvent:TipEvent;
      
      public function DragonBoatModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc3_:DragonBoatVo = null;
         var _loc1_:McButton = null;
         var _loc2_:MovieClip = null;
         this.moduleName = "dragonBoat";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         getBtn("btn_sm").addEventListener("click",onClick);
         smView = new SMView();
         createTxt();
         mcMoreBtn = createMcMoreButton("btn_lgzw",mainContent);
         mcBtns = new Vector.<McButton>();
         _loc4_ = 1;
         while(_loc4_ <= 5)
         {
            _loc3_ = ItemVoManager.getIns().dragonBoatVos[_loc4_ - 1];
            _loc1_ = createMcButton("btn_" + _loc4_,mainContent);
            _loc1_.buttonmc.vo = _loc3_;
            _loc1_.buttonmc.vo.num = _loc4_;
            _loc1_.buttonmc.effect.visible = false;
            _loc1_.buttonmc.icon.gotoAndStop(1);
            mcBtns.push(_loc1_);
            _loc2_ = mainContent["tips_" + _loc4_];
            _loc2_.id = _loc3_.id;
            _loc2_.alpha = 0;
            _loc2_.addEventListener("mouseOver",onTips);
            _loc4_++;
         }
         mainContent["tips_total"].alpha = 0;
         mainContent["tips_total"].addEventListener("mouseOver",onTips);
         tipEvent = new TipEvent(mainContent);
         tipEvent.addDisplayEvent("btn_lgzw",0,"每个账号每日可免费擂鼓助威一次");
      }
      
      private function onTips(param1:MouseEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc3_.name.split("_")[1] == "total")
         {
            _loc2_ = DragonBoatManager.getIns().totalDistance + "米";
         }
         else
         {
            _loc2_ = _loc3_.id / 10000000;
            _loc2_ = _loc2_ > 1 ? _loc2_ + "万" : int(_loc2_ * 10) + "千";
            _loc2_ += "公里";
         }
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),_loc3_);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:WarnBar = null;
         var _loc2_:McButton = null;
         if(param1.currentTarget == mcMoreBtn)
         {
            if(DragonBoatManager.getIns().times == 0)
            {
               onSendMessage();
            }
            else if(UserModelManager.getIns().getCurretPlayerInfo().pointTicket >= 100)
            {
               _loc3_ = CreateComponent.createWarnBar("你确定花费100点券再次擂鼓?");
               _loc3_.newAddEventListener("sure",onSendMessage);
            }
            else
            {
               CreateComponent.createAutoWarnBar("点券不足");
            }
         }
         else
         {
            _loc2_ = param1.currentTarget as McButton;
            this.backFunction(_loc2_.buttonmc.vo);
         }
      }
      
      private function onSendMessage(param1:MoonEvent = null) : void
      {
         this.backFunction(1);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.addChild(smView);
      }
      
      private function createTxt() : void
      {
         var _loc1_:TextField = CreateComponent.createTextField(347,73,242,25,"center",18,3355545,false);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(151);
         this.addChild(_loc1_);
         txtMyDis = CreateComponent.createTextField(783,468,104,25,"center",18,16777062);
         this.addChild(txtMyDis);
         txtTotalDis = CreateComponent.createTextField(379,169,152,25,"left",18,16777062);
         this.addChild(txtTotalDis);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc1_:McButton = null;
         var _loc2_:Array = null;
         txtMyDis.text = DragonBoatManager.getIns().myDevote + "米";
         txtTotalDis.text = "当前" + int(DragonBoatManager.getIns().totalDistance / 1000) + "公里";
         var _loc4_:int = DragonBoatManager.getIns().totalDistance / 100000000 * 100;
         mainContent["boat"].gotoAndStop(_loc4_);
         if(DragonBoatManager.getIns().times > 0)
         {
            mcMoreBtn.currentPage = 1;
         }
         var _loc3_:Array = DragonBoatManager.getIns().reward;
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            _loc1_ = mcBtns[_loc5_];
            if(DragonBoatManager.getIns().totalDistance >= _loc1_.buttonmc.vo.id)
            {
               if(DragonBoatManager.getIns().myDevote >= _loc1_.buttonmc.vo.myDevote)
               {
                  _loc1_.buttonmc.effect.visible = true;
                  _loc1_.buttonmc.icon.gotoAndStop(2);
               }
            }
            _loc2_ = _loc1_.buttonmc.vo.rewardId.split(";");
            if(Unify.arrayAinB(_loc2_,_loc3_))
            {
               _loc1_.buttonmc.effect.visible = false;
               _loc1_.buttonmc.icon.gotoAndStop(1);
            }
            _loc5_++;
         }
      }
      
      public function getEffectMc(param1:Object) : MovieClip
      {
         var _loc5_:MovieClip = getMovieClip("effect_mc");
         var _loc4_:int = param1.dragonBoat.myDevote - DragonBoatManager.getIns().myDevote;
         var _loc2_:TextField = CreateComponent.createTextField(133,370,649,35,"center",24,16777062);
         var _loc3_:TextField = CreateComponent.createTextField(133,402,649,35,"center",24,16777062);
         _loc2_.htmlText = TipsManager.yellow("在你的擂鼓助威下，水手奋力划船，龙舟前进了") + TipsManager.white(_loc4_ + "") + TipsManager.yellow("米");
         _loc3_.htmlText = TipsManager.yellow("并获得端午祝福");
         _loc5_.addChild(_loc2_);
         _loc5_.addChild(_loc3_);
         return _loc5_;
      }
      
      override public function destroy() : void
      {
         var _loc3_:int = 0;
         var _loc1_:McButton = null;
         var _loc2_:MovieClip = null;
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            _loc1_ = mcBtns[_loc3_ - 1];
            _loc1_.newRemoveEventListener("event-down",onMoonHandler);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_ = mainContent["tips_" + _loc3_];
            _loc2_.removeEventListener("mouseOver",onTips);
            _loc3_++;
         }
         if(tipEvent)
         {
            tipEvent.dispose();
            tipEvent = null;
         }
         mcBtns.length = 0;
         mcBtns = null;
         getBtn("btn_sm").removeEventListener("click",onClick);
         mainContent["tips_total"].removeEventListener("mouseOver",onTips);
         smView.removeFromParent(true);
         smView = null;
         super.destroy();
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import org.moon.TipsManager;

class SMView extends BasicView
{
   
   public function SMView()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      moduleName = "dragonBoat";
      mainPanel = getMovieClip("sm_panel");
      this.addChild(mainPanel);
      getBtn("btn_close").addEventListener("click",onClick);
      createText();
   }
   
   private function createText() : void
   {
      var _loc1_:TextField = CreateComponent.createTextMultiline(221,215,535,120,"none",20);
      this.addChild(_loc1_);
      var _loc2_:TextField = CreateComponent.createTextMultiline(221,350,535,34,"none",20,16763904);
      this.addChild(_loc2_);
      _loc1_.htmlText = TipsManager.line(TipsManager.white("每天可以免费擂鼓助威一次，擂鼓会获得端午祝福加成，\n每次擂鼓都可以让龙舟前进一段距离。\n\n龙舟前进到指定距离，大家都可领取相对应的龙舟礼包。"),6);
      _loc2_.text = "快快去喊你的小伙伴们一起来擂鼓助威。";
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.removeFromParent();
   }
   
   override public function dispose() : void
   {
      getBtn("btn_close").removeEventListener("click",onClick);
      this.removeChild(mainPanel);
      mainPanel = null;
   }
}
