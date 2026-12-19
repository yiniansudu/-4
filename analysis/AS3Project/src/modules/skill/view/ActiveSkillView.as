package modules.skill.view
{
   import com.ywxgame.models.manager.EventManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import models.vo.players.FightSkillVo;
   import modules.basic.BasicView;
   import modules.skill.model.SkillUpgradeModel;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   
   public class ActiveSkillView extends BasicView
   {
      
      private var heartSkillItem1:HeartSkillItem;
      
      private var heartSkillItem2:HeartSkillItem;
      
      private var items:Vector.<SkillItem> = new Vector.<SkillItem>();
      
      private var playerVo:PlayerInfoVO;
      
      private var currentUserVo:UserVO;
      
      private var btnLight:MovieClip;
      
      public var professionType:int = 1;
      
      public function ActiveSkillView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         playerVo = UserModelManager.getIns().getCurretPlayerInfo();
         this.moduleName = "skill";
         mainPanel = getMovieClip("active_skill");
         heartSkillItem1 = new HeartSkillItem(getMc1("skill_xinfa_1"));
         heartSkillItem2 = new HeartSkillItem(getMc1("skill_xinfa_2"));
         setSkill();
         this.addChild(mainPanel);
         initHeartSkillItem();
      }
      
      protected function initHeartSkillItem() : void
      {
         professionType = 1;
         heartSkillItem1.isOpenEvent(false);
         heartSkillItem2.isOpenEvent(false);
         heartSkillItem2.getcontainer().btn_cz.visible = false;
         heartSkillItem2.getcontainer().btn_ajsz.visible = false;
         if(UserModelManager.hasOpenProfession(playerVo.currentUserVo.charID))
         {
            heartSkillItem1.isOpenEvent(true);
            heartSkillItem2.isOpenEvent(true);
            heartSkillItem2.getcontainer().btn_cz.visible = true;
            heartSkillItem2.getcontainer().btn_ajsz.visible = true;
            heartSkillItem1.newAddEventListener("change",onChangeSkill);
            heartSkillItem2.newAddEventListener("change",onChangeSkill);
            btnLight = getMovieClip("btnLight");
            btnLight.name = "light";
            showBtnLight(heartSkillItem1);
            removeBtnLight(heartSkillItem2);
            SkillUpgradeModel.getIns().skillPoint = 1;
            if(playerVo.currentUserVo.currentChildern)
            {
               heartSkillItem2.newDispatchEvent("change");
               showBtnLight(heartSkillItem2);
               SkillUpgradeModel.getIns().skillPoint = 2;
            }
         }
      }
      
      private function removeBtnLight(param1:HeartSkillItem) : void
      {
         var _loc2_:MovieClip = param1.container.getChildByName("light") as MovieClip;
         if(_loc2_ != null)
         {
            param1.container.removeChild(_loc2_);
            _loc2_ = null;
         }
      }
      
      private function showBtnLight(param1:HeartSkillItem) : void
      {
         removeBtnLight(param1);
         param1.container.addChild(btnLight);
         btnLight.x = param1.x + 44;
         btnLight.y = param1.y + 36;
      }
      
      private function onChangeSkill(param1:MoonEvent) : void
      {
         if(UserModelManager.canUseProfession(playerVo.currentUserVo.charID) == false)
         {
            if(param1.currentTarget == heartSkillItem2)
            {
               CreateComponent.createAutoWarnBar("通关万妖穴后开启",3,101);
            }
            return;
         }
         if(param1.currentTarget == heartSkillItem1)
         {
            professionType = 1;
            showBtnLight(heartSkillItem1);
         }
         else
         {
            professionType = 2;
            showBtnLight(heartSkillItem2);
         }
         SkillUpgradeModel.getIns().skillPoint = professionType;
         updateSkill();
         this.newDispatchEvent("change");
      }
      
      public function getXiaFaBtn(param1:String, param2:int = 1) : SimpleButton
      {
         if(param2 == 1)
         {
            return heartSkillItem1.getcontainer()[param1] as SimpleButton;
         }
         return heartSkillItem2.getcontainer()[param1] as SimpleButton;
      }
      
      private function setSkill() : void
      {
         var _loc6_:int = 0;
         var _loc1_:String = null;
         var _loc4_:SkillItem = null;
         var _loc5_:int = 0;
         var _loc2_:FightSkillVo = null;
         var _loc7_:Array = [];
         if(professionType == 1)
         {
            currentUserVo = playerVo.currentUserVo;
         }
         else
         {
            currentUserVo = playerVo.currentUserVo.children;
         }
         _loc7_.push(currentUserVo.configVo.effect1);
         _loc7_.push(currentUserVo.configVo.effect2);
         _loc7_.push(currentUserVo.configVo.effect3);
         _loc7_.push(currentUserVo.configVo.effect4);
         _loc7_.push(currentUserVo.configVo.effect5);
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc1_ = "skill" + (int(_loc6_ + 1));
            _loc4_ = new SkillItem(getMc1(_loc1_));
            _loc4_.name = _loc1_;
            _loc4_.setData(_loc7_[_loc6_],0,_loc6_);
            items.push(_loc4_);
            _loc6_++;
         }
         var _loc3_:Vector.<FightSkillVo> = currentUserVo.fightSkills;
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc5_];
               if(_loc2_.skillId == _loc7_[_loc6_])
               {
                  items[_loc6_].setSkillLevel(_loc2_.level,_loc6_);
                  if(_loc2_.awakeSkId)
                  {
                     items[_loc6_].setAwakenDescribe(_loc2_.awakeSkId);
                  }
                  break;
               }
               _loc5_++;
            }
            _loc6_++;
         }
         updateJXDS();
         heartSkillItem1.updateSkillById(currentUserVo.charID,1);
         heartSkillItem2.updateSkillById(currentUserVo.charID,2);
      }
      
      public function updateJXDS() : void
      {
         heartSkillItem1.setJXDS(playerVo.currentUserVo.awakenPoint1);
         heartSkillItem2.setJXDS(playerVo.currentUserVo.children.awakenPoint2);
      }
      
      private function updateSkill() : void
      {
         for each(var _loc1_:SkillItem in items)
         {
            _loc1_.dispose();
         }
         items.length = 0;
         setSkill();
      }
      
      public function updateRoleSkill() : void
      {
         updateSkill();
         initHeartSkillItem();
      }
      
      public function get skillItems() : Vector.<SkillItem>
      {
         return items;
      }
      
      public function upgradeSkillById(param1:int) : void
      {
         updateJXDS();
         for each(var _loc2_:SkillItem in items)
         {
            if(param1 == _loc2_.skillId)
            {
               _loc2_.upgrade();
            }
         }
         update();
      }
      
      public function LearnSkillById(param1:int, param2:int) : void
      {
         updateJXDS();
         for each(var _loc4_:SkillItem in items)
         {
            if(param1 == _loc4_.skillId)
            {
               _loc4_.learn(param2);
            }
         }
         update();
         var _loc3_:int = 0;
         for each(_loc4_ in items)
         {
            if(_loc4_.getCanLearn())
            {
               _loc3_++;
            }
         }
         EventManager.emit("evt_learn_skill",{"learnNum":_loc3_});
      }
      
      public function updateAwakenSkill(param1:Object) : void
      {
         for each(var _loc2_:SkillItem in items)
         {
            if(param1.skillId == _loc2_.skillId)
            {
               _loc2_.setAwakenDescribe(param1.awakeSkId);
            }
         }
         updateJXDS();
      }
      
      public function resetSkill() : void
      {
         for each(var _loc1_:SkillItem in items)
         {
            _loc1_.learn(0);
         }
         updateJXDS();
      }
      
      public function update() : void
      {
         for each(var _loc1_:SkillItem in items)
         {
            _loc1_.update();
         }
      }
      
      public function get canReset() : Boolean
      {
         for each(var _loc1_:SkillItem in items)
         {
            if(_loc1_.skillLev > 0)
            {
               return true;
            }
         }
         this.alert(0,"当前心法未学习技能");
         return false;
      }
      
      private function getMc1(param1:String) : MovieClip
      {
         var _loc2_:MovieClip = mainPanel[param1];
         _loc2_.gotoAndStop(1);
         return _loc2_;
      }
      
      private function removeHeartSkill() : void
      {
         heartSkillItem1.newRemoveEventListener("change",onChangeSkill);
         heartSkillItem2.newRemoveEventListener("change",onChangeSkill);
         heartSkillItem1.dispose();
         heartSkillItem2.dispose();
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SkillItem = null;
         removeHeartSkill();
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.dispose();
            _loc2_++;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.ResourceManager;
import models.managers.UserModelManager;
import models.vo.SkillConfigVO;
import models.vo.module.SkillAwakeningVo;
import models.vo.module.SkillLevVo;
import modules.basic.BasicSprite;
import modules.skill.model.SkillUpgradeModel;
import modules.skill.utils.SkillConst;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.propskill.PropBodySkill;
import modules.utils.propskill.PropSkill;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class HeartSkillItem extends BasicSprite
{
   
   public var container:MovieClip;
   
   private var propBodySkill:PropBodySkill;
   
   private var nameTxt:TextField;
   
   private var jxdsTxt:TextField;
   
   public function HeartSkillItem(param1:MovieClip)
   {
      super();
      this.container = param1;
      propBodySkill = new PropBodySkill(MaterialManager.getIns().getMovieClip("max_body"));
      this.container.addChild(propBodySkill);
      propBodySkill.x = 9;
      nameTxt = CreateComponent.createTextField(92,3,93,25,"center",18,0,false);
      jxdsTxt = CreateComponent.createTextField(70,100,50,25,"left",18,16777215,true);
   }
   
   public function isOpenEvent(param1:Boolean) : void
   {
      if(param1)
      {
         propBodySkill.addEvent();
         propBodySkill.newAddEventListener("click",onClick);
      }
      else
      {
         propBodySkill.removeEvent();
         propBodySkill.newRemoveEventListener("click",onClick);
      }
   }
   
   private function onClick(param1:MoonEvent) : void
   {
      this.newDispatchEvent("change");
   }
   
   public function addIcon(param1:int) : void
   {
   }
   
   public function updateSkillById(param1:int, param2:int) : void
   {
      param1 = int(Unify.vo(param1,"RoleChangeId.xml").initRoleId);
      var _loc3_:int = int(param1 + "0" + param2);
      var _loc6_:String = ResourceManager.getIns().getResourcesByID(_loc3_).normal;
      propBodySkill.addPropSkill(new PropSkill(0,_loc6_));
      var _loc4_:int = Unify.getRoleIndex(param1);
      var _loc5_:Array = SkillUpgradeModel.getIns().skillBigNames[_loc4_];
      nameTxt.text = _loc5_[param2 - 1] + "心法";
      container.addChild(nameTxt);
      container.addChild(jxdsTxt);
   }
   
   public function getcontainer() : MovieClip
   {
      return container;
   }
   
   public function setJXDS(param1:int) : void
   {
      jxdsTxt.text = "" + param1;
   }
   
   override public function dispose() : void
   {
      container.removeChild(nameTxt);
      container.removeChild(jxdsTxt);
      nameTxt = null;
      jxdsTxt = null;
      propBodySkill.removeEvent();
      propBodySkill.newRemoveEventListener("click",onClick);
      propBodySkill.removeFromParent(true);
      propBodySkill = null;
      container = null;
   }
}

class SkillItem extends BasicSprite
{
   
   private var mc:MovieClip;
   
   public var jxbtn:McButton;
   
   public var sjbtn:McButton;
   
   public var xxbtn:McButton;
   
   private var nameTxt:TextField;
   
   private var describeTxt:TextField;
   
   private var spiritTxt:TextField;
   
   private var roleLevTxt:TextField;
   
   private var levelTxt:TextField;
   
   private var awakenNameTxt:TextField;
   
   private var icon:PropSkill;
   
   private var _skillId:int;
   
   public var skillLev:int;
   
   private var skillVo:SkillConfigVO;
   
   private var skillLevVo:SkillLevVo;
   
   private var skillLevNextVo:SkillLevVo;
   
   private var curHeartType:int = 1;
   
   private var index:int;
   
   private var isSpirit:Boolean;
   
   private var _canLearn:Boolean;
   
   public function SkillItem(param1:MovieClip)
   {
      super();
      this.mc = param1;
      jxbtn = createMcButton(param1.btn_jx);
      sjbtn = createMcButton(param1.btn_sj);
      xxbtn = createMcButton(param1.btn_xx);
      buttonIsEnabled(jxbtn);
      buttonIsEnabled(sjbtn);
      buttonIsEnabled(xxbtn);
      describeTxt = CreateComponent.createTextMultiline(194,0,243,80,"none",14,0,false);
      this.mc.addChild(describeTxt);
      nameTxt = CreateComponent.createTextField(-10,24,110,22,"center",16,0,false);
      this.mc.addChild(nameTxt);
      spiritTxt = CreateComponent.createTextField(454,41,118,22,"center",16,0,false);
      this.mc.addChild(spiritTxt);
      roleLevTxt = CreateComponent.createTextField(454,14,118,22,"center",16,0,false);
      this.mc.addChild(roleLevTxt);
      levelTxt = CreateComponent.createTextField(107,50,26,23,"center",16,16777215);
      this.mc.addChild(levelTxt);
   }
   
   private function createMcButton(param1:MovieClip) : McButton
   {
      var _loc2_:McButton = new McButton();
      _loc2_.buttonmc = param1;
      _loc2_.isButtonModel = true;
      return _loc2_;
   }
   
   private function buttonIsEnabled(param1:McButton, param2:Boolean = false) : void
   {
      removeBtnEvent(param1);
      if(param2 == false)
      {
         param1.buttonIsEnabled(param2);
         param1.isButtonModel = true;
         param1.addEvent();
         param1.newAddEventListener("event-over",onMouseHandler);
         param1.newRemoveEventListener("event-up",onMouseHandler);
      }
      else
      {
         param1.buttonIsEnabled(param2);
         param1.isButtonModel = true;
         param1.addEvent();
         param1.newRemoveEventListener("event-over",onMouseHandler);
         param1.newAddEventListener("event-up",onMouseHandler);
      }
   }
   
   private function removeBtnEvent(param1:McButton) : void
   {
      param1.isButtonModel = false;
      param1.removeEvent();
      param1.newRemoveEventListener("event-over",onMouseHandler);
      param1.newRemoveEventListener("event-up",onMouseHandler);
   }
   
   private function onMouseHandler(param1:MoonEvent) : void
   {
      var _loc3_:String = null;
      var _loc2_:McButton = param1.currentTarget as McButton;
      var _loc4_:Object = {
         "index":int(index + 1),
         "skillId":_skillId
      };
      if(isSpirit == true)
      {
         _loc3_ = "灵魂不足";
      }
      else
      {
         _loc3_ = "角色等级不足";
      }
      if(_loc2_ == jxbtn)
      {
         if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.white("角色等级不足"),_loc2_.buttonmc);
         }
         else if(param1.type == "event-up")
         {
            _loc4_.awakeningId = skillVo.awakeningId;
            this.newDispatchEvent(SkillConst.SKILL_AWAKEN,_loc4_);
         }
      }
      else if(_loc2_ == xxbtn)
      {
         if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.white(_loc3_),_loc2_.buttonmc);
         }
         else if(param1.type == "event-up")
         {
            this.newDispatchEvent(SkillConst.SKILL_LEARN,_loc4_);
         }
      }
      else if(_loc2_ == sjbtn)
      {
         if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.white(_loc3_),_loc2_.buttonmc);
         }
         else if(param1.type == "event-up")
         {
            _loc4_.curlevel = skillLev;
            this.newDispatchEvent(SkillConst.SKILL_UPGRADE,_loc4_);
         }
      }
   }
   
   public function setData(param1:int, param2:int, param3:int = 0) : void
   {
      this._skillId = param1;
      this.skillLev = param2;
      this.index = param3;
      icon = new PropSkill(param1);
      mc.skillBody.addChild(icon);
      icon.addEventListener("mouseOver",onSkillTip);
      icon.x = 3;
      icon.y = 3;
      skillVo = SkillUpgradeModel.getIns().getSkillConfigVOByID(param1);
      nameTxt.text = skillVo.name;
      describeTxt.text = skillVo.description;
      skillLevVo = SkillUpgradeModel.getIns().getSkillLev(param1);
      skillLevNextVo = SkillUpgradeModel.getIns().getSkillLev(param1);
      skillLevVo.currentLevel = param2;
      skillLevNextVo.currentLevel = param2 + 1;
      setSkillLevel(param2,param3);
   }
   
   private function onSkillTip(param1:MouseEvent) : void
   {
      TipsManager.getIns().showSimple(TipsManager.white(skillVo.description1),icon);
   }
   
   public function setAwakenDescribe(param1:int) : void
   {
      var _loc2_:SkillAwakeningVo = SkillUpgradeModel.getIns().getSkillAwakening(param1);
      if(_loc2_)
      {
         nameTxt.text += "·" + _loc2_.name;
      }
      else
      {
         nameTxt.text = nameTxt.text.split("·")[0];
      }
   }
   
   public function setSkillLevel(param1:int, param2:int) : void
   {
      this.skillLev = param1;
      skillLevVo.currentLevel = param1;
      skillLevNextVo.currentLevel = param1 + 1;
      var _loc3_:int = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.level;
      var _loc4_:Number = UserModelManager.getIns().getCurretPlayerInfo().spirit;
      _canLearn = false;
      if(param1 == 0)
      {
         levelTxt.text = "";
         spiritTxt.text = "";
         roleLevTxt.text = "";
         imageIsGray(icon,true);
         xxbtn.buttonmc.visible = true;
         jxbtn.buttonmc.visible = true;
         sjbtn.buttonmc.visible = false;
         buttonIsEnabled(jxbtn,false);
         spiritTxt.text = "灵魂:" + skillLevNextVo.getConsumeSpirit();
         roleLevTxt.text = "等级达到:" + skillLevNextVo.getRoleLev() + "级";
         nameTxt.text = skillVo.name;
         describeTxt.text = skillVo.description;
      }
      else
      {
         spiritTxt.text = "灵魂:" + skillLevNextVo.getConsumeSpirit();
         roleLevTxt.text = "等级达到:" + skillLevNextVo.getRoleLev() + "级";
         levelTxt.text = param1 + "";
         xxbtn.buttonmc.visible = false;
         jxbtn.buttonmc.visible = true;
         sjbtn.buttonmc.visible = true;
         buttonIsEnabled(sjbtn,true);
         imageIsGray(icon,false);
         if(skillLevNextVo.getRoleLev() > _loc3_ || skillLevNextVo.getConsumeSpirit() > _loc4_)
         {
            buttonIsEnabled(sjbtn,false);
         }
         if(_loc3_ >= 20)
         {
            buttonIsEnabled(jxbtn,true);
         }
         else
         {
            buttonIsEnabled(jxbtn,false);
         }
      }
      if(param2 < _loc3_ && param1 == 0)
      {
         spiritTxt.text = "灵魂:" + skillLevNextVo.getConsumeSpirit();
         roleLevTxt.text = "等级达到:" + skillLevNextVo.getRoleLev() + "级";
         xxbtn.buttonmc.visible = true;
         this._canLearn = true;
         if(skillLevNextVo.getConsumeSpirit() > _loc4_)
         {
            _canLearn = false;
            buttonIsEnabled(xxbtn,false);
         }
         else
         {
            buttonIsEnabled(xxbtn,true);
         }
      }
      jxbtn.buttonmc.visible = false;
      var _loc5_:Array = skillVo.awakeningId.split(";");
      if(_loc5_.length > 1)
      {
         jxbtn.buttonmc.visible = true;
      }
      if(skillLevNextVo.currentLevel > skillLevVo.maxLevel)
      {
         buttonIsEnabled(sjbtn,false);
         roleLevTxt.text = "已升至";
         spiritTxt.text = "最高级";
      }
   }
   
   public function learn(param1:int) : void
   {
      this.skillLev = param1;
      setSkillLevel(skillLev,0);
   }
   
   public function upgrade() : void
   {
      this.skillLev++;
      setSkillLevel(skillLev,0);
   }
   
   public function update() : void
   {
      var _loc1_:Number = UserModelManager.getIns().getCurretPlayerInfo().spirit;
      isSpirit = false;
      if(skillLevNextVo.getConsumeSpirit() > _loc1_)
      {
         buttonIsEnabled(sjbtn,false);
         buttonIsEnabled(xxbtn,false);
         isSpirit = true;
      }
   }
   
   public function get skillId() : int
   {
      return _skillId;
   }
   
   public function getCanLearn() : Boolean
   {
      return this._canLearn;
   }
   
   public function resetData() : void
   {
      removeIcon();
      removeBtnEvent(jxbtn);
      removeBtnEvent(sjbtn);
      removeBtnEvent(xxbtn);
   }
   
   private function removeIcon() : void
   {
      if(icon)
      {
         icon.removeFromParent(true);
         icon = null;
      }
   }
   
   override public function dispose() : void
   {
      resetData();
      this.mc.removeChild(describeTxt);
      this.mc.removeChild(nameTxt);
      this.mc.removeChild(spiritTxt);
      this.mc.removeChild(roleLevTxt);
      this.mc.removeChild(levelTxt);
      if(icon)
      {
         icon.removeEventListener("mouseOver",onSkillTip);
      }
      mc = null;
      jxbtn = null;
      sjbtn = null;
      xxbtn = null;
      nameTxt = null;
      describeTxt = null;
      spiritTxt = null;
      roleLevTxt = null;
      icon = null;
      skillVo = null;
      super.dispose();
   }
}
