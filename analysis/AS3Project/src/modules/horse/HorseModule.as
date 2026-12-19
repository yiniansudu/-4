package modules.horse
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.horse.HorseInfoVo;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetItemVo;
   import modules.ModuleBasic;
   import modules.horse.model.HorseModelManager;
   import modules.horse.utils.HorseConst;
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
   import viewers.entitys.man.RoleDisplay;
   
   public class HorseModule extends ModuleBasic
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
      
      private var jhIcon:MovieClip;
      
      private var currentIndex:int = 0;
      
      private var currentHorse:HorseInfoVo;
      
      private var roleDisplay:RoleDisplay;
      
      private var expObj:Object;
      
      private var nextLevExp:Number = -1;
      
      private var timer:Timer;
      
      private var levelObj:Object = {
         "level":0,
         "upgrade":false,
         "pro":0
      };
      
      public var param:Object;
      
      private var numFight:NumberCom = new NumberCom();
      
      private var lock:McMoreButton;
      
      public function HorseModule(param1:Object)
      {
         this.param = param1;
         super();
      }
      
      override public function initialization() : void
      {
         UserModelManager.getIns().getCurretPlayerInfo().horseListVo.sortHandler();
         setCurrentHorse();
         this.moduleName = "horse";
         mainContent = getMovieClip("horse_panel");
         this.addChild(mainContent);
         initPlayerHead(false,new Point(13,162),new Point(13,291));
         var _loc1_:Array = ["btn_sx","btn_wy","btn_zb"];
         if(hasHorseSoul)
         {
            _loc1_.push("btn_sh");
         }
         tabbarSxZb = getMcTabBar(_loc1_,mainContent);
         if(param == "feed")
         {
            tabbarSxZb.tabbarIndex = 1;
         }
         else if(param == "equip")
         {
            tabbarSxZb.tabbarIndex = 2;
         }
         else
         {
            tabbarSxZb.tabbarIndex = 0;
         }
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
         jhIcon = mainContent["jhIcon"];
         jhIcon.addEventListener("mouseOver",onGrowTip);
         lock = this.createMcMoreButton("lock",mainContent);
         lock.newAddEventListener("event-over",onMoonHandler);
         createListBar();
         setCurrentHorse();
         mcTabBtn.newAddEventListener("event-up",onMoonEvent);
         fsBtn.newAddEventListener("event-up",onMoonEvent);
         updateData();
         addRectTips();
      }
      
      override protected function init() : void
      {
         if(Number(param) >= 1)
         {
            tabbarSxZb.tabbarIndex = Number(param);
            return;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.white(Unify.tip(470)),lock.buttonmc);
            return;
         }
         lock.currentPage = 1 - lock.currentPage;
         currentHorse.horseItemVo.lock = lock.currentPage;
         var _loc3_:PetItemVo = currentHorse.horseItemVo;
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.sendMessage("scene.animalHandler.lockAnimal",null,{
            "type":1,
            "entityId":_loc3_.entityId
         });
      }
      
      public function get hasHorseSoul() : Boolean
      {
         return this.getMc("btn_sh");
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
         _loc2_ += TipsManager.white("守护: " + Math.round(currentHorse.horseConfigVo.guardian)) + "<br>";
         _loc2_ += TipsManager.white("幸运: " + Math.round(currentHorse.horseConfigVo.lucky)) + "<br>";
         _loc2_ += TipsManager.white("破魔: " + Math.round(100 * currentHorse.horseConfigVo.reduceMagDef) + "%") + "<br>";
         _loc2_ += TipsManager.white("韧性: " + Math.round(100 * currentHorse.horseConfigVo.toughness) + "%") + "<br>";
         _loc2_ += TipsManager.white("命中: " + Math.round(100 * currentHorse.horseConfigVo.hit) + "%") + "<br>";
         _loc2_ += TipsManager.white("吸血: " + Math.round(currentHorse.horseConfigVo.suckBlood)) + "<br>";
         _loc2_ += TipsManager.white("反伤: " + Math.round(currentHorse.horseConfigVo.backLash)) + "<br>";
         _loc2_ = TipsManager.line(_loc2_,3);
         TipsManager.getIns().showSimple(_loc2_,_loc3_);
      }
      
      private function setCurrentHorse() : void
      {
         currentHorse = HorseModelManager.getIns().getHorseInfoVos()[currentIndex];
         HorseModelManager.getIns().currentHorse = currentHorse;
         if(mainContent)
         {
            setProperty();
         }
      }
      
      public function updateCurrHorse() : void
      {
         currentHorse = HorseModelManager.getIns().currentHorse;
         setProperty();
         updateProperty();
         updateFight();
      }
      
      private function createRoleDisplay(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:MovieClip = mainContent.container;
         if(roleDisplay)
         {
            _loc4_.removeChild(roleDisplay.display);
            roleDisplay.destory();
            roleDisplay = null;
         }
         roleDisplay = new RoleDisplay();
         roleDisplay.showRoleId(param1,null);
         roleDisplay.display.x = 0;
         roleDisplay.display.y = 0;
         _loc4_.addChild(roleDisplay.display);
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
         var _loc1_:Array = HorseModelManager.getIns().getHorseNames();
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
         setCurrentHorse();
         this.backFunction();
         updateButtonState();
      }
      
      public function updateName(param1:String) : void
      {
         var _loc2_:Array = HorseModelManager.getIns().getHorseNames();
         listBar.data = _loc2_;
         listBar.updateOpenText();
      }
      
      public function update(param1:int) : void
      {
         var _loc2_:Array = null;
         if(param1 == 0)
         {
            if(listBar)
            {
               _loc2_ = HorseModelManager.getIns().getHorseNames();
               listBar.data = _loc2_;
               listBar.openText.text = listBar.data[currentIndex];
            }
         }
         if(param1 == 1)
         {
            currentIndex = 0;
            if(HorseModelManager.getIns().getHorseInfoVos().length > 0)
            {
               createListBar();
               setCurrentHorse();
            }
            else
            {
               removeAll();
            }
         }
      }
      
      override protected function updateData() : void
      {
         mainContent["keyMc"].gotoAndStop(UserModelManager.getIns().getCurretPlayerInfo().pNum);
         updateButtonState();
      }
      
      public function updateProperty() : void
      {
         mainContent["txt_name"].text = "";
         mainContent["txt_dj"].text = Unify.getLevelFormat(currentHorse.horseConfigVo.level);
         mainContent["txt_sm"].text = currentHorse.horseConfigVo.hpMax;
         mainContent["txt_gj"].text = currentHorse.horseConfigVo.atk;
         mainContent["txt_ys"].text = currentHorse.horseConfigVo.fightConfig.xMove;
         mainContent["txt_bj"].text = Math.round(currentHorse.horseConfigVo.critical * 100) + "%";
         mainContent["txt_hx"].text = currentHorse.horseConfigVo.reHP;
         mainContent["txt_fy"].text = currentHorse.horseConfigVo.phyDef;
         mainContent["txt_mk"].text = Math.round(currentHorse.horseConfigVo.magRes * 100) + "%";
         mainContent["txt_sb"].text = Math.round(currentHorse.horseConfigVo.dodge * 100) + "%";
         mainContent["horse_tired"]["txt_plsx"].text = currentHorse.horseConfigVo.fatigueMax;
         mainContent["horse_tired"]["txt_cqpl"].text = currentHorse.horseConfigVo.ridingFatigue;
         mainContent["horse_tired"]["txt_xxhf"].text = currentHorse.horseConfigVo.reFatigue;
         expObj = HorseModelManager.getIns().getExpObj(currentHorse.horseItemVo.level,currentHorse.horseItemVo.exp);
         if(levelObj.level != currentHorse.horseConfigVo.level)
         {
            levelObj.upgrade = true;
         }
         else
         {
            levelObj.upgrade = false;
         }
         levelObj.level = currentHorse.horseConfigVo.level;
         levelObj.pro = progress.value;
         progress.value = expObj.value;
         mainContent["txt_jy"].text = expObj.fen;
         var _loc1_:int = currentHorse.horseItemVo.level;
         var _loc2_:Boolean = false;
         if(currentHorse.horseConfigVo.devHorseId > 0)
         {
            if(_loc1_ >= currentHorse.horseConfigVo.evolveLevel)
            {
               _loc2_ = true;
            }
         }
         mainContent.btn_cjh.visible = _loc2_;
         this.updateFight();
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
                  HorseModelManager.getIns().getFightPower(requestFight,{"entityId":currentHorse.horseItemVo.entityId});
               }
            }
         });
      }
      
      protected function requestFight(param1:Object = null) : void
      {
         if(this.parent && numFight && param1)
         {
            numFight.number = param1.atkPoint;
         }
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
         if(UserModelManager.getIns().getCurretPlayerInfo().pNum == 1)
         {
            if(HorseConst.HORSE_STATE_1 != 1)
            {
               addOverEvent();
            }
            if(currentHorse.horseItemVo.status == 2)
            {
               if(HorseConst.HORSE_STATE_2 != 1)
               {
                  addOverEvent();
               }
            }
         }
         else
         {
            if(HorseConst.HORSE_STATE_2 != 1)
            {
               addOverEvent();
            }
            if(currentHorse.horseItemVo.status == 1)
            {
               if(HorseConst.HORSE_STATE_1 != 1)
               {
                  addOverEvent();
               }
            }
         }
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
         var _loc2_:String = null;
         if(HorseConst.HORSE_STATE_1 == 4)
         {
            _loc2_ = ItemVoManager.getIns().getTipsContentById(21);
         }
         else if(HorseConst.HORSE_STATE_1 == 2)
         {
            _loc2_ = ItemVoManager.getIns().getTipsContentById(43);
         }
         else if(HorseConst.HORSE_STATE_2 == 4)
         {
            _loc2_ = ItemVoManager.getIns().getTipsContentById(21);
         }
         else if(HorseConst.HORSE_STATE_2 == 3)
         {
            _loc2_ = ItemVoManager.getIns().getTipsContentById(43);
         }
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),param1.currentTarget as DisplayObject);
      }
      
      private function setProperty() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         createRoleDisplay(currentHorse.horseConfigVo.id,310,310);
         updateProperty();
         age.gotoAndStop(currentHorse.horseConfigVo.grow + 1);
         jhIcon.visible = age.currentFrame == 2;
         var _loc1_:Array = currentHorse.horseConfigVo.type;
         _loc3_ = 0;
         while(_loc3_ < seats.length)
         {
            mainContent.removeChild(seats[_loc3_]);
            _loc3_++;
         }
         seats.length = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = getMovieClip("seat");
            _loc2_.gotoAndStop("s" + _loc1_[_loc3_]);
            _loc2_.addEventListener("mouseOver",onShowSeatTip);
            mainContent.addChildAt(_loc2_,1);
            _loc2_.x = 135;
            _loc2_.y = 148 + 37 * _loc3_;
            seats.push(_loc2_);
            _loc3_++;
         }
         if(currentHorse.horseItemVo.status == 0)
         {
            mcTabBtn.setCurrentFame(0);
            mainContent["fight_icon"].visible = false;
         }
         else
         {
            mcTabBtn.setCurrentFame(1);
            mainContent["fight_icon"].visible = true;
         }
         lock.currentPage = currentHorse.horseItemVo.lock;
      }
      
      private function onShowSeatTip(param1:MouseEvent) : void
      {
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(83 + _loc3_.currentFrame);
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),_loc3_);
      }
      
      private function onGrowTip(param1:MouseEvent) : void
      {
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         var _loc2_:String = ItemVoManager.getIns().getTipsContentById(246);
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),_loc3_);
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
               _tabbarIndex = 5;
            }
            else if(_loc2_.tabbarIndex == 2)
            {
               _tabbarIndex = 1;
            }
            else if(_loc2_.tabbarIndex == 3)
            {
               _tabbarIndex = 6;
            }
            if(_tabbarIndex == 5 || _tabbarIndex == 6)
            {
               mainContent["horse_tired"].visible = false;
            }
            else
            {
               mainContent["horse_tired"].visible = true;
            }
         }
         this.dispatchEvent(new Event("complete"));
      }
      
      private function onMoonEvent(param1:MoonEvent) : void
      {
         var _loc2_:BasicContent = param1.currentTarget as BasicContent;
         if(_loc2_ == mcTabBtn)
         {
            _tabbarIndex = mcTabBtn.currentPage > 0 ? 2 : 3;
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
            _tabbarIndex = 4;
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
      
      public function updateTx() : void
      {
         mainContent.tx_mc.gotoAndPlay(2);
         updateName("");
      }
      
      private function removeAll() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         removeTime();
         currentHorse = null;
         if(seats)
         {
            _loc2_ = 0;
            while(_loc2_ < seats.length)
            {
               _loc1_ = seats[_loc2_];
               _loc1_.removeEventListener("mouseOver",onShowSeatTip);
               _loc1_ = null;
               _loc2_++;
            }
            seats.length = 0;
            seats = null;
         }
         if(roleDisplay)
         {
            mainContent.container.removeChild(roleDisplay.display);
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
         if(age)
         {
            age.removeEventListener("mouseOver",onGrowTip);
            age = null;
         }
         if(progress)
         {
            progress.dispose();
            progress.removeFromParent();
            progress = null;
         }
         numFight = null;
      }
      
      override public function destroy() : void
      {
         removeAll();
         super.destroy();
      }
   }
}

