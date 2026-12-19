package modules.gamehelp
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.managers.ClickRoleHead;
   import modules.ModuleBasic;
   import modules.backPack.model.BackpackModelManager;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class GameHelpModule extends ModuleBasic
   {
      
      private var tabBar:McTabBar;
      
      private var numFight:NumberCom = new NumberCom();
      
      private var data:Object;
      
      public function GameHelpModule(param1:Object)
      {
         this.data = param1;
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         if(GameData.playerIsInGameMenu || !ClickRoleHead.playerInfo)
         {
            mainContent.btn_wybq.visible = false;
         }
      }
      
      override public function initialization() : void
      {
         this.moduleName = "gameHelp";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         mainContent.panel_1.visible = false;
         mainContent.panel_2.visible = false;
         mainContent.panel_1.btn_helpTip.addEventListener("click",onClick);
         numFight.setTextures(getClass("num_mc"));
         numFight.x = 421;
         numFight.y = 14;
         numFight.intervel = -2;
         mainContent.panel_2.addChild(numFight);
         createTarBar();
      }
      
      private function createTarBar() : void
      {
         var _loc1_:Array = new Array("btn_czzn","btn_wybq");
         tabBar = getMcTabBar(_loc1_,mainContent);
         if(data == null)
         {
            tabBar.tabbarIndex = 0;
         }
         else
         {
            tabBar.tabbarIndex = int(data);
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         if(tabBar == null)
         {
            return;
         }
         mainContent.panel_1.visible = false;
         mainContent.panel_2.visible = false;
         if(tabBar.tabbarIndex == 0)
         {
            mainContent.panel_1.visible = true;
         }
         else if(tabBar.tabbarIndex == 1)
         {
            mainContent.panel_2.visible = true;
            BackpackModelManager.getIns().requestFight({"pNum":ClickRoleHead.pNum},function(param1:*):void
            {
               numFight.number = param1.atkpoint;
            });
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         if(mainContent[param1] == null)
         {
            return mainContent.panel_2[param1];
         }
         return mainContent[param1];
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         Unify.openModule("helpTip");
      }
      
      override public function destroy() : void
      {
         mainContent.panel_1.btn_helpTip.removeEventListener("click",onClick);
         super.destroy();
      }
   }
}

