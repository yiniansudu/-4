package modules.utils
{
   import flash.geom.Point;
   import models.managers.ClickRoleHead;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class TwoWeapon extends BasicView
   {
      
      protected var weaponsTabBar:McTabBar;
      
      public function TwoWeapon()
      {
         super();
         this.createTwoweapons();
      }
      
      public function createTwoweapons() : void
      {
         var _loc3_:int = 0;
         var _loc4_:McButton = null;
         var _loc5_:McButton = null;
         var _loc2_:int = 0;
         if(UserModelManager.canUseProfession(_loc3_) == false)
         {
            return;
         }
         if(weaponsTabBar)
         {
            weaponsTabBar.newRemoveEventListener("change",onTabbarChange);
            weaponsTabBar.dispose();
            weaponsTabBar = null;
         }
         var _loc1_:PlayerInfoVO = ClickRoleHead.playerInfo;
         _loc3_ = _loc1_.currentUserVo.charID;
         if(UserModelManager.hasOpenProfession(_loc3_))
         {
            weaponsTabBar = CreateComponent.createTwoProfession(0,0);
            weaponsTabBar.newAddEventListener("change",onTabbarChange);
            _loc4_ = weaponsTabBar.getMcButtonByIndex(0);
            _loc5_ = weaponsTabBar.getMcButtonByIndex(1);
            this.addChild(_loc4_.buttonmc);
            this.addChild(_loc5_.buttonmc);
            if(ClickRoleHead.playerInfo.p2 === ClickRoleHead.userVo)
            {
               _loc3_ = ClickRoleHead.userVo.charID;
            }
            _loc2_ = Unify.getRoleFrameIndex(_loc3_) + 1;
            _loc4_.buttonmc.icon.gotoAndStop(_loc2_);
            _loc2_ = Unify.getRoleFrameIndex(ClickRoleHead.userVo.children.charID) + 1;
            _loc5_.buttonmc.icon.gotoAndStop(_loc2_);
            if(_loc1_.currentUserVo.currentChildern == null)
            {
               weaponsTabBar.tabbarIndex = 0;
            }
            else if(UserModelManager.canUseProfession(_loc3_))
            {
               weaponsTabBar.tabbarIndex = 1;
            }
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",weaponsTabBar.tabbarIndex);
      }
      
      public function setPosition(param1:Point, param2:Point) : void
      {
         if(weaponsTabBar)
         {
            weaponsTabBar.getMcButtonByIndex(0).buttonmc.x = param1.x;
            weaponsTabBar.getMcButtonByIndex(0).buttonmc.y = param1.y;
            weaponsTabBar.getMcButtonByIndex(1).buttonmc.x = param2.x;
            weaponsTabBar.getMcButtonByIndex(1).buttonmc.y = param2.y;
         }
      }
      
      public function set tabbarIndex(param1:int) : void
      {
         if(weaponsTabBar)
         {
            weaponsTabBar.tabbarIndex = param1;
         }
      }
      
      public function get tabbarIndex() : int
      {
         return weaponsTabBar == null ? 0 : weaponsTabBar.tabbarIndex;
      }
   }
}

