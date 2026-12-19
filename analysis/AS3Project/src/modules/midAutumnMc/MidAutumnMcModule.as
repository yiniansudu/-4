package modules.midAutumnMc
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.basic.BasicHelp;
   import modules.midAutumnMc.model.MidMcModelManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class MidAutumnMcModule extends ModuleBasic
   {
      
      private var boMcBtn:McButton;
      
      private var warnTxt:TextField;
      
      private var moneyTxt:TextField;
      
      private var numTxt:TextField;
      
      private var ticketTxt:TextField;
      
      public function MidAutumnMcModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "midAutumnMc";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         boMcBtn = createMcButton("btn_start",mainContent);
         var _loc1_:TextField = this.createTextField(650,545,200,25,"left",18,16777215,true,6236672);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(165);
         warnTxt = this.createTextField(340,517,288,25,"center",18,16776960);
         moneyTxt = this.createTextField(102,472,91,25,"left",18,16511319,true,6236672);
         ticketTxt = this.createTextField(102,505,91,25,"left",18,16511319,true,6236672);
         numTxt = this.createTextField(168,537,91,25,"left",18,16511319,true,6236672);
         update();
         help = new BasicHelp(mainContent);
         help.setHelpTipId(208);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.backFunction("BOBING_START");
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function update() : void
      {
         var _loc1_:int = MidMcModelManager.getIns().freeNum;
         if(_loc1_ > 0)
         {
            warnTxt.text = "今日还可免费" + _loc1_ + "次";
         }
         else
         {
            warnTxt.text = "可使用" + ItemVoManager.getIns().getPropName(CommonConfig.midAutumnPropId) + "制作一次";
         }
         updateMoney();
      }
      
      public function updateMoney() : void
      {
         var _loc3_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143200001);
         var _loc1_:int = 0;
         if(_loc3_)
         {
            _loc1_ = _loc3_.count;
         }
         moneyTxt.text = "" + _loc1_;
         var _loc2_:int = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(CommonConfig.midAutumnPropId);
         numTxt.text = "" + _loc2_;
         ticketTxt.text = "" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
      }
      
      public function playMusic() : void
      {
         this.mainContent["music"].gotoAndPlay(2);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

