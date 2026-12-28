package modules.skill.view
{
   import models.managers.UserModelManager;
   import models.vo.players.FightSkillVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.sun.McButton;
   
   public class PassiveSkillView extends BasicView
   {
      
      private var items:Vector.<SkillItem> = new Vector.<SkillItem>();
      
      private var skillIds:Array = new Array(10001,10002,10003,10004,10005);
      
      private var btnMc:McButton;
      
      public var updateStr:String;
      
      public function PassiveSkillView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "skill";
         mainPanel = getMovieClip("passive_skill");
         setSkill();
         addMcButton();
      }
      
      public function addMcButton() : void
      {
         var item:SkillItem;
         if(btnMc)
         {
            return;
         }
         for each(item in items)
         {
            if(item.hasProp)
            {
               btnMc = CreateComponent.createMcButton("丹药获取",780,60,this,function(param1:*):void
               {
                  Unify.openModule("propExchange","skill");
               });
               break;
            }
         }
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
      }
      
      private function setSkill() : void
      {
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc3_:SkillItem = null;
         var _loc4_:int = 0;
         var _loc1_:FightSkillVo = null;
         _loc6_ = 1;
         while(_loc6_ <= skillIds.length)
         {
            _loc5_ = "pskill" + _loc6_;
            _loc3_ = new SkillItem(mainPanel[_loc5_],_loc6_);
            _loc3_.name = _loc5_;
            _loc3_.setData(skillIds[_loc6_ - 1],0);
            items.push(_loc3_);
            _loc6_++;
         }
         var _loc2_:Vector.<FightSkillVo> = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.fightSkills;
         _loc6_ = 0;
         while(_loc6_ < skillIds.length)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               _loc1_ = _loc2_[_loc4_];
               if(_loc1_.skillId == skillIds[_loc6_])
               {
                  items[_loc6_].setData(_loc1_.skillId,_loc1_.level);
                  break;
               }
               _loc4_++;
            }
            _loc6_++;
         }
      }
      
      public function upgradeSkillById(param1:int) : void
      {
         for each(var _loc2_:SkillItem in items)
         {
            if(param1 == _loc2_.skillId)
            {
               _loc2_.upgrade();
               updateStr = _loc2_.skillName.text + "达到" + _loc2_.curslevel.text + "级";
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
         addMcButton();
      }
      
      public function updateData() : void
      {
         for each(var _loc1_:SkillItem in items)
         {
            _loc1_.updateData();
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
         if(btnMc)
         {
            btnMc.dispose();
            btnMc = null;
         }
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.dispose();
            _loc2_++;
         }
         items.length = 0;
         items = null;
         skillIds.length = 0;
         skillIds = null;
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.SkillLevVo;
import models.vo.module.SkillPassiveVo;
import modules.basic.BasicSprite;
import modules.skill.model.SkillUpgradeModel;
import modules.skill.utils.SkillConst;
import modules.utils.CreateComponent;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class SkillItem extends BasicSprite
{
   
   private var pmc:MovieClip;
   
   private var sjbtn:McButton;
   
   private var xxbtn:McButton;
   
   public var skillName:TextField;
   
   public var curslevel:TextField;
   
   private var lastvalue:TextField;
   
   private var attvalue:TextField;
   
   private var wantlh:TextField;
   
   private var propTxt:TextField;
   
   private var _index:int;
   
   private var _skillId:int;
   
   public var skillLev:int = 0;
   
   private var skillPassiveVo:SkillPassiveVo;
   
   private var skillLevVo:SkillLevVo;
   
   private var skillLevNextVo:SkillLevVo;
   
   private var isSpirit:Boolean;
   
   private var isProp:Boolean;
   
   private const SKILL_LINE:String = "----";
   
   public function SkillItem(param1:MovieClip, param2:int)
   {
      super();
      this.pmc = param1;
      this._index = param2;
      sjbtn = new McButton();
      xxbtn = new McButton();
      sjbtn.buttonmc = param1.btn_sj;
      xxbtn.buttonmc = param1.btn_xx;
      skillName = CreateComponent.createTextField(0,4,105,25,"center",18,0,false);
      this.pmc.addChild(skillName);
      curslevel = CreateComponent.createTextField(124,4,58,22,"center",16,0,false);
      this.pmc.addChild(curslevel);
      lastvalue = CreateComponent.createTextField(207,4,188,22,"center",16,0,false);
      this.pmc.addChild(lastvalue);
      attvalue = CreateComponent.createTextField(407,4,188,22,"center",16,0,false);
      this.pmc.addChild(attvalue);
      wantlh = CreateComponent.createTextField(600,4,132,22,"center",16,0,false);
      this.pmc.addChild(wantlh);
      propTxt = CreateComponent.createTextField(600,4,132,22,"center",16,0,false);
      this.pmc.addChild(propTxt);
      sjbtn.buttonmc.visible = false;
      buttonIsEnabled(sjbtn,true);
      buttonIsEnabled(xxbtn,true);
   }
   
   private function onMouseHandler(param1:MoonEvent) : void
   {
      var _loc3_:String = null;
      var _loc2_:McButton = param1.currentTarget as McButton;
      if(isSpirit == true)
      {
         _loc3_ = "灵魂不足";
      }
      if(isProp == true)
      {
         _loc3_ = "道具不足";
      }
      if(_loc2_ == sjbtn)
      {
         if(param1.type == "event-up")
         {
            this.newDispatchEvent(SkillConst.SKILL_UPGRADE,{
               "skillId":skillId,
               "curlevel":skillLev,
               "passive":1
            });
         }
         else if(param1.type == "event-over")
         {
            if(attvalue.text == "----")
            {
               TipsManager.getIns().showSimple(TipsManager.white("已经达到满级"),_loc2_.buttonmc);
            }
            else
            {
               TipsManager.getIns().showSimple(TipsManager.white(_loc3_),_loc2_.buttonmc);
            }
         }
      }
      else if(_loc2_ == xxbtn)
      {
         if(param1.type == "event-up")
         {
            this.newDispatchEvent(SkillConst.SKILL_LEARN,{
               "skillId":skillId,
               "curlevel":skillLev,
               "passive":1
            });
         }
         else if(param1.type == "event-over")
         {
            TipsManager.getIns().showSimple(TipsManager.white(_loc3_),_loc2_.buttonmc);
         }
      }
   }
   
   public function setData(param1:int, param2:int) : void
   {
      var _loc4_:Array = null;
      var _loc3_:* = undefined;
      this._skillId = param1;
      this.skillLev = param2;
      skillPassiveVo = SkillUpgradeModel.getIns().getSkillPassive(param1);
      skillLevVo = SkillUpgradeModel.getIns().getSkillLev(param1);
      skillLevNextVo = SkillUpgradeModel.getIns().getSkillLev(param1);
      skillLevVo.currentLevel = param2;
      skillLevNextVo.currentLevel = param2 + 1;
      skillName.text = skillPassiveVo.name;
      curslevel.text = param2.toString();
      if(skillLevVo == null)
      {
         lastvalue.text = "----";
         setNextSkill();
      }
      else
      {
         _loc4_ = getDescribes(skillPassiveVo);
         _loc3_ = getAttributeV(skillLevVo,param2);
         if(_loc4_.length == 2)
         {
            if(_loc3_ == "----")
            {
               lastvalue.text = _loc3_;
            }
            else
            {
               _loc3_ *= 100;
               _loc3_ += _loc4_[1];
               lastvalue.text = _loc4_[0] + _loc3_;
            }
         }
         else if(_loc3_ == "----")
         {
            lastvalue.text = _loc3_;
         }
         else
         {
            lastvalue.text = _loc4_[0] + _loc3_;
         }
         setNextSkill();
      }
      if(param2 == 0) lastvalue.text = "未学习";
      sjbtn.buttonmc.visible = false;
      xxbtn.buttonmc.visible = true;
      if(param2 > 0)
      {
         xxbtn.buttonmc.visible = false;
         sjbtn.buttonmc.visible = true;
      }
      update();
   }
   
   private function getAttributeV(param1:SkillLevVo, param2:int) : *
   {
      var _loc3_:Array = param1.attributeV.split(";");
      if(param2 == 0)
      {
         return "----";
      }
      if(param2 > _loc3_.length)
      {
         return "----";
      }
      return _loc3_[param2 - 1];
   }
   
   private function setNextSkill() : void
   {
      var _loc2_:Array = null;
      var _loc1_:* = undefined;
      var _loc3_:int = 0;
      if(skillLevNextVo == null)
      {
         attvalue.text = "----";
      }
      else
      {
         _loc2_ = getDescribes(skillPassiveVo);
         _loc1_ = getAttributeV(skillLevVo,skillLev + 1);
         if(_loc2_.length == 2)
         {
            if(_loc1_ == "----")
            {
               attvalue.text = _loc1_;
               buttonIsEnabled(sjbtn,false);
            }
            else
            {
               _loc1_ *= 100;
               _loc1_ += _loc2_[1];
               attvalue.text = _loc2_[0] + _loc1_;
            }
         }
         else if(_loc1_ == "----")
         {
            attvalue.text = _loc1_;
            buttonIsEnabled(sjbtn,false);
         }
         else
         {
            attvalue.text = _loc2_[0] + _loc1_;
         }
         wantlh.text = "灵魂:" + skillLevNextVo.getConsumeSpirit().toString();
         wantlh.y = 4;
         _loc3_ = int(skillLevNextVo.getPropId());
         propTxt.text = "";
         if(_loc3_ > 0)
         {
            propTxt.text = ItemVoManager.getIns().getPropName(_loc3_) + "x" + skillLevNextVo.getPropNum();
            wantlh.y = -10;
            propTxt.y = 15;
         }
      }
   }
   
   public function get hasProp() : Boolean
   {
      return propTxt.text != "";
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
   
   private function getDescribes(param1:SkillPassiveVo) : Array
   {
      var _loc2_:Array = param1.describe.split("%");
      if(_loc2_.length == 2)
      {
         _loc2_[1] = "%";
      }
      return _loc2_;
   }
   
   public function upgrade() : void
   {
      this.skillLev++;
      setData(skillId,skillLev);
   }
   
   public function updateData() : void
   {
      setData(skillId,skillLev);
   }
   
   public function update() : void
   {
      var player:Object = UserModelManager.getIns().getCurretPlayerInfo();
      var next:int = skillLev + 1;
      var propId:int = skillLevNextVo.getPropId(next);
      var item:Object = propId > 0 ? player.itemsBag.hasItemById(propId) : null;
      isSpirit = skillLevNextVo.getConsumeSpirit(next) > player.spirit;
      isProp = propId > 0 && (!item || item.count < skillLevNextVo.getPropNum(next));
      var allowed:Boolean = next <= skillLevNextVo.maxLevel && !isSpirit && !isProp;
      buttonIsEnabled(xxbtn,allowed && skillLev == 0);
      buttonIsEnabled(sjbtn,allowed && skillLev > 0);
      if(next > skillLevNextVo.maxLevel)
      {
         wantlh.text = "已满级";
         propTxt.text = "";
      }
   }

   public function get index() : int
   {
      return _index;
   }
   
   public function get skillId() : int
   {
      return _skillId;
   }
   
   override public function dispose() : void
   {
      this.pmc.removeChild(skillName);
      this.pmc.removeChild(curslevel);
      this.pmc.removeChild(lastvalue);
      this.pmc.removeChild(attvalue);
      this.pmc.removeChild(wantlh);
      this.pmc.removeChild(propTxt);
      removeBtnEvent(sjbtn);
      removeBtnEvent(xxbtn);
      pmc = null;
      sjbtn = null;
      skillName = null;
      curslevel = null;
      lastvalue = null;
      attvalue = null;
      wantlh = null;
      propTxt = null;
      skillPassiveVo = null;
      skillLevVo = null;
      skillLevNextVo = null;
      super.dispose();
   }
}
