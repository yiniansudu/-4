package modules.skill.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.players.FightSkillVo;
   import modules.basic.BasicView;
   import modules.utils.propskill.PropSkill;
   
   public class SkillKeySetView extends BasicView
   {
      
      public static var skillNum:int = 0;
      
      private var jimcs:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var skills:Vector.<SkillItem> = new Vector.<SkillItem>();
      
      private var skillBody:Dictionary = new Dictionary();
      
      private var startPoint:Point = new Point();
      
      private var skillKeys:Array;
      
      public var professionType:int = 1;
      
      public function SkillKeySetView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "skill";
         mainPanel = getMovieClip("skillSetControl");
         reset();
      }
      
      private function reset() : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:MovieClip = null;
         skillBody = null;
         skillBody = new Dictionary();
         if(UserModelManager.getIns().getCurretPlayerInfo().pNum == 1)
         {
            _loc2_ = new Array(89,85,73,79,76);
            mainPanel.skMc.gotoAndStop(1);
            skillNum = 0;
         }
         else
         {
            _loc2_ = new Array(99,100,101,102,104);
            mainPanel.skMc.gotoAndStop(2);
            skillNum = 5;
         }
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc1_ = getMc("skillBody_" + (int(_loc3_ + 1)));
            jimcs.push(_loc1_);
            _loc1_.keyCode = _loc2_[_loc3_];
            skillBody[_loc1_.keyCode] = _loc1_;
            _loc3_++;
         }
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         setSkill();
      }
      
      private function setSkill() : void
      {
         var _loc5_:UserVO = null;
         var _loc9_:int = 0;
         var _loc3_:FightSkillVo = null;
         var _loc10_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:PropSkill = null;
         var _loc6_:SkillItem = null;
         var _loc7_:Object = null;
         var _loc11_:Array = [];
         if(professionType == 1)
         {
            _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo;
         }
         else
         {
            _loc5_ = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.children;
         }
         _loc11_.push(_loc5_.configVo.effect1);
         _loc11_.push(_loc5_.configVo.effect2);
         _loc11_.push(_loc5_.configVo.effect3);
         _loc11_.push(_loc5_.configVo.effect4);
         _loc11_.push(_loc5_.configVo.effect5);
         var _loc4_:Vector.<FightSkillVo> = _loc5_.fightSkills;
         var _loc8_:Vector.<FightSkillVo> = new Vector.<FightSkillVo>();
         skills.length = 0;
         _loc10_ = 0;
         while(_loc10_ < _loc11_.length)
         {
            _loc9_ = 0;
            while(_loc9_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc9_];
               if(_loc3_.skillId == _loc11_[_loc10_])
               {
                  if(_loc3_.level > 0)
                  {
                     _loc8_.push(_loc3_);
                  }
               }
               _loc9_++;
            }
            _loc10_++;
         }
         _loc10_ = 0;
         while(_loc10_ < _loc8_.length)
         {
            _loc2_ = jimcs[_loc10_];
            _loc3_ = _loc8_[_loc10_];
            _loc1_ = new PropSkill(_loc3_.skillId);
            _loc6_ = new SkillItem(_loc1_);
            _loc6_.skillSeat = _loc3_.skillSeat;
            this.addChild(_loc6_);
            _loc6_.addEventListener("mouseDown",onMouseHandler);
            skills.push(_loc6_);
            _loc10_++;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().pNum == 1)
         {
            if(professionType == 1)
            {
               skillKeys = GameData.systemData.readp1SkillKeysSo();
            }
            else
            {
               skillKeys = GameData.systemData.readp1SkillTwoKeysSo();
            }
         }
         else if(professionType == 1)
         {
            skillKeys = GameData.systemData.readp2SkillKeysSo();
         }
         else
         {
            skillKeys = GameData.systemData.readp2SkillTwoKeysSo();
         }
         _loc10_ = 0;
         while(_loc10_ < skills.length)
         {
            _loc6_ = skills[_loc10_];
            _loc9_ = 0;
            while(_loc9_ < skillKeys.length)
            {
               _loc7_ = skillKeys[_loc9_];
               if(_loc6_.skillSeat == _loc7_.ac)
               {
                  _loc6_.seat = skillBody[_loc7_.keyCode];
                  break;
               }
               _loc9_++;
            }
            _loc10_++;
         }
      }
      
      protected function onMouseHandler(param1:MouseEvent) : void
      {
         var _loc2_:SkillItem = param1.currentTarget as SkillItem;
         startPoint.x = _loc2_.x;
         startPoint.y = _loc2_.y;
         _loc2_.startDrag(false);
         this.setChildIndex(_loc2_,this.numChildren - 1);
         _loc2_.addEventListener("mouseUp",onStop);
      }
      
      protected function onStop(param1:MouseEvent) : void
      {
         var _loc5_:MovieClip = null;
         var _loc7_:int = 0;
         var _loc3_:SkillItem = null;
         var _loc2_:Number = NaN;
         var _loc4_:SkillItem = param1.currentTarget as SkillItem;
         _loc4_.stopDrag();
         _loc4_.removeEventListener("mouseUp",onStop);
         var _loc6_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < skills.length)
         {
            _loc3_ = skills[_loc7_];
            _loc2_ = Number(_loc3_.width);
            if(_loc4_ != _loc3_)
            {
               if(this.mouseX > _loc3_.x && this.mouseX < _loc3_.x + _loc2_ && this.mouseY > _loc3_.y && this.mouseY < _loc3_.y + _loc2_)
               {
                  _loc5_ = _loc4_.seat;
                  _loc4_.seat = _loc3_.seat;
                  _loc3_.seat = _loc5_;
                  _loc6_.push({
                     "keyCode":_loc4_.seat.keyCode,
                     "ac":_loc4_.skillSeat
                  });
                  _loc6_.push({
                     "keyCode":_loc3_.seat.keyCode,
                     "ac":_loc3_.skillSeat
                  });
                  writeSkillKey(_loc6_);
                  return;
               }
            }
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < jimcs.length)
         {
            _loc5_ = jimcs[_loc7_];
            if(this.mouseX > _loc5_.x && this.mouseX < _loc5_.x + _loc2_ && this.mouseY > _loc5_.y && this.mouseY < _loc5_.y + _loc2_)
            {
               _loc6_.push({
                  "keyCode":_loc4_.seat.keyCode,
                  "ac":-1
               });
               _loc4_.seat = _loc5_;
               _loc6_.push({
                  "keyCode":_loc4_.seat.keyCode,
                  "ac":_loc4_.skillSeat
               });
               writeSkillKey(_loc6_);
               return;
            }
            _loc7_++;
         }
         _loc4_.x = startPoint.x;
         _loc4_.y = startPoint.y;
      }
      
      private function writeSkillKey(param1:Object) : void
      {
         var _loc9_:int = 0;
         var _loc4_:SkillItem = null;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:Object = null;
         var _loc7_:int = 0;
         var _loc2_:Object = null;
         this.newDispatchEvent("change",param1);
         var _loc8_:int = int(skills.length);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc4_ = skills[_loc9_];
            _loc6_ = 0;
            while(_loc6_ < skillKeys.length)
            {
               _loc5_ = skillKeys[_loc6_];
               if(_loc4_.skillSeat == _loc5_.ac && _loc4_.seat.keyCode != _loc5_.keyCode)
               {
                  _loc3_ = {};
                  _loc3_.keyCode = _loc4_.seat.keyCode;
                  _loc3_.ac = _loc4_.skillSeat;
                  _loc7_ = 0;
                  while(_loc7_ < skillKeys.length)
                  {
                     _loc2_ = skillKeys[_loc7_];
                     if(_loc3_.keyCode == _loc2_.keyCode)
                     {
                        _loc5_.ac = _loc2_.ac;
                        _loc2_.ac = _loc3_.ac;
                     }
                     _loc7_++;
                  }
                  break;
               }
               _loc6_++;
            }
            _loc9_++;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().pNum == 1)
         {
            if(professionType == 1)
            {
               GameData.systemData.writep1SkillKeysSo(skillKeys);
            }
            else
            {
               GameData.systemData.writep1SkillTwoKeysSo(skillKeys);
            }
         }
         else if(professionType == 1)
         {
            GameData.systemData.writep2SkillKeysSo(skillKeys);
         }
         else
         {
            GameData.systemData.writep2SkillTwoKeysSo(skillKeys);
         }
      }
      
      public function updateRoleSkill(param1:int) : void
      {
         var _loc2_:int = 0;
         professionType = param1;
         reset();
         _loc2_ = 0;
         while(_loc2_ < skills.length)
         {
            skills[_loc2_].removeEventListener("mouseDown",onMouseHandler);
            skills[_loc2_].dispose();
            _loc2_++;
         }
         skills.length = 0;
         setSkill();
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < skills.length)
         {
            skills[_loc1_].removeEventListener("mouseDown",onMouseHandler);
            _loc1_++;
         }
         skills.length = 0;
         skills = null;
         jimcs.length = 0;
         jimcs = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import modules.basic.BasicView;
import modules.skill.view.SkillKeySetView;
import modules.utils.propskill.PropSkill;

class SkillItem extends BasicView
{
   
   private var icon:PropSkill;
   
   private var key:MovieClip;
   
   private var _keyIndex:int;
   
   private var _seat:MovieClip;
   
   public var skillSeat:int;
   
   public function SkillItem(param1:PropSkill)
   {
      this.icon = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "skill";
      this.addChild(icon);
      key = getMovieClip("skill_key");
      key.stop();
      this.addChild(key);
      key.x = icon.width - key.width - 2;
      key.y = icon.height - key.height - 2;
   }
   
   public function get keyIndex() : int
   {
      return _keyIndex;
   }
   
   public function set keyIndex(param1:int) : void
   {
      _keyIndex = param1;
      key.gotoAndStop(param1 + SkillKeySetView.skillNum);
   }
   
   public function get seat() : MovieClip
   {
      return _seat;
   }
   
   public function set seat(param1:MovieClip) : void
   {
      _seat = param1;
      this.x = param1.x + 3;
      this.y = param1.y + 3;
      keyIndex = int(param1.name.split("_")[1]);
   }
   
   override public function dispose() : void
   {
      if(key)
      {
         this.removeChild(key);
         key = null;
      }
      if(icon)
      {
         this.removeChild(icon);
         icon = null;
      }
      _seat = null;
   }
}
