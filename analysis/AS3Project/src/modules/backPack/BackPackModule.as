package modules.backPack
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.NativeWindowDisplayStateEvent;
   import flash.events.KeyboardEvent;
   import flash.ui.Keyboard;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.ClickRoleHead;
   import models.managers.NewGuidManager;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PowerAttributeVo;
   import models.vo.module.SoulBeadVo;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.backPack.model.BackpackModelManager;
   import modules.soul.model.SoulModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.MenuManager;
   import modules.utils.NumberCom;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.ListBar;
   import org.moon.TabBar;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McCheckBox;
   import org.moon.sun.McNextPrevNumBar;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   import viewers.entitys.man.RoleDisplay;
   
   public class BackPackModule extends ModuleBasic
   {
      
      protected var tabMcBarProp:McTabBar;
      
      protected var numPagebar:McNextPrevNumBar;

      private static const BAG_PAGES:int = 20;
      
      protected var listBar:ListBar;
      
      protected var checkboxSz:McCheckBox;
      
      protected var propMessage:PropMessage;
      
      protected var playerPropMessage:PropMessage;
      
      protected var nameTxt:TextField;
      
      protected var roleTxt:TextField;
      
      protected var isProgressInit:Boolean = true;
      
      public var progressExp:McProgressBar;
      
      protected var onePageNum:int = 25;
      
      protected var allTypeIds:Array = [];
      
      protected var playVo:PlayerInfoVO;
      
      protected var itemVos:Vector.<ItemVo> = new Vector.<ItemVo>();
      
      protected var numLevel:NumberCom = new NumberCom();
      
      protected var numFight:NumberCom = new NumberCom();
      
      protected var clickPropBody:PropBody;
      
      protected var roleDisplay:RoleDisplay;
      
      protected var titleProp:PropBody;
      
      protected var titleBtnMc:McButton;
      
      protected var numTabIndex:int = 0;
      
      protected var weaponsTabBar:McTabBar;
      
      protected var isChangeP1P2:Boolean;
      
      protected var tipEvent:TipEvent;
      
      private var itemCount:int = 0;
      
      private var fightBg:MovieClip;
      
      private var atkpointIndex:int;
      
      private var atkPoints:Array;

      private var holdTimer:uint;

      private var dragStage:Stage;
      private var pressPoint:Point;
      private var dragPoint:Point;
      private var sourceItems:Vector.<ItemVo>;
      private var crossPageDrag:Boolean;

      private var movingItem:ItemVo;

      private var isRearranging:Boolean;

      private var suppressNextClick:Boolean;

      private var dragGhost:Prop;
      
      public function BackPackModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "backpack";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         initPlayerHead(false,new Point(13,162),new Point(13,291));
         createNameTxt();
         setData();
         titleBtnMc = createMcButton("btn_gh",mainContent);
         titleBtnMc.buttonmc.light.stop();
         titleBtnMc.buttonmc.light.visible = false;
         tipEvent = new TipEvent(mainContent);
         tipEvent.addRectEvent("nameTxt",new Rectangle(185,95,150,28),0,"点击可复制UID");
         tipEvent.addClickEvent("nameTxt",function():void
         {
            Unify.copyString(String(GameData.uid));
         },1);
         tipEvent.addRectEvent("roleTxt",new Rectangle(381,95,90,28),0,"点击可查看个人展览信息");
         tipEvent.addClickEvent("roleTxt",function():void
         {
            Unify.sendNotification("CMD_CREATE_PERSON",{"uid":GameData.uid},"personalShow");
            TipsManager.getIns().removeTips();
         },1);
         addRectTips();
         mainContent["btn_yp"].visible = RecordNewManager.getIns().openYiPan;
         fightBg = mainContent["fightBg"];
         fightBg.stop();
         this.getBtn("btnChange").addEventListener("click",onChangeAtkPoint);
         this.addEventListener(MouseEvent.MOUSE_DOWN,onBagMouseDown,true);
         this.addEventListener(MouseEvent.CLICK,onBagClick,true);
      }
      
      protected function onChangeAtkPoint(param1:MouseEvent) : void
      {
         var proxy:RequestProxy;
         var e:MouseEvent = param1;
         if(Unify.hasCdTime("onChangeAtkPoint",2))
         {
            return;
         }
         proxy = new RequestProxy();
         proxy.sendMessage("scene.playerFourthHandler.changeAtkpointShow",function(param1:*):void
         {
            atkpointIndex = param1.atkpointIndex;
            ClickRoleHead.userVo.atkpointIndex = atkpointIndex;
            updateFight();
         },{"pNum":ClickRoleHead.pNum});
      }
      
      protected function createTwoweapons() : void
      {
         var _loc3_:McButton = null;
         var _loc4_:McButton = null;
         var _loc1_:int = 0;
         if(weaponsTabBar)
         {
            weaponsTabBar.newRemoveEventListener("change",onTabbarChange);
            weaponsTabBar.dispose();
            weaponsTabBar = null;
         }
         var _loc2_:int = playVo.currentUserVo.charID;
         if(UserModelManager.hasOpenProfession(_loc2_))
         {
            weaponsTabBar = CreateComponent.createTwoProfession(370,125);
            weaponsTabBar.newAddEventListener("change",onTabbarChange);
            _loc3_ = weaponsTabBar.getMcButtonByIndex(0);
            _loc4_ = weaponsTabBar.getMcButtonByIndex(1);
            mainContent.addChild(_loc3_.buttonmc);
            mainContent.addChild(_loc4_.buttonmc);
            _loc1_ = Unify.getRoleFrameIndex(_loc2_) + 1;
            _loc3_.buttonmc.icon.gotoAndStop(_loc1_);
            _loc1_ = Unify.getRoleFrameIndex(playVo.currentUserVo.children.charID) + 1;
            _loc4_.buttonmc.icon.gotoAndStop(_loc1_);
            if(playVo.currentUserVo.currentChildern == null)
            {
               weaponsTabBar.tabbarIndex = 0;
            }
            else if(playVo.currentUserVo.isUseChildren3)
            {
               if(playVo.currentUserVo.isLastChildren2)
               {
                  weaponsTabBar.tabbarIndex = 1;
               }
               else
               {
                  weaponsTabBar.tabbarIndex = 0;
               }
            }
            else if(UserModelManager.canUseProfession(_loc2_))
            {
               weaponsTabBar.tabbarIndex = 1;
            }
         }
      }
      
      protected function addRectTips() : void
      {
         numFight.addEventListener("mouseOver",onRectTips);
         tipEvent.addDisplayEvent("txt_hp",450);
         tipEvent.addDisplayEvent("txt_mp",455);
         tipEvent.addDisplayEvent("txt_atk",451);
         tipEvent.addDisplayEvent("txt_phyDef",456);
         tipEvent.addDisplayEvent("txt_reHP",454);
         tipEvent.addDisplayEvent("txt_reMP",459);
         tipEvent.addDisplayEvent("txt_luck",452);
         tipEvent.addDisplayEvent("txt_magRes",457);
         tipEvent.addDisplayEvent("txt_critical",453);
         tipEvent.addDisplayEvent("txt_dodge",458);
      }
      
      protected function onRectTips(param1:MouseEvent) : void
      {
         var _loc8_:UserVO = null;
         var _loc7_:Sprite = param1.currentTarget as Sprite;
         var _loc4_:String = "";
         if(currentProfession == 1)
         {
            _loc8_ = playVo.currentUserVo;
         }
         else
         {
            _loc8_ = playVo.currentUserVo.children;
         }
         var _loc3_:PowerAttributeVo = BackpackModelManager.getIns().getPowerAttributeVo();
         var _loc2_:Number = BackpackModelManager.getIns().getNewTotalFight(_loc8_);
         var _loc6_:String = weaponsTabBar.tabbarIndex == 0 ? _loc3_.newPowerIndex : _loc3_.newPowerIndex1;
         var _loc5_:Array = [Math.round(_loc8_.guardian),Math.round(100 * _loc8_.reduceMagDef) + "%",Math.round(100 * _loc8_.toughness) + "%",Math.round(100 * _loc8_.hit) + "%",Math.round(_loc8_.allsuckBlood),Math.round(_loc8_.allbackLash),Math.round(_loc8_.allSprint),Math.round(_loc8_.soar),_loc6_.split(";")[Unify.getRoleIndex(_loc8_.charID)]];
         if(atkPoints)
         {
            _loc5_.push(atkPoints[0],atkPoints[1]);
         }
         else
         {
            _loc5_.push(0,0);
         }
         var _loc9_:String = TipsManager.white(Unify.tip(460,_loc5_));
         _loc4_ += _loc9_;
         _loc4_ = TipsManager.line(_loc4_,3);
         TipsManager.getIns().showSimple(_loc4_,_loc7_);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.backFunction("title");
      }
      
      public function showTitleBtnLight() : void
      {
         titleBtnMc.buttonmc.light.play();
         titleBtnMc.buttonmc.light.visible = true;
      }
      
      protected function createNameTxt() : void
      {
         var _loc1_:String = GameData.playName;
         var _loc2_:int = _loc1_.length <= 7 ? 17 : 13;
         nameTxt = CreateComponent.createTextField(191,96,146,24,"center",_loc2_);
         nameTxt.text = _loc1_;
         nameTxt.name = "nameTxt";
         mainContent.addChild(nameTxt);
         roleTxt = CreateComponent.createTextField(382,93,87,24,"center",18,14659439);
         mainContent.addChild(roleTxt);
         roleTxt.mouseEnabled = true;
         roleTxt.name = "roleTxt";
      }
      
      protected function createRoleDisplay(param1:UserVO, param2:int, param3:int) : void
      {
         roleDisplay = new RoleDisplay();
         roleDisplay.showRoleId(param1.charID,param1);
         roleDisplay.display.x = param2;
         roleDisplay.display.y = param3;
         addChild(roleDisplay.display);
      }
      
      public function get role() : Sprite
      {
         return roleDisplay.display;
      }
      
      public function updateName() : void
      {
         nameTxt.text = GameData.playName;
      }
      
      public function updateRoleDisplay() : void
      {
         var _loc1_:UserVO = null;
         if(roleDisplay)
         {
            if(this.contains(roleDisplay.display))
            {
               this.removeChild(roleDisplay.display);
            }
            roleDisplay.destory();
            roleDisplay = null;
         }
         if(currentProfession == 1)
         {
            _loc1_ = playVo.currentUserVo;
         }
         else
         {
            _loc1_ = playVo.currentUserVo.children;
         }
         createRoleDisplay(_loc1_,276,333);
         atkpointIndex = playVo.currentUserVo.atkpointIndex;
      }
      
      protected function setData() : void
      {
         playVo = UserModelManager.getIns().getCurretPlayerInfo();
         if(!playVo)
         {
            return;
         }
         updateRoleDisplay();
         if(propMessage == null)
         {
            createPropMessage();
            createTarBar();
            createNumPageBar();
            checkboxSz = new McCheckBox();
            checkboxSz.buttonmc = mainContent["checkbox_sz"];
            checkboxSz.isButtonModel = true;
            checkboxSz.addEvent();
            checkboxSz.newAddEventListener("event-up",onShowFashion);
            showFashion();
            progressExp = new McProgressBar();
            progressExp.progressmc = mainContent["mc_exp"];
            progressExp.value = 0.5;
         }
         createPlayerPropMessage();
         numLevel.intervel = -2;
         numLevel.setTextures(getClass("numLevel"));
         numFight.setTextures(getClass("numFight"));
         numFight.name = "fightPower";
         numLevel.isCenter = true;
         this.addChild(numLevel);
         numLevel.x = 145;
         numLevel.y = 332;
         this.addChild(numFight);
         numFight.x = 215;
         numFight.y = 514;
         setAttribute();
         createTwoweapons();
      }
      
      protected function showFashion() : void
      {
         var _loc1_:int = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.showFashion;
         checkboxSz.index = _loc1_ - 1;
      }
      
      protected function onShowFashion(param1:MoonEvent) : void
      {
         backFunction({
            "way":1,
            "type":"scene.equipHandler.isShowFashion",
            "showFashion":checkboxSz.index + 1
         });
      }
      
      override protected function updateData() : void
      {
         removePlayerPropAll();
         playerPropMessage.removeFromParent(true);
         playerPropMessage = null;
         isChangeP1P2 = true;
         setData();
         isChangeP1P2 = false;
         showFashion();
         super.updateData();
      }
      
      public function updateSprite() : void
      {
         mainContent["txt_spirit"].text = "" + playVo.spirit;
      }
      
      public function setAttribute() : void
      {
         var userVo:UserVO;
         var txt:TextField;
         if(currentProfession == 1)
         {
            userVo = playVo.currentUserVo;
         }
         else
         {
            userVo = playVo.currentUserVo.children;
         }
         roleTxt.text = Unify.getRoleName(userVo.charID);
         mainContent["txt_exp"].width = 270;
         mainContent["txt_exp"].x = 200;
         mainContent["txt_exp"].text = "" + userVo.experience + "/" + ItemVoManager.getIns().getExpVoByLevel(userVo.level).upgradeEXP;
         updateSprite();
         mainContent["txt_hp"].text = "" + Unify.roundFdInt(userVo.allhpMax);
         mainContent["txt_mp"].text = "" + Unify.roundFdInt(userVo.allmpMax);
         mainContent["txt_atk"].text = "" + Unify.roundFdInt(userVo.allatk);
         mainContent["txt_phyDef"].text = "" + Unify.roundFdInt(userVo.allphyDef);
         mainContent["txt_reHP"].text = "" + Unify.roundFdInt(userVo.allreHP);
         mainContent["txt_reMP"].text = "" + Unify.roundFdInt(userVo.allreMP);
         mainContent["txt_luck"].text = "" + Unify.roundFdInt(userVo.alllucky);
         mainContent["txt_magRes"].text = Math.round(100 * userVo.allmagRes) + "%";
         mainContent["txt_critical"].text = Math.round(100 * userVo.allcritical) + "%";
         mainContent["txt_dodge"].text = Math.round(100 * userVo.alldodge) + "%";
         numLevel.number = userVo.level;
         numFight.intervel = -5;
         BackpackModelManager.getIns().requestFight({"pNum":ClickRoleHead.pNum},function(param1:*):void
         {
            atkPoints = [param1.normalAtkpoint,param1.atkpoint];
            updateFight();
         });
         if(isProgressInit)
         {
            isProgressInit = false;
            progressExp.value = userVo.experience / ItemVoManager.getIns().getExpVoByLevel(userVo.level).upgradeEXP;
         }
         if(userVo.level == CommonConfig.levelMax)
         {
            mainContent["txt_exp"].text = "";
            progressExp.value = 1;
            if(!mainContent.getChildByName("maxLevel"))
            {
               txt = CreateComponent.createTextField(285,350,120,20);
               txt.text = "当前版本已满级";
               txt.name = "maxLevel";
               mainContent.addChild(txt);
            }
         }
      }
      
      private function updateFight() : void
      {
         var _loc1_:int = 0;
         if(this.parent)
         {
            if(atkPoints && atkPoints[0] && atkPoints[1])
            {
               _loc1_ = atkpointIndex - 1;
               numFight.setTextures(getClass("numFight" + _loc1_));
               numFight.number = atkPoints[_loc1_];
               fightBg.gotoAndStop(atkpointIndex);
            }
         }
      }
      
      protected function createNumPageBar() : void
      {
         playVo.equipsBag.itemCount = 500;
         playVo.itemsBag.itemCount = 500;
         playVo.fashionsBag.itemCount = 500;
         playVo.soulBag.itemCount = 500;
         itemCount = 500;
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         numPagebar = new McNextPrevNumBar();
         numPagebar.setPageNum(5);
         numPagebar.setData(BAG_PAGES);
         numPagebar.createPageBar(671,465);
         numPagebar.newAddEventListener("change",onNumTabBarHandler);
         this.addChild(numPagebar);
         onNumTabBarHandler(null);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:Point = null;
         numTabIndex = numPagebar ? numPagebar.getCurrentPaget() - 1 : 0;
         var _loc4_:Vector.<ItemVo> = BackpackModelManager.getIns().getCurrentPageVector(itemVos,onePageNum,numTabIndex);
         removePropAll();
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            propMessage.propBodys[_loc5_].addPropByItemVo(_loc4_[_loc5_]);
            propMessage.propBodys[_loc5_].addEvent();
            propMessage.propBodys[_loc5_].newAddEventListener("click",onMouseHandler);
            propMessage.propBodys[_loc5_].newAddEventListener("mouseOver",onMouseHandler);
            if(_loc4_[_loc5_].id == 198000001 && NewGuidManager.getIns().isVer2)
            {
               _loc3_ = NewGuidManager.getIns().getCurr();
               if(_loc3_ && _loc3_.id == 61)
               {
                  _loc2_ = propMessage.propBodys[_loc5_].localToGlobal(new Point());
                  NewGuidManager.getIns().next({
                     "x":_loc2_.x,
                     "y":_loc2_.y
                  });
               }
            }
            _loc5_++;
         }
      }
      
      protected function removePropAll() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < onePageNum)
         {
            propMessage.propBodys[_loc1_].removeEvent();
            propMessage.propBodys[_loc1_].newRemoveEventListener("click",onMouseHandler);
            propMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
            _loc1_++;
         }
         propMessage.removePropAll();
      }
      
      protected function removePlayerPropAll() : void
      {
         var _loc1_:int = 0;
         if(playerPropMessage)
         {
            _loc1_ = 0;
            while(_loc1_ < playerPropMessage.propBodys.length)
            {
               playerPropMessage.propBodys[_loc1_].removeEvent();
               playerPropMessage.propBodys[_loc1_].newRemoveEventListener("click",onMouseHandler);
               playerPropMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
               playerPropMessage.propBodys[_loc1_].visible = false;
               _loc1_++;
            }
            playerPropMessage.removePropAll();
         }
      }
      
      protected function createPlayerPropMessage() : void
      {
         var _loc1_:int = 0;
         playerPropMessage = new PropMessage(getClass("propBody"),6,5,10,10);
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            playerPropMessage.propBodys[_loc1_].x = mainContent["zb_" + (int(_loc1_ + 1))].x;
            playerPropMessage.propBodys[_loc1_].y = mainContent["zb_" + (int(_loc1_ + 1))].y;
            playerPropMessage.propBodys[_loc1_].visible = false;
            _loc1_++;
         }
         this.addChild(playerPropMessage);
         changeEquip();
      }
      
      protected function changeEquip() : void
      {
         removePlayerPropAll();
         if(currentProfession == 1)
         {
            refreshEquip(playVo.currentUserVo.equipments.itemVos);
         }
         else
         {
            refreshEquip(playVo.currentUserVo.children.equipments.itemVos);
         }
      }
      
      protected function get currentProfession() : int
      {
         if(playVo.currentUserVo.currentChildern == null)
         {
            return 1;
         }
         if(playVo.currentUserVo.isUseChildren3)
         {
            if(playVo.currentUserVo.isLastChildren2)
            {
               return 2;
            }
            return 1;
         }
         return 2;
      }
      
      protected function refreshEquip(param1:Vector.<ItemVo>) : void
      {
         var _loc2_:PropBody = null;
         var _loc3_:Boolean = false;
         var _loc5_:String = null;
         roleDisplay.refreshFashion();
         if(titleProp)
         {
            titleProp.removeFromParent(true);
            titleProp = null;
         }
         for each(var _loc4_ in param1)
         {
            _loc2_ = null;
            _loc3_ = true;
            if(_loc4_ != null)
            {
               switch(_loc5_ = ItemVoManager.getIns().getPropPart(_loc4_.id))
               {
                  case "weapon":
                  case "weaponTwo":
                     _loc2_ = playerPropMessage.propBodys[1];
                     if(_loc5_ == "weapon" && currentProfession == 1)
                     {
                        addEquip(_loc2_,_loc4_);
                     }
                     else if(_loc5_ == "weaponTwo" && currentProfession == 2)
                     {
                        addEquip(_loc2_,_loc4_);
                     }
                     _loc3_ = false;
                     break;
                  case "ornament":
                     _loc2_ = playerPropMessage.propBodys[2];
                     break;
                  case "fashionWeapon":
                     _loc2_ = playerPropMessage.propBodys[0];
                     break;
                  case "armor":
                     _loc2_ = playerPropMessage.propBodys[4];
                     break;
                  case "amulet":
                     _loc2_ = playerPropMessage.propBodys[5];
                     break;
                  case "suit":
                     _loc2_ = playerPropMessage.propBodys[3];
                     break;
                  case "title":
                     addTitle(_loc4_);
               }
               if(_loc2_ && _loc3_)
               {
                  addEquip(_loc2_,_loc4_);
               }
            }
         }
      }
      
      protected function addTitle(param1:ItemVo) : void
      {
         titleProp = new PropBody(new MovieClip());
         titleProp.addPropByItemVo(param1,0,0);
         titleProp.newAddEventListener("mouseOver",onMouseHandler);
         titleProp.addEvent();
         titleProp.x = 205;
         titleProp.y = 129;
         this.addChild(titleProp);
      }
      
      protected function addEquip(param1:PropBody, param2:ItemVo) : void
      {
         param1.addPropByItemVo(param2);
         param1.visible = true;
         param1.addEvent();
         param1.newAddEventListener("click",onMouseHandler);
         param1.newAddEventListener("mouseOver",onMouseHandler);
      }
      
      protected function createPropMessage() : void
      {
         propMessage = new PropMessage(getClass("propBody"),onePageNum,5,6,7);
         this.addChild(propMessage);
         propMessage.x = 511;
         propMessage.y = 130;
         itemVos = playVo.equipsBag.itemVos;
         changeProp();
      }
      
      protected function changeProp() : void
      {
         onNumTabBarHandler(null);
      }
      
      protected function onMouseHandler(param1:MoonEvent) : void
      {
         clickPropBody = param1.currentTarget as PropBody;
         if(param1.type == "click")
         {
            if(clickPropBody.prop.part == "amulet" && BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isCanEquMagicWeapon() == false && GameData.playerIsInTown == false)
            {
               return;
            }
            if(clickPropBody.parent == playerPropMessage)
            {
               backFunction({
                  "way":1,
                  "type":"scene.equipHandler.unEquip1",
                  "itemId":clickPropBody.prop.ID,
                  "part":clickPropBody.prop.part
               });
               TipsManager.getIns().removeTips();
               return;
            }
            MenuManager.getIns().backpackMenu(clickPropBody,clickPropBody.prop);
            MenuManager.getIns().backFunction = menuBackFunction;
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            if(this.mouseX < 480)
            {
               TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,"body");
            }
            else
            {
               TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,"backpack");
            }
         }
      }
      
      protected function menuBackFunction(param1:String) : void
      {
         var data:Object;
         var key:String;
         var id:Number;
         var vo:SoulBeadVo;
         var warnBar:WarnBar;
         var quality:int;
         var type:int;
         var pName:String;
         var isWarn:Boolean;
         var spirit:int;
         var str:String = param1;
         var prop:Prop = clickPropBody.prop;
         if(str == "1")
         {
            data = {
               "way":1,
               "type":"scene.equipHandler.equip1",
               "entityId":prop.itemVo.entityId,
               "part":prop.part
            };
            if(currentProfession == 1 && ItemVoManager.getIns().getPropPart(prop.ID) == "weaponTwo")
            {
               CreateComponent.createAutoWarnBar("请使用同职业系法的武器",3,100);
               return;
            }
            if(currentProfession == 2 && ItemVoManager.getIns().getPropPart(prop.ID) == "weapon")
            {
               CreateComponent.createAutoWarnBar("请使用同职业系法的武器",3,100);
               return;
            }
            if(prop.equipmentVo)
            {
               data.equType = prop.equipmentVo.equType;
            }
            else
            {
               data.equType = 0;
            }
            if(prop.soulVo)
            {
               for(key in prop.itemVo.soulBeads)
               {
                  id = Number(prop.itemVo.soulBeads[key]);
                  vo = Unify.vo(id,"SoulBead.xml");
                  if(!vo.isZhu())
                  {
                     if(!SoulModelManager.getIns().checkSameStone(vo.id,935))
                     {
                        return;
                     }
                  }
               }
            }
         }
         else if(str == "2")
         {
            data = {
               "way":1,
               "type":"scene.playerHandler.sellItem",
               "itemId":prop.ID,
               "entityId":prop.itemVo.entityId,
               "num":prop.itemVo.count
            };
            if(prop.equipmentVo)
            {
            }
            if(prop.itemVo.inlayInfo && prop.itemVo.inlayInfo.length > 0)
            {
               CreateComponent.createAutoWarnBar("",3,89);
               return;
            }
            quality = ItemVoManager.getIns().getPropQuality(prop.ID);
            type = ItemVoManager.getIns().getPropClass(prop.ID);
            pName = ItemVoManager.getIns().getPropName(prop.ID);
            if(type == 1 && quality >= 1)
            {
               isWarn = true;
            }
            else if(type == 2 || type == 4)
            {
               if(quality >= 3)
               {
                  isWarn = true;
               }
            }
            else if(type == 3)
            {
               isWarn = true;
            }
            if(isWarn == true)
            {
               warnBar = CreateComponent.createWarnBar("你确定要出售" + pName + "吗？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarnBar:Function;
                  return onWarnBar = function(param1:MoonEvent):void
                  {
                     data.isWarn = isWarn;
                     backFunction(data);
                  };
               })());
               return;
            }
         }
         else if(str == "3")
         {
            if(prop.propVo.openModule == "-1")
            {
               data = {
                  "way":1,
                  "type":"scene.playerHandler.useItem1",
                  "itemId":prop.ID,
                  "propType":prop.propType
               };
            }
            else
            {
               data = {
                  "type":"openModule",
                  "vo":prop.propVo
               };
            }
         }
         else if(str == "5")
         {
            data = {
               "way":2,
               "vo":prop
            };
         }
         else
         {
            if(str == "6")
            {
               if(prop.propVo && prop.propVo.isResolve)
               {
                  Unify.sendNotification("OPEN_MODULE",{"openModule":"stoneJoinMelt"});
                  return;
               }
               if(prop.propVo && prop.propVo.resolveId > 0)
               {
                  Unify.sendNotification("CMD_ITEM_RESOLVE",prop.ID);
                  return;
               }
               spirit = prop.magicweaponVo.getFenJieSpirit(prop.itemVo.level);
               warnBar = CreateComponent.createWarnBar("法宝分解后将获得" + spirit + "灵魂，且法宝将被销毁。\n你确定分解法宝吗？");
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onWarnBar:Function;
                  return onWarnBar = function(param1:MoonEvent):void
                  {
                     data = {
                        "way":4,
                        "type":"scene.itemHandler.resolveMagic",
                        "eId":prop.itemVo.entityId
                     };
                     data.isWarn = true;
                     backFunction(data);
                  };
               })());
               return;
            }
            if(Number(str) == 12)
            {
               Unify.sendNotification("CMD_CREATE_MODULE",prop.propVo,"batch");
               return;
            }
            if(Number(str) == 13)
            {
               if(DirectItemUse.supports(prop.propVo))
               {
                  backFunction({"type":"batchUse","vo":prop.propVo});
               }
               return;
            }
         }
         backFunction(data);
      }
      
      protected function createTarBar() : void
      {
         var _loc1_:Array = new Array("btn_zb","btn_dj","btn_sz");
         if(this.getMc("btn_hq"))
         {
            _loc1_.push("btn_hq");
         }
         tabMcBarProp = getMcTabBar(_loc1_,mainContent);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:TabBar = param1.currentTarget as TabBar;
         if(_loc2_ == tabMcBarProp)
         {
            mainContent.btn_yjmc.visible = false;
            if(param1.data == 0)
            {
               itemVos = playVo.equipsBag.itemVos;
               mainContent.btn_yjmc.visible = true;
            }
            else if(param1.data == 1)
            {
               itemVos = playVo.itemsBag.itemVos;
            }
            else if(param1.data == 2)
            {
               itemVos = playVo.fashionsBag.itemVos;
            }
            else if(param1.data == 3)
            {
               itemVos = playVo.soulBag.itemVos;
            }
            Unify.sendNotification("OPEN_SOUL_BODY",param1.data);
            if(numPagebar)
            {
               this.createNumPageBar();
            }
         }
         else if(_loc2_ == weaponsTabBar)
         {
            if(isChangeP1P2)
            {
               return;
            }
            if(UserModelManager.canUseProfession(playVo.currentUserVo.charID) == false)
            {
               if(_loc2_.tabbarIndex == 1)
               {
                  CreateComponent.createAutoWarnBar("通关万妖穴后开启",3,101);
                  _loc2_.tabbarIndex = 0;
               }
               return;
            }
            if(GameData.playerIsInTown == false)
            {
               if(pNum == 1)
               {
                  if(_loc2_.tabbarIndex == 0)
                  {
                     if(playVo.p1.children.changeCD > 0)
                     {
                        _loc2_.tabbarIndex = 1;
                        return;
                     }
                  }
                  else if(_loc2_.tabbarIndex == 1)
                  {
                     if(playVo.p1.changeCD > 0)
                     {
                        _loc2_.tabbarIndex = 0;
                        return;
                     }
                  }
               }
               else if(_loc2_.tabbarIndex == 0)
               {
                  if(playVo.p2.children.changeCD > 0)
                  {
                     _loc2_.tabbarIndex = 1;
                     return;
                  }
               }
               else if(_loc2_.tabbarIndex == 1)
               {
                  if(playVo.p2.changeCD > 0)
                  {
                     _loc2_.tabbarIndex = 0;
                     return;
                  }
               }
            }
            if(_loc2_.tabbarIndex == 0)
            {
               if(GameData.playerIsInTown)
               {
                  playVo.currentUserVo.currentChildern = null;
               }
            }
            else if(GameData.playerIsInTown)
            {
               if(UserModelManager.canUseProfession(playVo.currentUserVo.charID))
               {
                  playVo.currentUserVo.currentChildern = playVo.currentUserVo.children;
               }
            }
            if(Boolean(backFunction))
            {
               backFunction({
                  "way":3,
                  "pNum":pNum,
                  "type":int(_loc2_.tabbarIndex + 1)
               });
            }
            updateEquip();
            updateRoleDisplay();
         }
      }
      
      public function isChangeEquip(param1:String) : int
      {
         var _loc2_:* = null;
         var _loc3_:ItemVo = playVo.getBodyByEntityId(param1,playVo.pNum);
         switch(ItemVoManager.getIns().getPropPart(_loc3_.id))
         {
            case "suit":
               return 4;
            case "weapon":
            case "weaponTwo":
            case "soulArmour":
               return 2;
            case "ornament":
            case "soulWeapon":
               return 3;
            case "fashionWeapon":
               return 1;
            case "armor":
            case "soulHelmet":
               return 5;
            case "amulet":
            case "soulOrnamen":
               return 6;
            default:
               return -1;
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function getText(param1:String) : TextField
      {
         return mainContent[param1];
      }
      
      public function getMainContent() : MovieClip
      {
         return mainContent;
      }
      
      public function get data() : Array
      {
         return [];
      }
      
      public function updateBag() : void
      {
         changeProp();
      }
      
      public function updateNumPage() : void
      {
         createNumPageBar();
         updateSprite();
      }
      
      public function updateEquip() : void
      {
         changeEquip();
         setAttribute();
      }
      
      public function get tabbarIndex() : int
      {
         return tabMcBarProp.tabbarIndex;
      }
      
      public function get isSoulBag() : Boolean
      {
         return tabMcBarProp.tabbarIndex === 3;
      }
      
      override public function destroy() : void
      {
         this.removeEventListener(MouseEvent.MOUSE_DOWN,onBagMouseDown,true);
         this.removeEventListener(MouseEvent.CLICK,onBagClick,true);
         if(stage)
         {
            stage.removeEventListener(MouseEvent.MOUSE_UP,onBagMouseUp);
            stage.removeEventListener(KeyboardEvent.KEY_DOWN,onBagKeyDown,true);
         }
         endBagDrag();
         if(propMessage)
         {
            propMessage.alpha = 1;
         }
         super.destroy();
         if(propMessage)
         {
            removePropAll();
            propMessage.dispose();
            propMessage = null;
         }
         if(playerPropMessage)
         {
            removePlayerPropAll();
            playerPropMessage.dispose();
            playerPropMessage = null;
         }
         if(tabMcBarProp)
         {
            tabMcBarProp.dispose();
            tabMcBarProp = null;
         }
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         if(checkboxSz)
         {
            checkboxSz.removeEvent();
            checkboxSz.newRemoveEventListener("event-up",onShowFashion);
            checkboxSz.dispose();
            checkboxSz = null;
         }
         if(listBar)
         {
            listBar.dispose();
            listBar.removeFromParent();
            listBar = null;
         }
         if(roleDisplay)
         {
            roleDisplay.destory();
            roleDisplay = null;
         }
         if(tipEvent)
         {
            tipEvent.dispose();
            tipEvent = null;
         }
         atkPoints = null;
         mainContent = null;
      }

      private function onBagMouseDown(event:MouseEvent) : void
      {
         endBagDrag();
         suppressNextClick = false;
         if(!stage || !propMessage || !itemVos)
         {
            return;
         }
         var point:Point = new Point(event.stageX,event.stageY);
         var slot:int = bagSlotAt(point);
         var index:int = numTabIndex * onePageNum + slot;
         if(slot < 0 || index < 0 || index >= itemVos.length)
         {
            return;
         }
         sourceItems = itemVos;
         movingItem = itemVos[index];
         pressPoint = point;
         dragPoint = point;
         dragStage = stage;
         dragStage.addEventListener(MouseEvent.MOUSE_MOVE,onBagMouseMove,true);
         dragStage.addEventListener(MouseEvent.MOUSE_MOVE,onBagMouseMove);
         dragStage.addEventListener(MouseEvent.MOUSE_UP,onBagMouseUp,true);
         dragStage.addEventListener(MouseEvent.MOUSE_UP,onBagMouseUp);
         dragStage.addEventListener(Event.DEACTIVATE,onBagDeactivate);
         if(dragStage.nativeWindow)
         {
            dragStage.nativeWindow.addEventListener(Event.DEACTIVATE,onBagDeactivate);
            dragStage.nativeWindow.addEventListener(NativeWindowDisplayStateEvent.DISPLAY_STATE_CHANGE,onBagDisplayChange);
         }
         holdTimer = setTimeout(enableCrossPageDrag,3000);
      }

      private function bagSlotAt(point:Point) : int
      {
         for(var i:int = 0;i < propMessage.propBodys.length;i++)
         {
            var body:PropBody = propMessage.propBodys[i];
            if(body.visible && body.getBounds(dragStage || stage).containsPoint(point))
            {
               return i;
            }
         }
         return -1;
      }

      private function enableCrossPageDrag() : void
      {
         if(!movingItem || sourceItems != itemVos || !dragStage)
         {
            endBagDrag();
            return;
         }
         startBagDrag();
         crossPageDrag = true;
         propMessage.alpha = 0.38;
         dragStage.addEventListener(KeyboardEvent.KEY_DOWN,onBagKeyDown,true);
         dragStage.addEventListener(KeyboardEvent.KEY_DOWN,onBagKeyDown);
      }

      private function startBagDrag() : void
      {
         if(isRearranging)
         {
            return;
         }
         isRearranging = true;
         suppressNextClick = true;
         dragGhost = new Prop(movingItem.id);
         dragGhost.itemVo = movingItem;
         dragGhost.name = "bag_drag_ghost";
         dragGhost.mouseEnabled = dragGhost.mouseChildren = false;
         dragGhost.alpha = 0.85;
         this.addChild(dragGhost);
         positionBagGhost();
      }

      private function onBagKeyDown(event:KeyboardEvent) : void
      {
         if(!crossPageDrag || !numPagebar || (event.keyCode != Keyboard.A && event.keyCode != Keyboard.D))
         {
            return;
         }
         event.preventDefault();
         event.stopImmediatePropagation();
         var page:int = numPagebar.getCurrentPaget();
         var next:int = Math.max(1,Math.min(BAG_PAGES,page + (event.keyCode == Keyboard.A ? -1 : 1)));
         if(page != next)
         {
            numPagebar.setCurrentPaget(next);
         }
      }

      private function onBagMouseMove(event:MouseEvent) : void
      {
         if(!movingItem)
         {
            return;
         }
         if(!event.buttonDown)
         {
            onBagDeactivate(event);
            return;
         }
         dragPoint = new Point(event.stageX,event.stageY);
         if(!isRearranging && Point.distance(dragPoint,pressPoint) >= 6)
         {
            startBagDrag();
         }
         positionBagGhost();
      }

      private function positionBagGhost() : void
      {
         if(dragGhost && dragPoint)
         {
            var point:Point = this.globalToLocal(dragPoint);
            dragGhost.x = point.x - 25;
            dragGhost.y = point.y - 25;
         }
      }

      private function onBagClick(event:MouseEvent) : void
      {
         if(suppressNextClick)
         {
            suppressNextClick = false;
            event.stopImmediatePropagation();
         }
      }

      private function onBagDeactivate(event:Event) : void
      {
         endBagDrag();
         suppressNextClick = false;
      }

      private function onBagDisplayChange(event:NativeWindowDisplayStateEvent) : void
      {
         if(event.afterDisplayState == "minimized")
         {
            onBagDeactivate(event);
         }
      }

      private function onBagMouseUp(event:MouseEvent) : void
      {
         var reordered:Boolean = false;
         if(isRearranging && movingItem && itemVos && sourceItems == itemVos)
         {
            var slot:int = bagSlotAt(new Point(event.stageX,event.stageY));
            var oldIndex:int = itemVos.indexOf(movingItem);
            var newIndex:int = Math.min(numTabIndex * onePageNum + slot,itemVos.length - 1);
            if(slot >= 0 && oldIndex >= 0 && oldIndex != newIndex)
            {
               itemVos.splice(oldIndex,1);
               itemVos.splice(newIndex,0,movingItem);
               persistBagOrder();
               reordered = true;
            }
         }
         endBagDrag();
         if(reordered)
         {
            onNumTabBarHandler(null);
         }
      }

      private function persistBagOrder() : void
      {
         var save:Object = LocalServerMethod.curSave;
         var field:String = itemVos == playVo.equipsBag.itemVos ? "equipsBag"
            : itemVos == playVo.itemsBag.itemVos ? "itemsBag"
            : itemVos == playVo.fashionsBag.itemVos ? "fashionsBag" : "soulBag";
         var stored:Array = save && save[field] ? save[field].items as Array : null;
         var rows:Object = {};
         if(stored)
         {
            for each(var row:Object in stored)
            {
               if(row)
               {
                  var key:String = bagItemKey(row);
                  if(!rows[key])
                  {
                     rows[key] = [];
                  }
                  rows[key].push(row);
               }
            }
         }
         for(var i:int = 0;i < itemVos.length;i++)
         {
            var item:ItemVo = itemVos[i];
            item.bagOrder = i;
            var matching:Array = rows[bagItemKey(item)] as Array;
            if(matching && matching.length)
            {
               matching.shift().bagOrder = i;
            }
         }
         if(stored)
         {
            LocalHold.saveDataAll();
         }
      }

      private function bagItemKey(item:Object) : String
      {
         return item.entityId && item.entityId != "-1" && item.entityId != "0" ? "entity:" + item.entityId : "item:" + item.id;
      }

      private function endBagDrag() : void
      {
         clearTimeout(holdTimer);
         if(propMessage)
         {
            propMessage.alpha = 1;
         }
         if(dragStage)
         {
            dragStage.removeEventListener(KeyboardEvent.KEY_DOWN,onBagKeyDown,true);
            dragStage.removeEventListener(KeyboardEvent.KEY_DOWN,onBagKeyDown);
            dragStage.removeEventListener(MouseEvent.MOUSE_MOVE,onBagMouseMove,true);
            dragStage.removeEventListener(MouseEvent.MOUSE_MOVE,onBagMouseMove);
            dragStage.removeEventListener(MouseEvent.MOUSE_UP,onBagMouseUp,true);
            dragStage.removeEventListener(MouseEvent.MOUSE_UP,onBagMouseUp);
            dragStage.removeEventListener(Event.DEACTIVATE,onBagDeactivate);
            if(dragStage.nativeWindow)
            {
               dragStage.nativeWindow.removeEventListener(Event.DEACTIVATE,onBagDeactivate);
               dragStage.nativeWindow.removeEventListener(NativeWindowDisplayStateEvent.DISPLAY_STATE_CHANGE,onBagDisplayChange);
            }
         }
         if(dragGhost)
         {
            dragGhost.removeFromParent(true);
            dragGhost = null;
         }
         dragStage = null;
         movingItem = null;
         sourceItems = null;
         pressPoint = dragPoint = null;
         isRearranging = crossPageDrag = false;
      }
   }
}
