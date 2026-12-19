package modules.jobRank
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.ClickRoleHead;
   import models.managers.UserModelManager;
   import models.vo.module.CreateRoleVo;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.horse.model.HorseModelManager;
   import modules.pet.model.PetModelManager;
   import modules.utils.IconLoad;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class JobRankModule extends ModuleBasic
   {
      
      private var tabbar:McTabBar;
      
      private var txtName:TextField;
      
      private var txtRank:TextField;
      
      private var txtFight:TextField;
      
      private var txtTip:TextField;
      
      private var btnTip:SimpleButton;
      
      private var myInfo:Object;
      
      private var container:MovieClip;
      
      private var mainPanel:MovieClip;
      
      private var tipEvent:TipEvent;
      
      private var type:int;
      
      public function JobRankModule()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "jobRank";
         mainPanel = getMovieClip("mainPanel");
         this.addChild(mainPanel);
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("btnTip",183);
         mainPanel["petHorse"].gotoAndStop(1);
         createText();
         createTabbar();
      }
      
      private function createText() : void
      {
         txtName = createTextField(308,108,114,25,"left",18,16777215);
         txtRank = createTextField(500,108,114,25,"left",18,16777215);
         txtFight = createTextField(608,108,114,25,"left",18,16777215);
         txtTip = createTextField(374,515,326,23,"center",16,16777215);
      }
      
      private function createTabbar() : void
      {
         var _loc8_:int = 0;
         var _loc4_:CreateRoleVo = null;
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:CreateRoleVo = null;
         var _loc6_:MovieClip = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:McButton = null;
         tabbar = new McTabBar();
         var _loc11_:Array = ItemVoManager.getIns().getConfigVosByKey("CreateRole.xml");
         _loc8_ = 0;
         while(_loc8_ < _loc11_.length)
         {
            _loc4_ = _loc11_[_loc8_];
            if(_loc4_.isOpen == 0)
            {
               _loc11_.splice(_loc8_,1);
               break;
            }
            _loc8_++;
         }
         _loc7_ = 0;
         while(_loc7_ >= -1)
         {
            _loc4_ = new CreateRoleVo();
            _loc4_.id = _loc7_;
            _loc11_.push(_loc4_);
            _loc7_--;
         }
         var _loc3_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < _loc11_.length)
         {
            _loc9_ = _loc11_[_loc10_];
            _loc6_ = getMovieClip("btnmc");
            _loc1_ = int(_loc6_.icon.totalFrames);
            _loc2_ = _loc10_ + 1;
            if(_loc9_.id <= 0)
            {
               _loc2_ = _loc1_ - (1 - Math.abs(_loc9_.id));
            }
            _loc6_.icon.gotoAndStop(_loc2_);
            _loc5_ = new McButton();
            _loc5_.buttonmc = _loc6_;
            _loc5_.data = _loc9_.id;
            tabbar.addMcItem(_loc5_);
            mainPanel.addChild(_loc6_);
            _loc3_.push(_loc6_);
            _loc10_++;
         }
         Unify.displayRank(_loc3_,1,5,5,107,101);
         tabbar.newAddEventListener("change",onTabbarChange);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:McButton = tabbar.getMcButtonByIndex(tabbar.tabbarIndex);
         updateTitle(_loc2_.data);
         this.newDispatchEvent("event-click",_loc2_.data);
      }
      
      protected function updateTitle(param1:Object) : void
      {
         type = Number(param1);
         var _loc2_:int = 183;
         if(type == 0)
         {
            _loc2_ = 222;
         }
         else if(type == -1)
         {
            _loc2_ = 221;
         }
         tipEvent.updateTip("btnTip","",_loc2_);
         updateRole();
      }
      
      private function updatePet() : void
      {
      }
      
      public function updateRole() : void
      {
         var _loc1_:int = 0;
         var _loc8_:Object = null;
         var _loc6_:String = null;
         var _loc10_:String = null;
         var _loc4_:IconLoad = null;
         if(myInfo == null)
         {
            return;
         }
         var _loc9_:MovieClip = mainPanel.head;
         var _loc5_:MovieClip = _loc9_.head.container;
         _loc5_.removeChildren();
         txtName.text = Unify.getSimpleString(GameData.playName);
         mainPanel["petHorse"].gotoAndStop(1);
         var _loc7_:Object = null;
         var _loc2_:int = 0;
         this.setTextValue(_loc2_,0);
         var _loc3_:int = Unify.getRoleIndex(UserModelManager.getIns().playerUserVo1.charID) + 1;
         _loc9_.head.gotoAndStop(_loc3_);
         if(type >= 1 && type <= 9)
         {
            if(ClickRoleHead.pNum == 1)
            {
               setTextValue(int(myInfo.p1.rank + 1),myInfo.p1.score);
               _loc1_ = UserModelManager.getIns().playerUserVo1.charID;
            }
            else
            {
               setTextValue(int(myInfo.p2.rank + 1),myInfo.p2.score);
               _loc1_ = UserModelManager.getIns().playerUserVo2.charID;
            }
            _loc3_ = Unify.getRoleIndex(_loc1_) + 1;
            _loc9_.head.gotoAndStop(_loc3_);
         }
         else if(type == 0)
         {
            mainPanel["petHorse"].gotoAndStop(2);
            if(myInfo.p1Pet && myInfo.p1Pet.data)
            {
               _loc7_ = JSON.parse(myInfo.p1Pet.data);
               _loc2_ = myInfo.p1Pet.rank + 1;
            }
         }
         else if(type == -1)
         {
            mainPanel["petHorse"].gotoAndStop(3);
            if(myInfo.p1Horse && myInfo.p1Horse.data)
            {
               _loc7_ = JSON.parse(myInfo.p1Horse.data);
               _loc2_ = myInfo.p1Horse.rank + 1;
            }
         }
         if(_loc7_ != null)
         {
            _loc9_.head.gotoAndStop(_loc9_.head.totalFrames);
            if(_loc7_.type == "pet")
            {
               _loc8_ = PetModelManager.getIns().getPetConfigById(_loc7_.id);
            }
            else
            {
               _loc8_ = HorseModelManager.getIns().getHorseVoById(_loc7_.id);
            }
            _loc6_ = _loc7_.nickName == "" ? _loc8_.name : _loc7_.nickName;
            txtName.text = _loc6_;
            this.setTextValue(_loc2_,_loc7_.score);
            _loc10_ = _loc8_.challengeIcon;
            _loc4_ = new IconLoad();
            _loc4_.load(_loc4_.getIconUrlByType("jobRank",_loc10_));
            _loc5_.addChild(_loc4_);
         }
      }
      
      private function setTextValue(param1:int, param2:int) : void
      {
         if(param1 == 0)
         {
            txtRank.text = "未上榜";
            txtFight.text = " ";
         }
         else
         {
            txtRank.text = "排名 " + param1;
            txtFight.text = "战力 " + param2;
         }
      }
      
      public function updateMyInfo(param1:Object) : void
      {
         myInfo = param1;
         updateRole();
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainPanel[param1];
      }
      
      override public function destroy() : void
      {
         if(tipEvent)
         {
            tipEvent.dispose();
            tipEvent = null;
         }
         super.destroy();
      }
   }
}

