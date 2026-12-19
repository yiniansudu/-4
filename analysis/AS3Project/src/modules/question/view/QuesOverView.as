package modules.question.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.question.model.QuesModelManager;
   import modules.question.model.ResultVo;
   import modules.question.model.SurvivalAttrVo;
   import modules.question.model.SurvivalInfoVo;
   import modules.utils.CreateComponent;
   
   public class QuesOverView extends BasicView
   {
      
      private var txt_ms:TextField;
      
      private var txt_jf:TextField;
      
      private var txt_sb:TextField;
      
      public function QuesOverView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "question";
         mainPanel = getMovieClip("over_panel");
         this.addChild(mainPanel);
         createText();
      }
      
      private function createText() : void
      {
         txt_ms = CreateComponent.createTextMultiline(190,225,567,138,"none",20);
         this.addChild(txt_ms);
         txt_jf = CreateComponent.createTextField(583,405,76,30,"center",22,16777113);
         this.addChild(txt_jf);
         txt_sb = CreateComponent.createTextField(178,185,213,24,"left",18,16777113);
         this.addChild(txt_sb);
      }
      
      public function update() : void
      {
         var _loc3_:SurvivalAttrVo = QuesModelManager.getIns().survivalAttrVo;
         var _loc6_:SurvivalInfoVo = QuesModelManager.getIns().survivalInfoVo;
         var _loc5_:ResultVo = QuesModelManager.getIns().resultVo;
         if(_loc3_.health > 0)
         {
            mainPanel.icon.gotoAndStop(1);
            txt_sb.text = "";
         }
         else
         {
            mainPanel.icon.gotoAndStop(2);
            txt_sb.text = "健康值降为0，冒险失败";
         }
         var _loc4_:int = _loc5_.prevScore;
         var _loc1_:int = _loc5_.currentScore;
         var _loc2_:String = _loc1_ >= _loc4_ ? "高于或等于" : "低于";
         txt_ms.text = "你在本轮生存大冒险中获得" + _loc1_ + "积分，" + _loc2_ + "上轮的" + _loc4_ + "积分，自动保留最高积分。\n如果你对本轮挑战不满意，可花费一定点券重新冒险。冒险完成后，今日生存积分将取今天冒险的最高生存积分。";
         txt_jf.text = _loc6_.totalPoint + "";
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

