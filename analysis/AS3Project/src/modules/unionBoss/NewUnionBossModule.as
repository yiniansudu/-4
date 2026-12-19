package modules.unionBoss
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.managers.EveryWeekManager;
   import modules.ModuleBasic;
   import modules.basic.BasicHelp;
   import modules.union.model.UnionModelManager;
   import modules.unionBoss.model.UnBossManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class NewUnionBossModule extends ModuleBasic
   {
      
      private var txtTime:TextField;
      
      private var tabbar:McTabBar;
      
      private var vos:Array;
      
      private var txtTitle:TextField;
      
      public function NewUnionBossModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc1_:MovieClip = null;
         UnBossManager.getIns().type = "new";
         this.moduleName = "unionBoss";
         mainContent = getMovieClip("main_panel_2");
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
         vos = Unify.vos("UnionBossNew.xml");
         var _loc3_:int = UnionModelManager.getIns().unionData.level;
         _loc5_ = 0;
         while(_loc5_ < vos.length)
         {
            _loc4_ = vos[_loc5_];
            _loc1_ = this.getMc("btn" + (int(_loc5_ + 1)));
            _loc1_.visible = false;
            if(_loc3_ >= _loc4_.unionLevel)
            {
               _loc1_.visible = true;
            }
            _loc5_++;
         }
         var _loc2_:Array = ["btn1","btn2","btn3"];
         tabbar = this.getMcTabBar(_loc2_,mainContent);
         tabbar.tabbarIndex = 0;
         help = new BasicHelp(mainContent);
         help.setHelpTipId(282);
         help.tip.addDisplayEvent("apply",0,"挑战应战的副本才能获得应战加成");
      }
      
      private function createTxt() : void
      {
         txtTitle = CreateComponent.createTextMultiline(207,164,527,80,"none",20);
         this.addChild(txtTitle);
         txtTime = CreateComponent.createTextField(206,299,362,26,"left",20,16776960);
         this.addChild(txtTime);
         if(UnionModelManager.getIns().unionPower)
         {
            txtTime.text = "选择一个时间一起来打涛杌守卫联盟吧";
         }
         else
         {
            txtTime.text = "快提醒盟主设定联盟BOSS挑战时间吧！";
         }
      }
      
      public function hideSetInfo() : void
      {
         txtTime.visible = false;
         getBtn("btn_setTime").visible = false;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar)
         {
            UnBossManager.getIns().bossIndex = tabbar.tabbarIndex + 1;
            this.newDispatchEvent("change");
            this.updateApply();
            this.updateText();
         }
      }
      
      private function updateText() : void
      {
         var _loc1_:String = UnBossManager.getIns().bossName;
         txtTitle.htmlText = Unify.tip(255,[_loc1_,_loc1_]);
      }
      
      protected function updateApply() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:MovieClip = this.getMc("apply");
         _loc1_.visible = false;
         if(UnionModelManager.getIns().unionData.leagueBossTime > 0)
         {
            _loc2_ = UnionModelManager.getIns().unionData.leagueBossTime - GameData.time;
            _loc2_ = _loc2_ / 1000 / 60;
            if(_loc2_ < 0 && _loc2_ > -60)
            {
               Unify.log(UnBossManager.getIns().bossIndex,EveryWeekManager.getIns().applyForBossIndex);
               _loc1_.visible = UnBossManager.getIns().bossIndex == EveryWeekManager.getIns().applyForBossIndex;
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

