package modules.magicweapon
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.DragonParamLoader;
   import models.configs.CommonConfig;
   import models.managers.ClickRoleHead;
   import models.managers.DragonResourceManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.ResourceVO;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponLevVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.basic.BasicHelp;
   import modules.magicweapon.model.MagicModelManager;
   import modules.utils.AttributeValue;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.propskill.PropBodySkill;
   import modules.utils.propskill.PropMessage;
   import modules.utils.propskill.PropSkill;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McCheckBox;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   
   public class MagicWeaponModule extends ModuleBasic
   {
      
      private var mcTabbar:McTabBar;
      
      private var mcPropgress:McProgressBar;
      
      private var itemPropgress:McProgressBar;
      
      private var currentUserVo:UserVO;
      
      private var nameText:TextField;
      
      private var skillNameText:TextField;
      
      private var skillDescribeText:TextField;
      
      private var magicDescribeText:TextField;
      
      private var spriteText:TextField;
      
      private var luckyText:TextField;
      
      private var propSkillMessage:PropMessage;
      
      private var propNameText:TextField;
      
      private var itemVo:ItemVo;
      
      private var magicweapon:MovieClip;
      
      private var magicweaponAr:Armature;
      
      private var magicweaponVo:MagicweaponVo;
      
      private var tip:TipEvent;
      
      private var deleted:Boolean;
      
      private var _normalUrl2:String;
      
      private var _dragonInter:uint;
      
      protected var checkboxSz:McCheckBox;
      
      protected var attklContainer:MovieClip;
      
      protected var tabbar:McTabBar;
      
      protected var txts:Array = [];
      
      public function MagicWeaponModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         var _loc4_:int = 0;
         var _loc1_:String = null;
         this.moduleName = "magicweapon";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         attklContainer = mainContent["attklContainer"];
         tip = new TipEvent(mainContent);
         mcPropgress = getMcProgress(mainContent["mc_exp"]);
         itemPropgress = getMcProgress(mainContent["item_exp"]);
         mainContent["itemBg"].y = mainContent["spiritBg"].y;
         mainContent["item_exp"].y = mainContent["mc_exp"].y;
         nameText = devLocal_createTextField(172,150,115,23,"center",16,16776960,true);
         skillNameText = devLocal_createTextField(556,182,111,23,"left",16,0,false);
         skillDescribeText = devLocal_createTextField(556,203,225,50,"left",14,0,false);
         propNameText = devLocal_createTextField(142,425,90,22,"right",18,16763904);
         spriteText = devLocal_createTextField(191,427,227,20);
         luckyText = devLocal_createTextField(556,511,111,25,"left",16,16777215,true);
         magicDescribeText = devLocal_createTextField(495,375,274,80,"none",14,0,false);
         magicDescribeText.multiline = true;
         magicDescribeText.wordWrap = true;
         var _loc2_:Array = ["法宝洗炼石","成长率洗炼石","五行洗炼石"];
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            _loc1_ = "txt_num_" + _loc4_;
            txts.push(mainContent[_loc1_]);
            tip.addDisplayEvent(_loc1_,0,_loc2_[_loc4_ - 1]);
            _loc4_++;
         }
         initPlayerHead(false,new Point(2,171),new Point(2,300));
         initSkill();
         updateData();
         isShowFreeBtn();
         clearInterval(this._dragonInter);
         this._dragonInter = setInterval(this.updateArmature,33);
         help = new BasicHelp(mainContent);
         help.setHelpTipId(252);
         tabbar = this.getMcTabBar(["tabBtn0","tabBtn1"],mainContent,false);
         tabbar.tabbarIndex = 0;
         checkboxSz = new McCheckBox();
         checkboxSz.buttonmc = mainContent["checkbox_sz"];
         checkboxSz.isButtonModel = true;
         checkboxSz.addEvent();
         checkboxSz.newAddEventListener("event-up",onShowSkill);
         showSkill();
         var _loc3_:MovieClip = this.getMc("titleIcon");
         checkboxSz.buttonmc.visible = false;
         if(ItemVoManager.getIns().levelIsPassById(CommonConfig.magicweaponDungeonId))
         {
            _loc3_.gotoAndStop(2);
            checkboxSz.buttonmc.visible = Unify.showChangeMagic == 3;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("OPEN_SKILL",tabbar.tabbarIndex == 1);
      }
      
      protected function showSkill() : void
      {
         var _loc1_:String = ClickRoleHead.userVo.skillAmulet as String;
         if(_loc1_ == null || _loc1_ == "")
         {
            checkboxSz.index = 0;
            Unify.hide(tabbar.mcButtons);
         }
         else
         {
            checkboxSz.index = 1;
            Unify.show(tabbar.mcButtons);
         }
      }
      
      protected function onShowSkill(param1:MoonEvent) : void
      {
         var entityId:String;
         var proxy:RequestProxy;
         var e:MoonEvent = param1;
         this.addCover(1);
         entityId = checkboxSz.index == 1 ? itemVo.entityId : "";
         proxy = new RequestProxy();
         proxy.sendMessage("scene.playerFourthHandler.skillAmulet",function(param1:*):void
         {
            ClickRoleHead.userVo.getRootUservo().skillAmulet = param1.skillAmulet;
            ClickRoleHead.userVo.getRootUservo().children.skillAmulet = param1.skillAmulet;
            ClickRoleHead.userVo.getRootUservo().children2.skillAmulet = param1.skillAmulet;
            proxy.sendNotification("NF_PLAYER_CHANGE_MAGIC_WEAPON",ClickRoleHead.pNum);
            showSkill();
         },{
            "pNum":ClickRoleHead.pNum,
            "entityId":entityId
         });
      }
      
      public function isShowFreeBtn() : void
      {
         mainContent["btn_mfcz"].visible = false;
         mainContent["btn_sxcz"].visible = true;
         if(VipModelManager.getIns().vipVo.amuletResetNum > VipModelManager.getIns().vipInfoVo.magicEquipNum)
         {
            mainContent["btn_mfcz"].visible = true;
            mainContent["btn_sxcz"].visible = false;
         }
      }
      
      public function updateMagicweapon(param1:int) : void
      {
         magicweaponVo = ItemVoManager.getIns().getMagicweaponVoById(param1);
      }
      
      private function createMagicweapon(param1:int) : void
      {
         var _loc3_:String = null;
         updateMagicweapon(param1);
         var _loc2_:int = magicweaponVo.resourceId;
         var _loc4_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc2_);
         if(_loc4_.resourceType == 13)
         {
            this._normalUrl2 = _loc4_.getManBattleURL();
            new DragonParamLoader(_normalUrl2,this.onFacComplete,13);
         }
         else
         {
            _loc3_ = _loc4_.getManBattleURL();
            AssetManager.getIns().loadAsset(_loc3_,"swf",onNormalLoadComplete);
         }
      }
      
      protected function onNormalLoadComplete(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:Class = _loc3_.loaderInfo.applicationDomain.getDefinition("idle") as Class;
         removeMagicweapon();
         magicweapon = new _loc2_();
         magicweapon.x = 225;
         magicweapon.y = 300;
         attklContainer.addChild(magicweapon);
      }
      
      private function removeMagicweapon() : void
      {
         if(magicweapon && mainContent.contains(magicweapon))
         {
            attklContainer.removeChild(magicweapon);
            magicweapon = null;
         }
         if(this.magicweaponAr)
         {
            if(mainContent.contains(this.magicweaponAr.display as DisplayObject))
            {
               attklContainer.removeChild(this.magicweaponAr.display as DisplayObject);
            }
            this.magicweaponAr.dispose();
            this.magicweaponAr = null;
         }
      }
      
      private function initSkill() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBodySkill = null;
         var _loc2_:int = 6;
         propSkillMessage = new PropMessage(MaterialManager.getIns().getClass("min_body"),_loc2_);
         attklContainer.addChild(propSkillMessage);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = propSkillMessage.propBodys[_loc3_];
            _loc1_.addEvent();
            _loc1_.newAddEventListener("mouseOver",onMouseHandler);
            if(_loc3_ == 0)
            {
               _loc1_.x = 487;
               _loc1_.y = 180;
            }
            else
            {
               _loc1_.x = 483 + (int(_loc3_ - 1)) * 58;
               _loc1_.y = 285;
            }
            _loc3_++;
         }
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PropBodySkill = param1.currentTarget as PropBodySkill;
         if(_loc2_.prop.data)
         {
            _loc3_ = _loc2_.prop.data.name + ":" + _loc2_.prop.data.num;
         }
         else
         {
            _loc3_ = _loc2_.prop.skillVo.name;
         }
         TipsManager.getIns().showSimple(TipsManager.white(_loc3_),_loc2_);
      }
      
      private function devLocal_createTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "center", param6:int = 14, param7:uint = 16777215, param8:Boolean = true) : TextField
      {
         var _loc9_:TextField = CreateComponent.createTextField(param1,param2,param3,param4,param5,param6,param7,param8);
         attklContainer.addChild(_loc9_);
         return _loc9_;
      }
      
      private function setData() : void
      {
         var _loc2_:MagicweaponLevVo = null;
         var _loc4_:Prop = null;
         var _loc8_:Array = null;
         var _loc1_:PropBodySkill = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:String = null;
         currentUserVo = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
         itemVo = currentUserVo.equipments.amulet;
         nameText.text = "";
         luckyText.text = "";
         removeMagicweapon();
         if(itemVo != null)
         {
            createMagicweapon(itemVo.id);
            _loc2_ = MagicModelManager.getIns().getMagicweaponLevVo(itemVo.id);
            _loc2_.currentLevel = itemVo.level;
            _loc4_ = new Prop(itemVo.id);
            _loc4_.itemVo = itemVo;
            nameText.text = ItemVoManager.getIns().getPropName(itemVo.id);
            mainContent["btn_sj"].visible = true;
            mainContent["btn_sxcz"].visible = true;
            mainContent["txt_dj"].text = "" + itemVo.level;
            mainContent["txt_czl"].text = "" + itemVo.growthRate;
            mainContent["txt_wx"].text = "" + itemVo.fiveElementNames;
            mainContent["txt_wx"].x = 340;
            mainContent["txt_sm"].text = "" + itemVo.hpMax;
            mainContent["txt_mf"].text = "" + itemVo.mpMax;
            mainContent["txt_gj"].text = "" + itemVo.atk;
            mainContent["txt_fy"].text = "" + itemVo.phyDef;
            luckyText.text = "" + Unify.currPlayer.amuletLuckyReset;
            spriteText.text = "" + UserModelManager.getIns().getCurretPlayerInfo().spirit + "/" + _loc2_.getConsumeSprite();
            mcPropgress.value = UserModelManager.getIns().getCurretPlayerInfo().spirit / _loc2_.getConsumeSprite();
            _loc8_ = AttributeValue.getNameValues(_loc4_.magicweaponVo,0,false,itemVo.growthRate);
            _loc1_ = propSkillMessage.propBodys[0];
            _loc1_.visible = true;
            _loc1_.addPropSkill(new PropSkill(magicweaponVo.effect1,null,null,true));
            skillNameText.text = _loc1_.prop.Name;
            skillDescribeText.text = _loc1_.prop.skillVo.description;
            magicDescribeText.text = magicweaponVo.describe;
            _loc7_ = 0;
            while(_loc7_ < _loc8_.length)
            {
               _loc6_ = _loc7_ + 1;
               if(_loc6_ < propSkillMessage.propBodys.length)
               {
                  _loc1_ = propSkillMessage.propBodys[_loc6_];
                  _loc5_ = _loc8_[_loc7_];
                  _loc1_.visible = true;
                  _loc1_.addPropSkill(new PropSkill(0,getSkillUrl(_loc5_.numName),null,true));
                  _loc1_.prop.data = _loc5_;
               }
               _loc7_++;
            }
            tip.removeEvent("txt_czl");
            tip.removeEvent("txt_wx");
            _loc3_ = magicweaponVo.growthRate.replace(";","~");
            _loc3_ = Unify.tip(191,_loc3_);
            tip.addDisplayEvent("txt_czl",0,_loc3_);
            _loc3_ = String(magicweaponVo.fiveElement);
            _loc3_ = Unify.tip(192,_loc3_);
            tip.addDisplayEvent("txt_wx",0,_loc3_);
         }
         checkLevel();
      }
      
      private function checkLevel() : void
      {
         var _loc4_:MagicweaponLevVo = null;
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:ItemVo = null;
         mainContent["btn_sj"].visible = false;
         mainContent["btn_sjTicket"].visible = false;
         mainContent["spiritBg"].visible = false;
         mainContent["mc_exp"].visible = false;
         mainContent["btn_jj"].visible = false;
         mainContent["itemBg"].visible = false;
         mainContent["item_exp"].visible = false;
         propNameText.text = "";
         mainContent["btn_cz_1"].visible = false;
         mainContent["btn_cz_2"].visible = false;
         mainContent["btn_cz_3"].visible = false;
         this.getMc("maxIcon").visible = false;
         if(itemVo == null)
         {
            return;
         }
         mainContent["btn_cz_1"].visible = true;
         mainContent["btn_cz_2"].visible = true;
         mainContent["btn_cz_3"].visible = true;
         if(itemVo.level >= 10)
         {
            mainContent["btn_jj"].visible = true;
            mainContent["itemBg"].visible = true;
            mainContent["item_exp"].visible = true;
            _loc4_ = MagicModelManager.getIns().getMagicweaponLevVo(itemVo.id);
            _loc1_ = _loc4_.evolvePropNum;
            if(_loc1_ == -1)
            {
               this.getMc("maxIcon").visible = true;
               mainContent["btn_jj"].visible = false;
               mainContent["itemBg"].visible = false;
               mainContent["item_exp"].visible = false;
               spriteText.text = "";
               return;
            }
            propNameText.text = ItemVoManager.getIns().getPropName(_loc4_.evolvePropId);
            _loc2_ = 0;
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc4_.evolvePropId);
            if(_loc3_)
            {
               _loc2_ = _loc3_.count;
            }
            itemPropgress.value = _loc2_ / _loc1_;
            spriteText.text = _loc2_ + "/" + _loc1_;
            spriteText.x = 300;
         }
         else
         {
            mainContent["btn_sj"].visible = true;
            mainContent["btn_sjTicket"].visible = true;
            mainContent["spiritBg"].visible = true;
            mainContent["mc_exp"].visible = true;
            spriteText.x = 250;
         }
      }
      
      private function getSkillUrl(param1:String) : String
      {
         var _loc3_:ResourceVO = null;
         var _loc2_:String = "";
         if(param1 == "reHP")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(267);
         }
         else if(param1 == "reMP")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(268);
         }
         else if(param1 == "critical")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(269);
         }
         else if(param1 == "dodge")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(270);
         }
         else if(param1 == "guardian")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(271);
         }
         else if(param1 == "hit")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(272);
         }
         else if(param1 == "lucky")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(273);
         }
         else if(param1 == "magDef")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(274);
         }
         else if(param1 == "reduceMagDef")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(275);
         }
         else if(param1 == "toughness")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(276);
         }
         else if(param1 == "suckBlood")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(4696);
         }
         else if(param1 == "backLash")
         {
            _loc3_ = ResourceManager.getIns().getResourcesByID(4697);
         }
         if(_loc3_)
         {
            _loc2_ = _loc3_.normal;
         }
         return _loc2_;
      }
      
      override protected function updateData() : void
      {
         var _loc4_:int = 0;
         var _loc1_:PropBodySkill = null;
         var _loc2_:int = 0;
         mainContent["keyMc"].gotoAndStop(UserModelManager.getIns().getCurretPlayerInfo().pNum);
         mainContent["txt_dj"].text = "";
         mainContent["txt_czl"].text = "";
         mainContent["txt_wx"].text = "";
         mainContent["txt_sm"].text = "";
         mainContent["txt_mf"].text = "";
         mainContent["txt_gj"].text = "";
         mainContent["txt_fy"].text = "";
         mainContent["txt_lh"].text = "";
         mainContent["btn_sj"].visible = false;
         mainContent["btn_sxcz"].visible = false;
         mcPropgress.value = 0;
         _loc4_ = 0;
         while(_loc4_ < propSkillMessage.propBodys.length)
         {
            _loc1_ = propSkillMessage.propBodys[_loc4_];
            _loc1_.removeProp();
            _loc1_.visible = false;
            _loc4_++;
         }
         setData();
         isShowFreeBtn();
         var _loc3_:Array = [150100001,150200002,150200001];
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            _loc2_ = Unify.getItemNumById(_loc3_[_loc4_]);
            this.txts[_loc4_].text = _loc2_;
            _loc4_++;
         }
      }
      
      public function update() : void
      {
         magicweaponVo = ItemVoManager.getIns().getMagicweaponVoById(itemVo.id);
         updateData();
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function get data() : Object
      {
         if(itemVo)
         {
            return {
               "pNum":UserModelManager.getIns().getCurretPlayerInfo().pNum,
               "entityId":itemVo.entityId
            };
         }
         return null;
      }
      
      public function get itemId() : int
      {
         return itemVo.id;
      }
      
      public function get ticket() : int
      {
         var _loc1_:MagicweaponLevVo = MagicModelManager.getIns().getMagicweaponLevVo(itemVo.id);
         return _loc1_.getTikcet(itemVo.level);
      }
      
      private function removePropAll() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < propSkillMessage.propBodys.length)
         {
            propSkillMessage.propBodys[_loc1_].removeEvent();
            propSkillMessage.propBodys[_loc1_].newRemoveEventListener("mouseOver",onMouseHandler);
            _loc1_++;
         }
         propSkillMessage.removePropAll();
      }
      
      override public function destroy() : void
      {
         this.deleted = true;
         if(propSkillMessage)
         {
            removePropAll();
            propSkillMessage.dispose();
            propSkillMessage = null;
         }
         if(mcTabbar)
         {
            mcTabbar.removeFromParent(true);
            mcTabbar = null;
         }
         if(mcPropgress)
         {
            mcPropgress.removeFromParent(true);
            mcPropgress = null;
         }
         if(itemPropgress)
         {
            itemPropgress.removeFromParent(true);
            itemPropgress = null;
         }
         if(tip)
         {
            tip.dispose();
            tip = null;
         }
         removeMagicweapon();
         super.destroy();
         currentUserVo = null;
         nameText = null;
         skillNameText = null;
         skillDescribeText = null;
         magicDescribeText = null;
         clearInterval(this._dragonInter);
      }
      
      private function updateArmature() : void
      {
         if(this.deleted)
         {
            clearInterval(this._dragonInter);
            return;
         }
         try
         {
            if(this.magicweaponAr)
            {
               this.magicweaponAr.advanceTime(0.033);
            }
         }
         catch(error:Error)
         {
            clearInterval(this._dragonInter);
         }
      }
      
      public function get skillContainer() : MovieClip
      {
         return mainContent["skillContainer"];
      }
      
      protected function onFacComplete(param1:Array) : void
      {
         if(this.deleted)
         {
            return;
         }
         removeMagicweapon();
         var _loc2_:Armature = DragonResourceManager.getIns().getArmature(_normalUrl2);
         if(_loc2_)
         {
            magicweaponAr = _loc2_;
            _loc2_.animation.gotoAndPlay("idle");
            _loc2_.display.x = 225;
            _loc2_.display.y = 300;
            attklContainer.addChild(_loc2_.display as DisplayObject);
         }
      }
   }
}

