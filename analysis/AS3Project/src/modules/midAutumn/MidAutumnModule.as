package modules.midAutumn
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.midAutumn.model.MidModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class MidAutumnModule extends ModuleBasic
   {
      
      private var boMcBtn:McButton;
      
      private var warnTxt:TextField;
      
      private var moneyTxt:TextField;
      
      private var numTxt:TextField;
      
      public function MidAutumnModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "midAutumn";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         boMcBtn = createMcButton("btn_start",mainContent);
         warnTxt = CreateComponent.createTextField(459,516,178,25,"center",18,16750848);
         mainContent.addChild(warnTxt);
         var _loc1_:TextField = CreateComponent.createTextField(650,545,200,25,"left",18);
         _loc1_.text = ItemVoManager.getIns().getTipsContentById(165);
         mainContent.addChild(_loc1_);
         moneyTxt = CreateComponent.createTextField(718,478,91,25,"left",18);
         mainContent.addChild(moneyTxt);
         numTxt = CreateComponent.createTextField(670,517,91,25,"left",18,16776960);
         mainContent.addChild(numTxt);
         update();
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
         var _loc3_:ItemVo = null;
         var _loc1_:* = null;
         var _loc2_:int = MidModelManager.getIns().freeNum;
         if(_loc2_ > 0)
         {
            warnTxt.text = "今日还可免费" + _loc2_ + "次";
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(CommonConfig.midAutumnPropId);
            numTxt.text = "";
            if(_loc3_)
            {
               warnTxt.text = "可使用" + ItemVoManager.getIns().getPropName(_loc3_.id) + "x1博饼一次";
               numTxt.text = "（剩余" + _loc3_.count + "个）";
            }
            else
            {
               warnTxt.text = "可花费" + CommonConfig.midAutumnPointTicket + "点券博饼一次";
            }
         }
         updateMoney();
      }
      
      public function updateMoney() : void
      {
         var _loc2_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(143200001);
         var _loc1_:int = 0;
         if(_loc2_)
         {
            _loc1_ = _loc2_.count;
         }
         moneyTxt.text = "" + _loc1_;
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

