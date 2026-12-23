package modules.skill.view
{
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import models.vo.players.FightSkillVo;
   import modules.basic.BasicView;
   
   public class FlySkillView extends BasicView
   {
      
      private var items:Vector.<SkillItem> = new Vector.<SkillItem>();
      
      public var updateStr:String;
      
      public function FlySkillView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "skill";
         mainPanel = getMovieClip("fly_skill");
         setSkill();
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
      }
      
      private function setSkill() : void
      {
         var _loc4_:PlayerInfoVO = null;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:String = null;
         var _loc5_:SkillItem = null;
         var _loc8_:int = 0;
         var _loc2_:FightSkillVo = null;
         _loc4_ = _loc4_ = UserModelManager.getIns().getCurretPlayerInfo();
         var _loc6_:UserVO = _loc4_.currentUserVo.children2;
         var _loc1_:Array = [];
         _loc1_.push(_loc6_.configVo.effect1);
         _loc1_.push(_loc6_.configVo.effect2);
         _loc1_.push(_loc6_.configVo.effect3);
         _loc1_.push(_loc6_.configVo.effect4);
         _loc1_.push(_loc6_.configVo.effect5);
         _loc10_ = 1;
         while(_loc10_ <= _loc1_.length)
         {
            _loc7_ = int(_loc1_[_loc10_ - 1]);
            _loc9_ = "skill" + _loc10_;
            if(_loc7_ > 0)
            {
               mainPanel[_loc9_].visible = true;
               _loc5_ = new SkillItem(mainPanel[_loc9_]);
               _loc5_.name = _loc9_;
               _loc5_.setData(_loc7_,0);
               items.push(_loc5_);
            }
            else
            {
               mainPanel[_loc9_].visible = false;
            }
            _loc10_++;
         }
         var _loc3_:Vector.<FightSkillVo> = _loc6_.fightSkills;
         _loc10_ = 0;
         while(_loc10_ < items.length)
         {
            _loc5_ = items[_loc10_];
            _loc8_ = 0;
            while(_loc8_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc8_];
               if(_loc5_ && _loc2_.skillId == _loc5_.skillId)
               {
                  _loc5_.setData(_loc2_.skillId,_loc2_.level);
                  break;
               }
               _loc8_++;
            }
            _loc10_++;
         }
      }
      
      public function LearnSkillById(param1:int, param2:int) : void
      {
         for each(var _loc3_:SkillItem in items)
         {
            if(param1 == _loc3_.skillId)
            {
               _loc3_.learn(param2);
            }
         }
         update();
      }
      
      public function upgradeSkillById(param1:int) : void
      {
         for each(var _loc2_:SkillItem in items)
         {
            if(param1 == _loc2_.skillId)
            {
               _loc2_.upgrade();
            }
         }
         update();
      }
      
      public function updateRoleSkill() : void
      {
         for each(var _loc1_:SkillItem in items)
         {
            _loc1_.dispose();
         }
         items.length = 0;
         setSkill();
      }
      
      public function update() : void
      {
         for each(var _loc1_:SkillItem in items)
         {
            _loc1_.update();
         }
      }
      
      public function get skillItems() : Vector.<SkillItem>
      {
         return items;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SkillItem = null;
         super.dispose();
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.dispose();
            _loc2_++;
         }
         items.length = 0;
         items = null;
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.SkillConfigVO;
import models.vo.module.SkillAwakeningVo;
import models.vo.module.SkillLevVo;
import modules.basic.BasicSprite;
import modules.skill.model.SkillUpgradeModel;
import modules.skill.utils.SkillConst;
import modules.utils.CreateComponent;
import modules.utils.propskill.PropSkill;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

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
   
   private var skillLev:int;
   
   private var skillVo:SkillConfigVO;
   
   private var skillLevVo:SkillLevVo;
   
   private var skillLevNextVo:SkillLevVo;
   
   private var curHeartType:int = 1;
   
   private var index:int;
   
   private var isSpirit:Boolean;
   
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
      describeTxt = CreateComponent.createTextMultiline(244,4,350,80,"none",16,0,false);
      this.mc.addChild(describeTxt);
      nameTxt = CreateComponent.createTextField(0,24,142,24,"center",16,0,false);
      this.mc.addChild(nameTxt);
      spiritTxt = CreateComponent.createTextField(606,41,118,22,"center",16,0,false);
      this.mc.addChild(spiritTxt);
      roleLevTxt = CreateComponent.createTextField(606,14,118,22,"center",16,0,false);
      this.mc.addChild(roleLevTxt);
      levelTxt = CreateComponent.createTextField(156,50,26,23,"center",16,16777215);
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
         if(skillLevNextVo.getConsumeSpirit() > _loc4_)
         {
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
         spiritTxt.text = "----";
         roleLevTxt.text = "----";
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
