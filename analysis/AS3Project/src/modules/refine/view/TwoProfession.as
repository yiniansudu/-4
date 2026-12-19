package modules.refine.view
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class TwoProfession extends BasicView
   {
      
      protected var weaponsTabBar:McTabBar;
      
      protected var weaponsTabBarP2:McTabBar;
      
      protected var playerInfo:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
      
      public function TwoProfession()
      {
         super();
      }
      
      protected function createTwoweapons(param1:MovieClip, param2:MovieClip) : void
      {
         var _loc3_:int = playerInfo.p1.charID;
         if(hasOpenProfession(_loc3_))
         {
            weaponsTabBar = createProfessionTabBar(playerInfo.p1,145,-14,param1);
            if(playerInfo.p1.currentChildern)
            {
               weaponsTabBar.tabbarIndex = 1;
            }
         }
         if(playerInfo.p2)
         {
            _loc3_ = playerInfo.p2.charID;
            if(hasOpenProfession(_loc3_))
            {
               weaponsTabBarP2 = createProfessionTabBar(playerInfo.p2,145,-14,param2);
               if(playerInfo.p2.currentChildern)
               {
                  weaponsTabBarP2.tabbarIndex = 1;
               }
            }
         }
      }
      
      protected function createProfessionTabBar(param1:UserVO, param2:int, param3:int, param4:Sprite) : McTabBar
      {
         var _loc7_:McTabBar = null;
         _loc7_ = CreateComponent.createTwoProfession(param2,param3);
         _loc7_.newAddEventListener("change",onTabbarChange);
         var _loc6_:McButton = _loc7_.getMcButtonByIndex(0);
         var _loc8_:McButton = _loc7_.getMcButtonByIndex(1);
         param4.addChild(_loc6_.buttonmc);
         param4.addChild(_loc8_.buttonmc);
         var _loc5_:int = Unify.getRoleFrameIndex(param1.charID) + 1;
         _loc6_.buttonmc.icon.gotoAndStop(_loc5_);
         _loc5_ = Unify.getRoleFrameIndex(param1.children.charID) + 1;
         _loc8_.buttonmc.icon.gotoAndStop(_loc5_);
         _loc7_.tabbarIndex = 0;
         return _loc7_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(UserModelManager.canUseProfession(playerInfo.currentUserVo.charID) == false)
         {
            if(weaponsTabBar && weaponsTabBar.tabbarIndex == 1)
            {
               CreateComponent.createAutoWarnBar("通关万妖穴后开启",3,101);
               weaponsTabBar.tabbarIndex = 0;
            }
            else if(weaponsTabBarP2 && weaponsTabBarP2.tabbarIndex == 1)
            {
               CreateComponent.createAutoWarnBar("通关万妖穴后开启",3,101);
               weaponsTabBarP2.tabbarIndex = 0;
            }
            return;
         }
      }
      
      protected function hasOpenProfession(param1:int) : Boolean
      {
         return UserModelManager.hasOpenProfession(param1);
      }
   }
}

