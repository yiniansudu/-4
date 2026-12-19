package modules.arena.view
{
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   
   public class FightFindView extends BasicView
   {
      
      private var txt_cs:TextField;
      
      private var txt_yb:TextField;
      
      private var txt_total:TextField;
      
      private var mcNumberBar:McNumberBar;
      
      public function FightFindView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "arena";
         mainPanel = getMovieClip("fightFind_panel");
         txt_cs = CreateComponent.createInputTextField(402,229.5,38,22.75,"center",18,0,false);
         mainPanel.addChild(txt_cs);
         txt_yb = CreateComponent.createTextField(311,284.7,318,25.1,"center",18,0,false);
         mainPanel.addChild(txt_yb);
         txt_total = CreateComponent.createTextField(310.5,328.7,319,25.1,"center",18,0,false);
         mainPanel.addChild(txt_total);
         txt_yb.text = "需花费" + CommonConfig.jjcChallengeNumPointTicket + "点券";
         mcNumberBar = getMcNumberBar();
         update();
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
      }
      
      private function getMcNumberBar() : McNumberBar
      {
         var _loc3_:McNumberBar = new McNumberBar();
         var _loc2_:McButton = new McButton();
         _loc2_.buttonmc = mainPanel.btn_1;
         var _loc1_:McButton = new McButton();
         _loc1_.buttonmc = mainPanel.btn_2;
         _loc3_.addMcItem(_loc2_,"remove");
         _loc3_.addMcItem(_loc1_,"add");
         _loc3_.addTextItem(txt_cs);
         _loc3_.maxValue = 3;
         _loc3_.totalPage = 999;
         txt_cs.text = "1";
         _loc3_.newAddEventListener("chage",onChange);
         return _loc3_;
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:int = CommonConfig.jjcChallengeNumPointTicket * number;
         txt_yb.text = "需花费" + _loc2_ + "点券";
      }
      
      public function update() : void
      {
         txt_total.text = "当前最多还可找回" + UserModelManager.getIns().getCurretPlayerInfo().arenaChallengeFindNum + "次挑战次数";
      }
      
      public function get number() : int
      {
         return int(txt_cs.text);
      }
   }
}

