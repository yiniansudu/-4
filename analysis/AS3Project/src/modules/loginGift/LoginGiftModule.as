package modules.loginGift
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LandingRewardVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.utils.Unify;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class LoginGiftModule extends ModuleBasic
   {
      
      private var tabMcBar:McTabBar;
      
      private var btnMc:McButton;
      
      private var vo:LandingRewardVo;
      
      private var rewardVo:RewardVo;
      
      private var propMessage:PropMessage;
      
      private var index:int = 1;
      
      private var itemShow:MovieClip;
      
      private var isOld:int = 0;
      
      public function LoginGiftModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.isOld = Unify.currPlayer.newGuideVer;
         this.moduleName = "loginGift";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         itemShow = this.getMc("itemShow");
         itemShow.gotoAndStop(isOld == 0 ? 1 : 2);
         btnMc = createMcButton("btn_lqjl",mainContent);
         propMessage = createPropBodyMessage(320,399,5,5,5);
         createTarBar();
         mainContent.roleMc.gotoAndStop(Unify.getP1Frame());
         setRewardImage();
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function createTarBar() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            _loc2_.push("btn_" + _loc1_);
            _loc1_++;
         }
         tabMcBar = getMcTabBar(_loc2_,mainContent);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabMcBar == null)
         {
            index = 1;
         }
         else
         {
            index = tabMcBar.tabbarIndex + 1;
         }
         setVoById(index);
         setReward();
      }
      
      private function setReward() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemVo = null;
         removePropBodyAll(propMessage);
         var _loc2_:int = int(propMessage.propBodys.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            propMessage.propBodys[_loc3_].visible = false;
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < rewardVo.itemIds.length)
         {
            _loc1_ = new ItemVo();
            _loc1_.id = rewardVo.itemIds[_loc3_];
            _loc1_.count = rewardVo.nums[_loc3_];
            propMessage.propBodys[_loc3_].addPropByItemVo(_loc1_);
            propMessage.propBodys[_loc3_].visible = true;
            _loc3_++;
         }
         addPropBodyEvent(propMessage);
         setBtnMc();
      }
      
      private function setBtnMc() : void
      {
         if(mainContent["btn_" + index].isGet == true)
         {
            btnMc.isButtonModel = false;
            imageIsGray(btnMc.buttonmc,true);
         }
         else if(UserModelManager.getIns().getCurretPlayerInfo().enterNum >= index)
         {
            btnMc.isButtonModel = true;
            imageIsGray(btnMc.buttonmc,false);
         }
         else
         {
            btnMc.isButtonModel = false;
            imageIsGray(btnMc.buttonmc,true);
         }
      }
      
      private function setVoById(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<LandingRewardVo> = ItemVoManager.getIns().landingRewardVos;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(param1 == _loc2_[_loc3_].id)
            {
               vo = _loc2_[_loc3_];
               rewardVo = ItemVoManager.getIns().getRewardById(getRewardId(vo));
               break;
            }
            _loc3_++;
         }
      }
      
      public function getRewardId(param1:LandingRewardVo) : int
      {
         return isOld == 0 ? param1.rewardId1 : param1.rewardId2;
      }
      
      public function setRewardImage() : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc2_:Bitmap = null;
         var _loc3_:Vector.<LandingRewardVo> = ItemVoManager.getIns().landingRewardVos;
         var _loc6_:Array = UserModelManager.getIns().getCurretPlayerInfo().giftList;
         var _loc5_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc6_.length)
            {
               if(_loc6_[_loc4_] == getRewardId(_loc3_[_loc7_]))
               {
                  _loc5_ = _loc7_ + 1;
                  _loc1_ = mainContent["btn_" + _loc5_];
                  if(_loc1_.isGet == null)
                  {
                     _loc2_ = getBitmap("imageGet");
                     _loc1_.addChild(_loc2_);
                     _loc1_.isGet = true;
                     setBtnMc();
                  }
               }
               _loc4_++;
            }
            _loc7_++;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().enterNum >= _loc5_)
         {
            _loc1_ = mainContent["btn_" + _loc5_];
            if(_loc1_)
            {
               tabMcBar.tabbarIndex = _loc5_;
            }
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.backFunction(index);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
      }
      
      override public function destroy() : void
      {
         tabMcBar.dispose();
         super.destroy();
      }
   }
}

