package modules.person
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingVo;
   import modules.backPack.BackPackModule;
   import modules.utils.CreateComponent;
   import modules.utils.CreateUserData;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McCheckBox;
   import org.moon.sun.McProgressBar;
   
   public class PersonModule extends BackPackModule
   {
      
      private var userVo:UserVO;
      
      private var txt_hp:TextField;
      
      private var txt_atk:TextField;
      
      private var txt_luck:TextField;
      
      private var txt_critical:TextField;
      
      private var txt_reHP:TextField;
      
      private var txt_mp:TextField;
      
      private var txt_phyDef:TextField;
      
      private var txt_magRes:TextField;
      
      private var txt_dodge:TextField;
      
      private var txt_reMP:TextField;
      
      private var txt_exp:TextField;
      
      private var txt_name:TextField;
      
      private var devLocal_data:Object;
      
      private var param:Object;
      
      private var equip:Equipment;
      
      public function PersonModule(param1:Object)
      {
         this.param = param1;
         this.devLocal_data = param1.data;
         userVo = CreateUserData.getUserVo(devLocal_data);
         equip = userVo.equipments;
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "person";
         mainContent = getMovieClip("main_panel");
         tipEvent = new TipEvent(mainContent);
         this.addChild(mainContent);
      }
      
      private function createNumberCom() : void
      {
         numLevel.setTextures(getClass("numLevel"));
         numFight.setTextures(getClass("numFight"));
         numLevel.isCenter = true;
         this.addChild(numLevel);
         numLevel.x = 320;
         numLevel.y = 328;
         this.addChild(numFight);
         numFight.x = 378;
         numFight.y = 500;
      }
      
      private function createText() : void
      {
         txt_hp = CreateComponent.createTextField(346.6,369.75,121,20.4,"center",14,16777215,false);
         this.addChild(txt_hp);
         txt_atk = CreateComponent.createTextField(346.6,396.5,121,20.4,"center",14,16777215,false);
         this.addChild(txt_atk);
         txt_luck = CreateComponent.createTextField(347,423.9,121,20.4,"center",14,16777215,false);
         this.addChild(txt_luck);
         txt_critical = CreateComponent.createTextField(346.65,450.55,121,20.4,"center",14,16777215,false);
         this.addChild(txt_critical);
         txt_reHP = CreateComponent.createTextField(346.85,477.6,121,20.4,"center",14,16777215,false);
         this.addChild(txt_reHP);
         txt_mp = CreateComponent.createTextField(516.65,369.75,121,20.4,"center",14,16777215,false);
         this.addChild(txt_mp);
         txt_phyDef = CreateComponent.createTextField(517,396.5,121,20.4,"center",14,16777215,false);
         this.addChild(txt_phyDef);
         txt_magRes = CreateComponent.createTextField(517,423.8,121,20.4,"center",14,16777215,false);
         this.addChild(txt_magRes);
         txt_dodge = CreateComponent.createTextField(516.8,450.6,121,20.4,"center",14,16777215,false);
         this.addChild(txt_dodge);
         txt_reMP = CreateComponent.createTextField(517,477.6,121,20.4,"center",14,16777215,false);
         this.addChild(txt_reMP);
         txt_exp = CreateComponent.createTextField(443.35,340.4,121,20.4,"center",14,16777215,false);
         this.addChild(txt_exp);
      }
      
      override protected function init() : void
      {
         super.init();
         setData();
      }
      
      override protected function setData() : void
      {
         updateRoleDisplay();
         checkboxSz = new McCheckBox();
         checkboxSz.buttonmc = mainContent["checkbox_sz"];
         checkboxSz.index = 1;
         progressExp = new McProgressBar();
         progressExp.progressmc = mainContent["mc_exp"];
         progressExp.value = 0.5;
         createPlayerPropMessage();
         createText();
         createNumberCom();
         setAttribute();
         addRectTips();
         createNameTxt();
         createTwoweapons();
         tipEvent.addDisplayEvent("roleTxt",0,"点击可查看个人展览信息");
         tipEvent.addClickEvent("roleTxt",function():void
         {
            Unify.sendNotification("CMD_CREATE_PERSON",{
               "uid":param.uid,
               "rid":param.rid,
               "index":1
            },"personalShow");
            TipsManager.getIns().removeTips();
         },1);
      }
      
      override protected function createNameTxt() : void
      {
         var _loc1_:String = param.name;
         var _loc2_:int = _loc1_.length <= 7 ? 17 : 13;
         txt_name = CreateComponent.createTextField(366.7,109.3,146.4,24.25,"center",_loc2_,16777215,false);
         this.addChild(txt_name);
         txt_name.text = _loc1_;
         roleTxt = CreateComponent.createTextField(546,109,82,24,"center",18,14659439);
         roleTxt.name = "roleTxt";
         roleTxt.mouseEnabled = true;
         mainContent.addChild(roleTxt);
         roleTxt.text = Unify.getRoleName(userVo.charID);
      }
      
      override protected function createTwoweapons() : void
      {
         var _loc2_:int = userVo.charID;
         weaponsTabBar = CreateComponent.createTwoProfession(540,135);
         weaponsTabBar.newAddEventListener("change",onTabbarChange);
         var _loc3_:McButton = weaponsTabBar.getMcButtonByIndex(0);
         var _loc4_:McButton = weaponsTabBar.getMcButtonByIndex(1);
         mainContent.addChild(_loc3_.buttonmc);
         mainContent.addChild(_loc4_.buttonmc);
         var _loc1_:int = Unify.getRoleFrameIndex(_loc2_) + 1;
         _loc3_.buttonmc.icon.gotoAndStop(_loc1_);
         _loc1_ = Unify.getRoleFrameIndex(userVo.children.charID) + 1;
         _loc4_.buttonmc.icon.gotoAndStop(_loc1_);
         weaponsTabBar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         userVo = CreateUserData.getUserVo(devLocal_data);
         if(weaponsTabBar.tabbarIndex == 1)
         {
            userVo = userVo.children;
         }
         updateEquip();
         updateRoleDisplay();
      }
      
      private function getWingConfig(param1:Object) : ItemVo
      {
         var _loc6_:ItemVo = null;
         var _loc5_:Object = null;
         var _loc3_:WingVo = null;
         var _loc9_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:String = null;
         var _loc2_:Number = NaN;
         if(param1)
         {
            _loc6_ = new ItemVo();
            _loc6_.buildFromObject(param1);
            _loc5_ = {};
            _loc3_ = ItemVoManager.getIns().getWingVoById(param1.id);
            _loc9_ = 0;
            while(_loc9_ < _loc6_.featherInfo.length)
            {
               _loc7_ = _loc6_.featherInfo[_loc9_];
               for(var _loc4_:String in _loc7_)
               {
                  if(_loc4_ != "id" && _loc4_ != "pos" && _loc4_ != "entityId")
                  {
                     if(_loc5_[_loc4_] == null)
                     {
                        _loc5_[_loc4_] = Number(_loc7_[_loc4_]);
                     }
                     else
                     {
                        var _loc10_:String = _loc4_;
                        var _loc11_:Number = _loc5_[_loc10_] + Number(_loc7_[_loc4_]);
                        _loc5_[_loc10_] = _loc11_;
                     }
                  }
               }
               _loc9_++;
            }
            _loc9_ = 0;
            while(_loc9_ < _loc3_.openTs.length)
            {
               _loc8_ = _loc3_.openTs[_loc9_];
               _loc2_ = Number(_loc3_.openVs[_loc9_]);
               if(_loc5_.hasOwnProperty(_loc8_))
               {
                  if(_loc5_[_loc8_] >= _loc2_)
                  {
                     _loc6_[_loc8_] = Number(_loc3_.attributVs[_loc9_]);
                  }
               }
               _loc9_++;
            }
         }
         return _loc6_;
      }
      
      private function getTitleConfig(param1:Object) : ItemVo
      {
         var _loc2_:ItemVo = null;
         if(param1)
         {
            _loc2_ = new ItemVo();
            _loc2_.buildFromObject(ItemVoManager.getIns().getTitleVoById(param1.id));
         }
         return _loc2_;
      }
      
      override protected function addTitle(param1:ItemVo) : void
      {
         if(userVo.equipments.wardRobeTitle > 0)
         {
            param1 = new ItemVo(userVo.equipments.wardRobeTitle);
         }
         titleProp = new PropBody(new MovieClip());
         titleProp.addPropByItemVo(param1,0,0);
         titleProp.x = 385;
         titleProp.y = 144;
         this.addChild(titleProp);
      }
      
      override protected function changeEquip() : void
      {
         removePlayerPropAll();
         refreshEquip(userVo.equipments.itemVos);
      }
      
      override protected function get currentProfession() : int
      {
         return weaponsTabBar ? weaponsTabBar.tabbarIndex + 1 : 1;
      }
      
      override protected function onMouseHandler(param1:MoonEvent) : void
      {
         clickPropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,"body",userVo);
         }
      }
      
      override public function updateRoleDisplay() : void
      {
         if(roleDisplay)
         {
            if(this.contains(roleDisplay.display))
            {
               this.removeChild(roleDisplay.display);
            }
            roleDisplay.destory();
            roleDisplay = null;
         }
         createRoleDisplay(userVo,430,310);
      }
      
      override public function setAttribute() : void
      {
         txt_hp.text = "" + Math.round(userVo.hpMax);
         txt_mp.text = "" + Math.round(userVo.mpMax);
         txt_atk.text = "" + Math.round(userVo.atk);
         txt_phyDef.text = "" + Math.round(userVo.phyDef);
         txt_reHP.text = "" + Math.round(userVo.reHP);
         txt_reMP.text = "" + Math.round(userVo.reMP);
         txt_luck.text = "" + Math.round(userVo.lucky);
         txt_magRes.text = Math.round(100 * userVo.magRes) + "%";
         txt_critical.text = Math.round(100 * userVo.critical) + "%";
         txt_dodge.text = Math.round(100 * userVo.dodge) + "%";
         numLevel.number = userVo.level;
         numFight.intervel = -5;
         numFight.number = this.devLocal_data["atkpoint" + currentProfession];
         if(isProgressInit)
         {
            isProgressInit = false;
            progressExp.value = userVo.experience / ItemVoManager.getIns().getExpVoByLevel(userVo.level).upgradeEXP;
         }
         txt_exp.text = "" + userVo.experience + "/" + ItemVoManager.getIns().getExpVoByLevel(userVo.level).upgradeEXP;
         if(userVo.level == CommonConfig.levelMax)
         {
            txt_exp.text = "当前版本已满级";
            progressExp.value = 1;
         }
      }
      
      override protected function addRectTips() : void
      {
         var _loc1_:Sprite = CreateComponent.createRect(300,40,0,0);
         _loc1_.x = 300;
         _loc1_.y = 500;
         mainContent.addChild(_loc1_);
         _loc1_.addEventListener("mouseOver",onRectTips);
      }
      
      override protected function onRectTips(param1:MouseEvent) : void
      {
         var _loc3_:Sprite = param1.currentTarget as Sprite;
         var _loc2_:String = TipsManager.bule("其它属性") + "<br>";
         _loc2_ += TipsManager.white("守护: " + Math.round(userVo.guardian)) + "<br>";
         _loc2_ += TipsManager.white("破魔: " + Math.round(100 * userVo.reduceMagDef) + "%") + "<br>";
         _loc2_ += TipsManager.white("韧性: " + Math.round(100 * userVo.toughness) + "%") + "<br>";
         _loc2_ += TipsManager.white("命中: " + Math.round(100 * userVo.hit) + "%") + "<br>";
         _loc2_ += TipsManager.white("吸血: " + Math.round(userVo.suckBlood) + "") + "<br>";
         _loc2_ += TipsManager.white("反伤: " + Math.round(userVo.backLash) + "") + "<br>";
         _loc2_ = TipsManager.line(_loc2_,3);
         TipsManager.getIns().showSimple(_loc2_,_loc3_);
      }
      
      override public function destroy() : void
      {
         userVo = null;
         txt_hp = null;
         txt_atk = null;
         txt_luck = null;
         txt_critical = null;
         txt_reHP = null;
         txt_mp = null;
         txt_phyDef = null;
         txt_magRes = null;
         txt_dodge = null;
         txt_reMP = null;
         txt_exp = null;
         txt_name = null;
         super.destroy();
      }
   }
}

