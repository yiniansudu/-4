package modules.unionBoss
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.union.model.UnionModelManager;
   import modules.unionBoss.model.UnBossManager;
   import modules.utils.CreateComponent;
   import org.moon.TipsManager;
   
   public class UnionBossModule extends ModuleBasic
   {
      
      private var txtTime:TextField;
      
      public function UnionBossModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         UnBossManager.getIns().type = "old";
         this.moduleName = "unionBoss";
         mainContent = getMovieClip("main_panel");
         mainContent.getReward.visible = false;
         this.addChild(mainContent);
         createTxt();
         if(UnionModelManager.getIns().unionPower == false)
         {
            getBtn("btn_setTime").visible = false;
         }
         if(DateModelManager.getIns().isWeekend)
         {
            getBtn("btn_setTime").visible = false;
         }
      }
      
      private function createTxt() : void
      {
         var _loc2_:TextField = CreateComponent.createTextMultiline(207,164,527,80,"none",20);
         this.addChild(_loc2_);
         var _loc1_:String = ItemVoManager.getIns().getTipsContentById(90);
         _loc2_.htmlText = TipsManager.white(_loc1_);
         txtTime = CreateComponent.createTextField(206,299,362,26,"left",20,16776960);
         this.addChild(txtTime);
         txtTime.text = "选择一个时间一起来打涛杌守卫联盟吧";
      }
      
      public function hideSetInfo() : void
      {
         txtTime.visible = false;
         getBtn("btn_setTime").visible = false;
      }
      
      public function checkIsGetReward() : void
      {
         if(UnionModelManager.getIns().personData.isCanGetBossReward == 0)
         {
            getBtn("btn_getReward").visible = false;
            mainContent.getReward.visible = true;
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

