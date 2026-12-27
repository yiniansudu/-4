package modules.pet
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.Timer;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetItemVo;
   import modules.ModuleBasic;
   import modules.horse.model.HorseModelManager;
   import modules.pet.model.PetModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.ListBar;
   import org.moon.TipsManager;
   import org.moon.basic.BasicContent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   import org.moon.sun.McTabButton;
   import viewers.entitys.man.PetDisplay;
   
   public class PetModule extends ModuleBasic
   {
      
      private var tabbarSxZb:McTabBar;
      
      private var listBar:ListBar;
      
      private var mcTabBtn:McTabButton;
      
      private var fsBtn:McButton;
      
      private var tabbarNum:McTabBar;
      
      private var currentPage:int = 0;
      
      private var _tabbarIndex:int = -1;
      
      private var progress:McProgressBar;
      
      private var seats:Array = [];
      
      private var age:MovieClip;
      
      private var currentIndex:int = 0;
      
      private var currentPet:PetInfoVo;
      
      private var roleDisplay:PetDisplay;
      
      private var expObj:Object;
      
      private var nextLevExp:Number = -1;
      
      private var timer:Timer;
      
      private var levelObj:Object = {
         "level":0,
         "upgrade":false,
         "pro":0
      };
      
      private var numFight:NumberCom = new NumberCom();
      
      private var jhIcon:MovieClip;
      
      private var lock:McMoreButton;
      
      public var param:Object;
      
      public function PetModule(param1:Object = null)
      {
         this.param = param1;
         super();
      }
      
      override public function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc3_:Sprite = null;
         UserModelManager.getIns().getCurretPlayerInfo().petListVo.sortHandler();
         setCurrentPet();
         this.moduleName = "pet";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         createText();
         initPlayerHead(false,new Point(13,162),new Point(13,291));
         tabbarSxZb = getMcTabBar(["btn_sx","btn_wy","btn_zb","btn_py"],mainContent);
         numFight.setTextures(getClass("numFight"));
         numFight.intervel = -5;
         mainContent.addChild(numFight);
         numFight.x = 217;
         numFight.y = 514;
         mcTabBtn = new McTabButton();
         mcTabBtn.buttonmc = mainContent["btn_cz"];
         mcTabBtn.addEvent();
         mcTabBtn.isButtonModel = true;
         fsBtn = new McButton();
         fsBtn.buttonmc = mainContent["btn_fs"];
         fsBtn.addEvent();
         fsBtn.isButtonModel = true;
         progress = getMcProgress(mainContent["exp_progress"]);
         age = mainContent["age"];
         age.stop();
         createListBar();
         mcTabBtn.newAddEventListener("event-up",onMoonEvent);
         fsBtn.newAddEventListener("event-up",onMoonEvent);
         var _loc2_:int = int(mainContent["pet_nature"]["txt_ql"].x);
         var _loc1_:int = int(mainContent["pet_nature"]["txt_ql"].y);
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc3_ = CreateComponent.createRect(90,20,0);
            _loc3_.name = "n_" + _loc4_;
            _loc3_.x = -50 + _loc2_ + _loc4_ * 100;
            _loc3_.y = _loc1_;
            _loc3_.addEventListener("mouseOver",onTips);
            mainContent["pet_nature"].addChild(_loc3_);
            _loc4_++;
         }
         jhIcon = mainContent["jhIcon"];
         jhIcon.addEventListener("mouseOver",onTipJH);
         lock = this.createMcMoreButton("lock",mainContent);
         lock.newAddEventListener("event-over",onMoonHandler);
         setCurrentPet();
         updateData();
         addRectTips();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.white(Unify.tip(470)),lock.buttonmc);
            return;
         }
         lock.currentPage = 1 - lock.currentPage;
         currentPet.petItemVo.lock = lock.currentPage;
         var _loc3_:PetItemVo = currentPet.petItemVo;
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.sendMessage("scene.animalHandler.lockAnimal",null,{
            "type":2,
            "entityId":_loc3_.entityId
         });
      }
      
      private function onTipJH(param1:MouseEvent) : void
      {
         var _loc4_:Array = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:String = "";
         if(jhIcon.currentFrame == 1)
         {
            _loc4_ = currentPet.petConfigVo.evolveProp.split(";");
            _loc3_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc3_.push(ItemVoManager.getIns().getPropName(_loc4_[_loc5_]));
               _loc5_++;
            }
            if(_loc4_.length == 1)
            {
               _loc2_ = Unify.tip(542,_loc3_);
            }
            else
            {
               _loc2_ = Unify.tip(543,_loc3_);
            }
         }
         else
         {
            _loc2_ = ItemVoManager.getIns().getTipsContentById(120);
         }
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),jhIcon);
      }
      
      private function createText() : void
      {
         var _loc2_:MovieClip = mainContent["pet_nature"];
         var _loc4_:TextField = CreateComponent.createTextField(42,27,70,22,"left",16,0,false);
         var _loc3_:TextField = CreateComponent.createTextField(141,27,70,22,"left",16,0,false);
         var _loc1_:TextField = CreateComponent.createTextField(236,27,70,22,"left",16,0,false);
         _loc2_.addChild(_loc4_);
         _loc2_.addChild(_loc3_);
         _loc2_.addChild(_loc1_);
         _loc2_["txt_ql"] = _loc4_;
         _loc2_["txt_gg"] = _loc3_;
         _loc2_["txt_ll"] = _loc1_;
      }
      
      private function addRectTips() : void
      {
         var _loc1_:Sprite = CreateComponent.createRect(300,40,0,0);
         _loc1_.x = 135;
         _loc1_.y = 515;
         mainContent.addChild(_loc1_);
         _loc1_.addEventListener("mouseOver",onRectTips);
      }
      
      private function onRectTips(param1:MouseEvent) : void
      {
         var _loc3_:Sprite = param1.currentTarget as Sprite;
         var _loc2_:String = TipsManager.bule("其它属性") + "<br>";
         _loc2_ += TipsManager.white("守护: " + Math.round(currentPet.petConfigVo.guardian)) + "<br>";
         _loc2_ += TipsManager.white("幸运: " + Math.round(currentPet.petConfigVo.lucky)) + "<br>";
         _loc2_ += TipsManager.white("破魔: " + Math.round(100 * currentPet.petConfigVo.reduceMagDef) + "%") + "<br>";
         _loc2_ += TipsManager.white("韧性: " + Math.round(100 * currentPet.petConfigVo.toughness) + "%") + "<br>";
         _loc2_ += TipsManager.white("命中: " + Math.round(100 * currentPet.petConfigVo.hit) + "%") + "<br>";
         _loc2_ += TipsManager.white("吸血: " + Math.round(currentPet.petConfigVo.suckBlood)) + "<br>";
         _loc2_ += TipsManager.white("反伤: " + Math.round(currentPet.petConfigVo.backLash)) + "<br>";
         _loc2_ = TipsManager.line(_loc2_,3);
         TipsManager.getIns().showSimple(_loc2_,_loc3_);
      }
      
      override protected function init() : void
      {
         if(Number(param) >= 1)
         {
            tabbarSxZb.tabbarIndex = Number(param);
            return;
         }
         if(param == "feed")
         {
            tabbarSxZb.tabbarIndex = 1;
         }
         else if(param == "equip")
         {
            tabbarSxZb.tabbarIndex = 2;
         }
         else if(param == "foster")
         {
            tabbarSxZb.tabbarIndex = 3;
         }
         else
         {
            tabbarSxZb.tabbarIndex = 0;
         }
      }
      
      private function setCurrentPet() : void
      {
         currentPet = PetModelManager.getIns().getPetInfoVos()[currentIndex];
         PetModelManager.getIns().currentPet = currentPet;
         if(mainContent)
         {
            setProperty();
         }
      }
      
      private function createRoleDisplay(param1:int, param2:int, param3:int) : void
      {
         if(roleDisplay)
         {
            mainContent.removeChild(roleDisplay.display);
            roleDisplay.destory();
            roleDisplay = null;
         }
         roleDisplay = new PetDisplay();
         roleDisplay.showRoleId(param1,null);
         roleDisplay.display.x = param2;
         roleDisplay.display.y = param3;
         mainContent.addChildAt(roleDisplay.display,3);
      }
      
      private function createListBar() : void
      {
         if(listBar)
         {
            listBar.newRemoveEventListener("change",onListBar);
            listBar.dispose();
            listBar.removeFromParent();
            listBar = null;
         }
         var _loc1_:Array = PetModelManager.getIns().getPetNames();
         listBar = new ListBar();
         listBar.setSkin("list-open-movieclip",mainContent["btn_gh"]);
         listBar.data = _loc1_;
         listBar.setSize(130,25);
         listBar.newAddEventListener("change",onListBar);
         this.addChild(listBar);
         listBar.x = 158;
         listBar.y = 109;
      }
      
      private function onListBar(param1:MoonEvent) : void
      {
         currentIndex = int(param1.data);
         setCurrentPet();
         this.backFunction();
         updateButtonState();
      }
      
      public function updateName(param1:String) : void
      {
         var _loc2_:Array = PetModelManager.getIns().getPetNames();
         listBar.data = _loc2_;
         listBar.updateOpenText();
      }
      
      public function update(param1:int) : void
      {
         if(param1 == 0)
         {
            updateListName();
         }
         else if(param1 == 1)
         {
            currentIndex = 0;
            if(PetModelManager.getIns().getPetInfoVos().length > 0)
            {
               createListBar();
               setCurrentPet();
            }
            else
            {
               removeAll();
            }
         }
         else if(param1 == 2)
         {
            setCurrentPet();
            updateListName();
         }
      }
      
      private function updateListName() : void
      {
         var _loc1_:Array = null;
         if(listBar)
         {
            _loc1_ = PetModelManager.getIns().getPetNames();
            listBar.data = _loc1_;
            listBar.openText.text = listBar.data[currentIndex];
         }
      }
      
      override protected function updateData() : void
      {
         updateButtonState();
      }
      
      public function updateProperty() : void
      {
         trace("currentPet.petConfigVo.dodge=" + currentPet.petConfigVo.dodge);
         currentPet.resetPetConfigVo();
         mainContent["txt_dj"].text = Unify.getLevelFormat(currentPet.petItemVo.level);
         mainContent["txt_sm"].text = Math.round(currentPet.petConfigVo.hpMax);
         mainContent["txt_gj"].text = Math.round(currentPet.petConfigVo.atk);
         mainContent["txt_ys"].text = Math.round(currentPet.petConfigVo.xMove);
         mainContent["txt_bj"].text = Math.round(currentPet.petConfigVo.critical * 100) + "%";
         mainContent["txt_hx"].text = Math.round(currentPet.petConfigVo.reHP);
         mainContent["txt_fy"].text = Math.round(currentPet.petConfigVo.phyDef);
         mainContent["txt_mk"].text = Math.round(currentPet.petConfigVo.magRes * 100) + "%";
         mainContent["txt_sb"].text = Math.round(currentPet.petConfigVo.dodge * 100) + "%";
         mainContent["baby"].gotoAndStop(currentPet.petConfigVo.type + 1);
         expObj = PetModelManager.getIns().getExpObj(currentPet.petItemVo.level,currentPet.petItemVo.exp);
         if(levelObj.level != currentPet.petItemVo.level)
         {
            levelObj.upgrade = true;
         }
         else
         {
            levelObj.upgrade = false;
         }
         levelObj.level = currentPet.petItemVo.level;
         levelObj.pro = progress.value;
         progress.value = expObj.value;
         mainContent["txt_jy"].text = expObj.fen;
         jhIcon.visible = false;
         mainContent["btn_jh"].visible = false;
         mainContent["btn_cjh"].visible = false;
         mainContent["btn_cjh"].y = mainContent["btn_jh"].y;
         if(currentPet.petConfigVo.grow == 0)
         {
            if(currentPet.petItemVo.level >= currentPet.petConfigVo.evolveLevel)
            {
               mainContent["btn_jh"].visible = true;
            }
         }
         if(currentPet.petConfigVo.grow == 1)
         {
            jhIcon.visible = true;
            jhIcon.gotoAndStop(1);
         }
         if(currentPet.petConfigVo.grow == 2)
         {
            jhIcon.visible = true;
            jhIcon.gotoAndStop(2);
            if(currentPet.petItemVo.level >= currentPet.petConfigVo.evolveLevel)
            {
               if(currentPet.petItemVo.getFosterValue() >= 3)
               {
                  mainContent["btn_cjh"].visible = true;
               }
            }
         }
         updateFight();
         updateFoster();
      }
      
      public function updateFight() : void
      {
         var time:ITime = TimeFactory.getIns().createTime("updateFight");
         time.setTimeStart(1);
         time.setBackFunction(function(param1:Object):void
         {
            if(param1.value == 0)
            {
               trace("请求战力");
               if(parent)
               {
                  HorseModelManager.getIns().getFightPower(requestFight,{"entityId":currentPet.petItemVo.entityId});
               }
            }
         });
      }
      
      protected function requestFight(param1:Object = null) : void
      {
         if(this.parent && numFight && param1)
         {
            numFight.number = param1.atkPoint;
            currentPet.petItemVo.atkpoint = param1.atkPoint;
         }
      }
      
      public function updateFoster() : void
      {
         var _loc1_:PetItemVo = currentPet.petItemVo;
         mainContent["pet_nature"]["txt_ql"].text = _loc1_.capacityMin + _loc1_.getFosterByIndex(0);
         mainContent["pet_nature"]["txt_gg"].text = _loc1_.boneMin + _loc1_.getFosterByIndex(1);
         mainContent["pet_nature"]["txt_ll"].text = _loc1_.wakanMin + _loc1_.getFosterByIndex(2);
      }
      
      private function onTips(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = param1.currentTarget as Sprite;
         var _loc3_:String = "";
         if(_loc2_.name == "n_0")
         {
            _loc3_ = "潜力：宠物培养属性。技能栏数量按宠物技能表开放，不再受潜力上限影响。";
         }
         else if(_loc2_.name == "n_1")
         {
            _loc3_ = "根骨：影响部分被动技能威力和加成技能效果。";
         }
         else
         {
            _loc3_ = "灵力：影响部分被动技能威力和加成技能时间。";
         }
         TipsManager.getIns().showSimple(TipsManager.white(_loc3_),_loc2_);
      }
      
      public function playExp() : void
      {
         removeTime();
         progress.value = levelObj.pro;
         nextLevExp = -1;
         timer = new Timer(50);
         timer.addEventListener("timer",onTimer);
         timer.start();
      }
      
      private function removeTime() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onTimer);
            timer = null;
         }
      }
      
      private function onTimer(param1:TimerEvent = null) : void
      {
         if(nextLevExp == -1)
         {
            progress.value += 0.1;
            if(levelObj.upgrade == false)
            {
               if(progress.value >= expObj.value)
               {
                  progress.value = expObj.value;
                  removeTime();
               }
            }
         }
         if(progress.value >= 1 && nextLevExp == -1)
         {
            nextLevExp = 0;
            progress.value = 0;
         }
         if(nextLevExp >= 0)
         {
            nextLevExp += expObj.value / 10;
            progress.value = nextLevExp;
            if(nextLevExp >= expObj.value)
            {
               progress.value = expObj.value;
               removeTime();
            }
         }
      }
      
      public function updateButtonState() : void
      {
         if(GameData.playerIsInTown == true)
         {
            return;
         }
         imageIsGray(mcTabBtn.buttonmc,false);
         imageIsGray(fsBtn.buttonmc,false);
         mcTabBtn.removeEvent();
         fsBtn.removeEvent();
         mcTabBtn.buttonmc.removeEventListener("mouseOver",onButtonnOver);
         fsBtn.buttonmc.removeEventListener("mouseOver",onButtonnOver);
         mcTabBtn.addEvent();
         fsBtn.addEvent();
      }
      
      private function addOverEvent() : void
      {
         imageIsGray(mcTabBtn.buttonmc,true);
         imageIsGray(fsBtn.buttonmc,true);
         mcTabBtn.removeEvent();
         fsBtn.removeEvent();
         mcTabBtn.buttonmc.addEventListener("mouseOver",onButtonnOver);
         fsBtn.buttonmc.addEventListener("mouseOver",onButtonnOver);
      }
      
      private function onButtonnOver(param1:MouseEvent) : void
      {
         var _loc2_:String = "";
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),param1.currentTarget as DisplayObject);
      }
      
      private function setProperty() : void
      {
         createRoleDisplay(currentPet.petConfigVo.id,310,310);
         updateProperty();
         age.gotoAndStop(currentPet.petConfigVo.grow + 1);
         if(currentPet.petItemVo.status == 0)
         {
            mcTabBtn.setCurrentFame(0);
            mainContent["fight_icon"].visible = false;
         }
         else
         {
            mcTabBtn.setCurrentFame(1);
            mainContent["fight_icon"].visible = true;
         }
         lock.currentPage = currentPet.petItemVo.lock;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:McTabBar = param1.currentTarget as McTabBar;
         if(_loc2_ == tabbarSxZb)
         {
            if(_loc2_.tabbarIndex == 0)
            {
               _tabbarIndex = 0;
            }
            else if(_loc2_.tabbarIndex == 1)
            {
               _tabbarIndex = 1;
            }
            else if(_loc2_.tabbarIndex == 2)
            {
               _tabbarIndex = 2;
            }
            else if(_loc2_.tabbarIndex == 3)
            {
               _tabbarIndex = 6;
            }
         }
         this.dispatchEvent(new Event("complete"));
      }
      
      private function onMoonEvent(param1:MoonEvent) : void
      {
         var _loc2_:BasicContent = param1.currentTarget as BasicContent;
         if(_loc2_ == mcTabBtn)
         {
            _tabbarIndex = mcTabBtn.currentPage > 0 ? 3 : 4;
            if(mcTabBtn.currentPage > 0)
            {
               mainContent["fight_icon"].visible = true;
            }
            else
            {
               mainContent["fight_icon"].visible = false;
            }
         }
         else
         {
            _tabbarIndex = 5;
         }
         this.dispatchEvent(new Event("complete"));
      }
      
      public function get tabBarIndex() : int
      {
         return _tabbarIndex;
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function playMcEffect() : void
      {
         mainContent.tx_mc.gotoAndPlay(2);
      }
      
      private function removeAll() : void
      {
         currentPet = null;
         if(roleDisplay)
         {
            mainContent.removeChild(roleDisplay.display);
            roleDisplay.destory();
            roleDisplay = null;
         }
         if(listBar)
         {
            listBar.newRemoveEventListener("change",onListBar);
            listBar.dispose();
            listBar.removeFromParent();
            listBar = null;
         }
         if(tabbarSxZb)
         {
            tabbarSxZb.newRemoveEventListener("change",onTabbarChange);
            tabbarSxZb.dispose();
            tabbarSxZb.removeFromParent();
            tabbarSxZb = null;
         }
         if(mcTabBtn)
         {
            mcTabBtn.buttonmc.removeEventListener("mouseOver",onButtonnOver);
            mcTabBtn.dispose();
            mcTabBtn.removeFromParent();
            mcTabBtn = null;
         }
         if(fsBtn)
         {
            fsBtn.buttonmc.removeEventListener("mouseOver",onButtonnOver);
            fsBtn.dispose();
            fsBtn.removeFromParent();
            fsBtn = null;
         }
         if(tabbarNum)
         {
            tabbarSxZb.newRemoveEventListener("change",onTabbarChange);
            tabbarNum.dispose();
            tabbarNum.removeFromParent();
            tabbarNum = null;
         }
         if(progress)
         {
            progress.dispose();
            progress.removeFromParent();
            progress = null;
         }
         if(jhIcon)
         {
            jhIcon.removeEventListener("mouseOver",onTipJH);
            jhIcon = null;
         }
         numFight = null;
      }
      
      override public function destroy() : void
      {
         removeTime();
         removeAll();
         super.destroy();
      }
   }
}

