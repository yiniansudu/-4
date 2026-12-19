package viewers.container.uis
{
   import com.game.engine.animation.Tween;
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import models.configs.CommonConfig;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.SkillModelManager;
   import models.managers.UserModelManager;
   import models.vo.HorseVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.propskill.PropCatchSkill;
   import modules.utils.propskill.PropSkill;
   import org.moon.TipsManager;
   import viewers.component.CDEffMc;
   import viewers.component.NeZhaEffMc;
   import viewers.component.NeZhaPowerEffMc;
   import viewers.component.ViewerBasic;
   import viewers.component.YutuEffMc;
   import viewers.container.teamhorse.HorseXPProgress;
   
   public class BottomBarViewer extends ViewerBasic
   {
      
      private var _mc1:MovieClip;
      
      private var _mc2:MovieClip;
      
      private var _pskill1:Array = [];
      
      private var _pskill2:Array = [];
      
      private var _cd1:Array = [];
      
      private var _cd2:Array = [];
      
      private var _yutu1:Array = [];
      
      private var _yutu2:Array = [];
      
      private var _nezha1:Array = [];
      
      private var _nezha2:Array = [];
      
      private var p:Number;
      
      private var p1Tween:TweenMax;
      
      private var p2Tween:TweenMax;
      
      private var _skillProps1:Array = [];
      
      private var _skillProps2:Array = [];
      
      private var _isOpen:Boolean;
      
      private var currUserVo:UserVO;
      
      private var _mcXpTween:Tween;
      
      private var _guideWs:MovieClip;
      
      public function BottomBarViewer()
      {
         super();
      }
      
      public function get mc() : MovieClip
      {
         return _mc1;
      }
      
      override public function initialization() : void
      {
         super.initialization();
         var _loc1_:Class = _ass.getClass("mission","toolBottom");
         _mc1 = new _loc1_();
         addChild(_mc1);
         _mc1.btn_fb.gotoAndStop(1);
         _mc1.btn_cw.gotoAndStop(1);
         _mc1.btn_zj.gotoAndStop(1);
         p = 0;
         _mc1["p1"].mcXP.mcMask.scaleX = 0;
         _mc1["p2"].mcXP.mcMask.scaleX = 0;
         if(_mc1["p1"].mcXPH)
         {
            _mc1["p1"].mcXPH.visible = false;
            _mc1["p1"].mcXPHBar.visible = false;
         }
         if(_mc1["p2"].mcXPH)
         {
            _mc1["p2"].mcXPH.visible = false;
            _mc1["p2"].mcXPHBar.visible = false;
         }
         addEventByQE();
      }
      
      private function addEventByQE() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc3_:Array = [_mc1["p1"].QE_TIP_1,_mc1["p1"].QE_TIP_2,_mc1["p2"].QE_TIP_1,_mc1["p2"].QE_TIP_2];
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc2_];
            _loc1_.addEventListener("mouseOver",onQEMoveOver);
            _loc2_++;
         }
      }
      
      protected function onQEMoveOver(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc3_.name == "QE_TIP_1")
         {
            _loc2_ = "切换技能栏";
         }
         else
         {
            _loc2_ = "切换物品栏";
         }
         TipsManager.getIns().showSimple(TipsManager.white(_loc2_),_loc3_);
      }
      
      private function tttt() : void
      {
         p += 0.1;
         _mc1["p1"].mcXP.mcMask.scaleX = p;
      }
      
      public function getBagPos() : Point
      {
         var _loc1_:Point = _mc1.btn_bb.localToGlobal(new Point());
         _loc1_.x += 25;
         _loc1_.y += 25;
         return _loc1_;
      }
      
      public function updateXP(param1:UserVO) : void
      {
         var _loc2_:Class = null;
         if(param1.isWuShuan || param1.ps > 2)
         {
            return;
         }
         var _loc3_:Number = param1.xp / CommonConfig.xpMax;
         if(_loc3_ > 1)
         {
            _loc3_ = 1;
         }
         _mc1["p" + param1.ps].mcXP.mcMask.scaleX = _loc3_;
         if(_loc3_ >= 1)
         {
            _mc1["p" + param1.ps].mcXPA.gotoAndStop(3);
            if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.id < 4 && param1.level < 8 && !param1.currentHorser)
            {
               if(!_guideWs)
               {
                  _loc2_ = _ass.getClass("mission","newGuideWs");
                  if(_loc2_)
                  {
                     _guideWs = new _loc2_();
                     _guideWs.mouseChildren = _guideWs.mouseEnabled = false;
                     this.addChild(_guideWs);
                     _guideWs.x = 940 / 2;
                     _guideWs.y = -53;
                     if(_guideWs["p1"])
                     {
                        _guideWs["p1"].visible = false;
                     }
                     if(_guideWs["p2"])
                     {
                        _guideWs["p2"].visible = false;
                     }
                  }
               }
               if(_guideWs)
               {
                  _guideWs.visible = true;
               }
               if(_guideWs && _guideWs["p" + param1.ps])
               {
                  _guideWs["p" + param1.ps].visible = true;
               }
            }
         }
         else
         {
            _mc1["p" + param1.ps].mcXPA.gotoAndStop(1);
            if(_guideWs && _guideWs["p" + param1.ps])
            {
               _guideWs["p" + param1.ps].visible = false;
            }
            if(_guideWs && _guideWs["p1"])
            {
               if(_guideWs && _guideWs["p1"].visible == false)
               {
                  if(_guideWs && _guideWs["p2"])
                  {
                     if(_guideWs && _guideWs["p2"].visible == false)
                     {
                        _guideWs.visible = false;
                     }
                  }
               }
            }
         }
      }
      
      public function update(param1:UserVO) : void
      {
         var _loc4_:PropSkill = null;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:SkillConfigVO = null;
         updateXP(param1);
         if(param1.ps == 1)
         {
            _loc5_ = 0;
            while(_loc5_ < _pskill1.length)
            {
               _loc4_ = _pskill1[_loc5_];
               _loc2_ = getMp(_loc4_.skillVo.consumeMP,_loc4_.skillLevel,_loc4_.consumeMp);
               if(_loc4_.uvoSkillConfig && _loc4_.uvoSkillConfig.awakeSKId > 0)
               {
                  _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_.uvoSkillConfig.awakeSKId);
                  if(_loc3_)
                  {
                     _loc2_ = getMp(_loc3_.consumeMP,_loc4_.skillLevel,_loc4_.consumeMp);
                  }
               }
               if(_loc4_.closed)
               {
                  _loc2_ = 1000000;
               }
               if(_loc2_ <= param1.mp)
               {
                  _loc4_.filters = [];
               }
               else
               {
                  CreateComponent.displayObjectGrey(_loc4_);
               }
               _loc5_++;
            }
         }
         else
         {
            _loc5_ = 0;
            while(_loc5_ < _pskill2.length)
            {
               _loc4_ = _pskill2[_loc5_];
               _loc2_ = getMp(_loc4_.skillVo.consumeMP,_loc4_.skillLevel,_loc4_.consumeMp);
               if(_loc4_.uvoSkillConfig && _loc4_.uvoSkillConfig.awakeSKId > 0)
               {
                  _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_.uvoSkillConfig.awakeSKId);
                  if(_loc3_)
                  {
                     _loc2_ = getMp(_loc3_.consumeMP,_loc4_.skillLevel,_loc4_.consumeMp);
                  }
               }
               if(_loc4_.closed)
               {
                  _loc2_ = 1000000;
               }
               if(_loc2_ <= param1.mp)
               {
                  _loc4_.filters = [];
               }
               else
               {
                  CreateComponent.displayObjectGrey(_loc4_);
               }
               _loc5_++;
            }
         }
      }
      
      public function clearCD(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc4_:CDEffMc = null;
         var _loc3_:Array = this["_cd" + param1];
         if(_loc3_)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc2_];
               if(_loc4_)
               {
                  _loc4_.destroy();
               }
               _loc2_++;
            }
            _loc3_.length = 0;
         }
      }
      
      public function updateKeySet(param1:UserVO) : void
      {
         var _loc16_:int = 0;
         var _loc18_:int = 0;
         var _loc17_:int = 0;
         var _loc26_:CDEffMc = null;
         _loc17_ = 0;
         var _loc20_:YutuEffMc = null;
         _loc17_ = 0;
         var _loc22_:NeZhaEffMc = null;
         var _loc11_:Number = NaN;
         var _loc15_:Array = null;
         _loc18_ = 0;
         var _loc24_:int = 0;
         var _loc21_:String = null;
         var _loc2_:int = 0;
         var _loc14_:int = 0;
         var _loc7_:PropSkill = null;
         var _loc3_:CDEffMc = null;
         var _loc25_:YutuEffMc = null;
         var _loc13_:NeZhaEffMc = null;
         var _loc12_:NeZhaPowerEffMc = null;
         _loc13_ = null;
         if(!param1 || param1.isDie)
         {
            return;
         }
         if(BattleModelManager.getIns().levelInfo && (BattleModelManager.getIns().levelInfo.isPK() || BattleModelManager.getIns().levelInfo.isQC()))
         {
         }
         param1 = param1.getCurrentUVO();
         if(param1.currentHorser)
         {
            param1 = param1.currentHorser;
         }
         var _loc6_:Array = this["_pskill" + param1.ps];
         _loc16_ = 0;
         while(_loc16_ < _loc6_.length)
         {
            _loc6_[_loc16_].removeFromParent(true);
            _loc6_[_loc16_].removeEventListener("mouseOver",onMouseOver);
            _loc6_[_loc16_] = null;
            _loc16_++;
         }
         _loc15_ = this["_skillProps" + param1.ps];
         _loc18_ = 0;
         while(_loc18_ < _loc15_.length)
         {
            PropCatchSkill(_loc15_[_loc18_]).dispose();
            _loc15_[_loc18_].parent.removeChild(_loc15_[_loc18_]);
            _loc18_++;
         }
         _loc15_.length = 0;
         var _loc9_:Array = this["_cd" + param1.ps];
         _loc17_ = 0;
         while(_loc17_ < _loc9_.length)
         {
            _loc26_ = _loc9_[_loc17_];
            if(_loc26_)
            {
               _loc26_.destroy();
            }
            _loc17_++;
         }
         _loc9_.length = 0;
         var _loc5_:Array = this["_yutu" + param1.ps];
         _loc17_ = 0;
         while(_loc17_ < _loc5_.length)
         {
            _loc20_ = _loc5_[_loc17_];
            if(_loc20_)
            {
               _loc20_.destroy();
            }
            _loc17_++;
         }
         _loc5_.length = 0;
         var _loc4_:Array = this["_nezha" + param1.ps];
         _loc17_ = 0;
         while(_loc17_ < _loc5_.length)
         {
            _loc22_ = _loc4_[_loc17_];
            if(_loc22_)
            {
               _loc22_.destroy();
            }
            _loc17_++;
         }
         _loc4_.length = 0;
         this["_pskill" + param1.ps] = [];
         var _loc8_:Number = 54.8;
         var _loc10_:Number = 40;
         if(param1.ps == 1)
         {
            _pskill1.length = 0;
            _loc11_ = 92;
         }
         else
         {
            _pskill2.length = 0;
            _loc11_ = 38;
         }
         _loc15_ = [89,85,73,79,76];
         if(param1.ps == 2)
         {
            _loc15_ = [99,100,101,102,104];
         }
         var _loc23_:MovieClip = mc["p" + param1.ps]["keyCodeMc"];
         _loc23_.mouseEnabled = false;
         _loc23_.mouseChildren = false;
         var _loc19_:Boolean = true;
         if(BattleModelManager.getIns().levelInfo.isPantao())
         {
            _loc19_ = false;
         }
         _loc18_ = 0;
         while(_loc18_ < _loc15_.length)
         {
            _loc24_ = param1.keyBoard.getActionByKey(_loc15_[_loc18_]);
            _loc21_ = ActionState.getName(_loc24_);
            if(_loc21_ == "none")
            {
               _loc23_["mc" + (int(_loc18_ + 1))].visible = _loc19_ ? false : true;
            }
            else if(!param1.configVo.skills[_loc21_])
            {
               _loc23_["mc" + (int(_loc18_ + 1))].visible = _loc19_ ? false : true;
            }
            else
            {
               _loc2_ = int(param1.configVo.skills[_loc21_].id);
               _loc14_ = int(param1.configVo.skills[_loc21_].level);
               if(_loc14_ > 0)
               {
                  _loc7_ = new PropSkill(_loc2_,null,true);
                  _loc7_.x = _loc11_ + _loc18_ * _loc10_;
                  _loc7_.y = _loc8_;
                  _loc7_.addEventListener("mouseOver",onMouseOver);
                  _loc7_.skillLevel = _loc14_;
                  _loc7_.uvoSkillConfig = param1.configVo.skills[_loc21_];
                  if(param1.charID == 20002 && _loc21_ == "effect4")
                  {
                     _loc7_.consumeMp = param1.configVo.param2.skill4.consumeMp;
                  }
                  else if(param1.charID == 20007 && _loc21_ == "effect4")
                  {
                     _loc7_.consumeMp = param1.configVo.skills["effect4"].subs[0].consumeMP;
                  }
                  if(param1.configVo.skills[_loc21_].closed)
                  {
                     _loc7_.closed = true;
                  }
                  if(param1.configVo.skills[_loc21_].cd > 0)
                  {
                     _loc3_ = new CDEffMc(param1.configVo.skills[_loc21_]);
                     _loc7_.addChild(_loc3_.display);
                     this["_cd" + param1.ps].push(_loc3_);
                  }
                  if(param1.configVo.skills[_loc21_].id == 1111040)
                  {
                     _loc25_ = new YutuEffMc(param1.configVo.skills[_loc21_],param1);
                     _loc7_.addChild(_loc25_.display);
                     this["_yutu" + param1.ps].push(_loc25_);
                     _loc25_.display.visible = false;
                  }
                  else if(param1.configVo.skills[_loc21_].id == 1113040)
                  {
                     _loc13_ = new NeZhaEffMc(param1);
                     _loc7_.addChild(_loc13_.display);
                     this["_nezha" + param1.ps].push(_loc13_);
                     _loc13_.display.visible = false;
                  }
                  else if(param1.configVo.skills[_loc21_].id == 1113050)
                  {
                     _loc12_ = new NeZhaPowerEffMc(param1);
                     _loc7_.addChild(_loc12_.display);
                     this["_nezha" + param1.ps].push(_loc12_);
                  }
                  else if(param1.configVo.skills[_loc21_].id == 1114040)
                  {
                     _loc13_ = new NeZhaEffMc(param1);
                     _loc7_.addChild(_loc13_.display);
                     this["_nezha" + param1.ps].push(_loc13_);
                     _loc13_.display.visible = false;
                  }
                  mc["p" + param1.ps].addChild(_loc7_);
                  this["_pskill" + param1.ps].push(_loc7_);
                  _loc23_["mc" + (int(_loc18_ + 1))].visible = true;
               }
               else
               {
                  _loc23_["mc" + (int(_loc18_ + 1))].visible = _loc19_ ? false : true;
               }
            }
            _loc18_++;
         }
         mc["p" + param1.ps].addChild(_loc23_);
         if(param1.mode == 3)
         {
            changeToItemMode(param1,1);
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc2_:String = null;
         var _loc5_:PropSkill = param1.currentTarget as PropSkill;
         var _loc6_:String = TipsManager.white("技能:" + _loc5_.skillVo.name);
         var _loc7_:int = getMp(_loc5_.skillVo.consumeMP,_loc5_.skillLevel,_loc5_.consumeMp);
         var _loc8_:UserVO = UserModelManager.getIns().playerUserVo1;
         try
         {
            for each(_loc4_ in _loc8_.configVo.skills)
            {
               if(_loc4_.id == _loc5_.skillVo.id)
               {
                  if(_loc4_.awakeSKId > 0)
                  {
                     _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_.awakeSKId);
                     _loc7_ = getMp(_loc4_.consumeMP,_loc5_.skillLevel,_loc5_.consumeMp);
                  }
               }
            }
            for each(_loc4_ in _loc8_.children.configVo.skills)
            {
               if(_loc4_.id == _loc5_.skillVo.id)
               {
                  if(_loc4_.awakeSKId > 0)
                  {
                     _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_.awakeSKId);
                     _loc7_ = getMp(_loc4_.consumeMP,_loc5_.skillLevel,_loc5_.consumeMp);
                  }
               }
            }
            _loc8_ = UserModelManager.getIns().playerUserVo2;
            if(_loc8_)
            {
               for each(_loc4_ in _loc8_.configVo.skills)
               {
                  if(_loc4_.id == _loc5_.skillVo.id)
                  {
                     if(_loc4_.awakeSKId > 0)
                     {
                        _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_.awakeSKId);
                        _loc7_ = getMp(_loc4_.consumeMP,_loc5_.skillLevel,_loc5_.consumeMp);
                     }
                  }
               }
               for each(_loc4_ in _loc8_.children.configVo.skills)
               {
                  if(_loc4_.id == _loc5_.skillVo.id)
                  {
                     if(_loc4_.awakeSKId > 0)
                     {
                        _loc4_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc4_.awakeSKId);
                        _loc7_ = getMp(_loc4_.consumeMP,_loc5_.skillLevel,_loc5_.consumeMp);
                     }
                  }
               }
            }
         }
         catch(error:Error)
         {
         }
         if(_loc7_ > 0)
         {
            _loc2_ = TipsManager.white("耗魔:" + _loc7_);
         }
         else
         {
            _loc2_ = TipsManager.white("冷却:" + _loc5_.skillVo.cd / 1000 + "秒");
         }
         var _loc3_:String = _loc6_ + "<br>" + _loc2_;
         TipsManager.getIns().showSimple(_loc3_,_loc5_);
      }
      
      private function getMp(param1:Array, param2:int, param3:Array) : int
      {
         if(param3)
         {
            param1 = param3;
         }
         param2 -= 1;
         if(param2 >= param1.length)
         {
            param2 = param1.length - 1;
         }
         return int(param1[param2]);
      }
      
      public function releaseWuShuan(param1:UserVO) : void
      {
         var t:Tween;
         var uvo:UserVO = param1;
         if(uvo.type == ManType.HORSE)
         {
            releaseWuShuanByHorse(uvo);
            return;
         }
         if(UserModelManager.getIns().playerUserVo1.userId != uvo.userId && uvo.isTeam)
         {
            GameFrame.juggler.delayCall(function():*
            {
               uvo.isWuShuan = false;
               uvo.getRootUservo().isWuShuan = uvo.getRootUservo().children.isWuShuan = false;
            },15000);
            return;
         }
         _mc1["p" + uvo.ps].mcXP.mcMask.scaleX = 1;
         _mc1["p" + uvo.ps].mcXPA.gotoAndStop(1);
         t = new Tween(_mc1["p" + uvo.ps].mcXP.mcMask,15000);
         t.scaleToX(0);
         t.onComplete = function():void
         {
         };
         this._mcXpTween = t;
         t.onEnter = function(param1:Tween):void
         {
            if(uvo.isDie)
            {
               _mc1["p" + uvo.ps].mcXP.mcMask.scaleX = 0;
               GameFrame.juggler.remove(t);
            }
         };
         GameFrame.juggler.add(t);
         if(_guideWs && _guideWs["p" + uvo.ps])
         {
            _guideWs["p" + uvo.ps].visible = false;
         }
         if(_guideWs && _guideWs["p" + uvo.ps])
         {
            _guideWs["p" + uvo.ps].visible = false;
         }
         if(_guideWs && _guideWs["p1"])
         {
            if(_guideWs && _guideWs["p1"].visible == false)
            {
               if(_guideWs && _guideWs["p2"])
               {
                  if(_guideWs && _guideWs["p2"].visible == false)
                  {
                     _guideWs.visible = false;
                  }
               }
            }
         }
      }
      
      public function changeToCathPetMode(param1:UserVO) : void
      {
         var _loc11_:int = 0;
         var _loc10_:Number = NaN;
         var _loc7_:int = 0;
         var _loc4_:PropCatchSkill = null;
         if(param1.mode == 2)
         {
            return;
         }
         param1.mode = 2;
         var _loc5_:Array = this["_pskill" + param1.ps];
         _loc11_ = 0;
         while(_loc11_ < _loc5_.length)
         {
            _loc5_[_loc11_].parent.removeChild(_loc5_[_loc11_]);
            _loc11_++;
         }
         var _loc2_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemByPropType(56);
         var _loc8_:Number = 54.8;
         var _loc9_:Number = 40;
         if(param1.ps == 1)
         {
            _loc10_ = 92;
         }
         else
         {
            _loc10_ = 38;
         }
         var _loc6_:int = int(_loc2_.length);
         if(_loc6_ > 5)
         {
            _loc6_ = 5;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc4_ = new PropCatchSkill(_loc2_[_loc7_].id);
            mc["p" + param1.ps].addChild(_loc4_);
            _loc4_.x = _loc10_ + _loc7_ * _loc9_;
            _loc4_.y = _loc8_;
            this["_skillProps" + param1.ps].push(_loc4_);
            _loc7_++;
         }
         var _loc3_:MovieClip = mc["p" + param1.ps]["keyCodeMc"];
         mc["p" + param1.ps].addChild(_loc3_);
      }
      
      public function changeToItemTypeMode(param1:UserVO) : void
      {
         var _loc9_:int = 0;
         var _loc2_:Array = null;
         var _loc8_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc14_:Number = NaN;
         var _loc7_:int = 0;
         var _loc4_:PropCatchSkill = null;
         _loc9_ = 0;
         if(param1.mode == 3)
         {
            return;
         }
         param1.mode = 3;
         var _loc5_:Array = this["_pskill" + param1.ps];
         _loc9_ = 0;
         while(_loc9_ < _loc5_.length)
         {
            _loc5_[_loc9_].parent.removeChild(_loc5_[_loc9_]);
            _loc9_++;
         }
         var _loc10_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemByPropType(27);
         if(BattleModelManager.getIns().levelInfo)
         {
            _loc2_ = BattleModelManager.getIns().levelInfo.canCarryItemIds;
            if(_loc2_)
            {
               _loc10_.length = 0;
               _loc8_ = 0;
               while(_loc8_ < _loc2_.length)
               {
                  _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(_loc2_[_loc8_]);
                  if(_loc3_)
                  {
                     _loc10_.push(_loc3_);
                  }
                  _loc8_++;
               }
            }
         }
         var _loc12_:Number = 54.8;
         var _loc13_:Number = 40;
         if(param1.ps == 1)
         {
            _loc14_ = 92;
         }
         else
         {
            _loc14_ = 38;
         }
         var _loc6_:int = int(_loc10_.length);
         if(_loc6_ > 5)
         {
            _loc6_ = 5;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc4_ = new PropCatchSkill(_loc10_[_loc7_].id);
            mc["p" + param1.ps].addChild(_loc4_);
            _loc4_.x = _loc14_ + _loc7_ * _loc13_;
            _loc4_.y = _loc12_;
            this["_skillProps" + param1.ps].push(_loc4_);
            _loc7_++;
         }
         var _loc11_:MovieClip = mc["p" + param1.ps]["keyCodeMc"];
         mc["p" + param1.ps].addChild(_loc11_);
         _loc9_ = 0;
         while(_loc9_ < 5)
         {
            _loc11_["mc" + (int(_loc9_ + 1))].visible = true;
            _loc9_++;
         }
      }
      
      public function changeToItemMode(param1:UserVO, param2:int = 0) : void
      {
         var _loc12_:int = 0;
         var _loc11_:Number = NaN;
         var _loc8_:int = 0;
         var _loc5_:PropCatchSkill = null;
         if(param1.mode == 3 && param2 == 0)
         {
            return;
         }
         param1.mode = 3;
         var _loc6_:Array = this["_pskill" + param1.ps];
         _loc12_ = 0;
         while(_loc12_ < _loc6_.length)
         {
            _loc6_[_loc12_].parent.removeChild(_loc6_[_loc12_]);
            _loc12_++;
         }
         var _loc3_:Vector.<ItemVo> = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemByPropType(27);
         var _loc9_:Number = 54.8;
         var _loc10_:Number = 40;
         if(param1.ps == 1)
         {
            _loc11_ = 92;
         }
         else
         {
            _loc11_ = 38;
         }
         var _loc7_:int = int(_loc3_.length);
         if(_loc7_ > 5)
         {
            _loc7_ = 5;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc7_)
         {
            _loc5_ = new PropCatchSkill(_loc3_[_loc8_].id);
            mc["p" + param1.ps].addChild(_loc5_);
            _loc5_.x = _loc11_ + _loc8_ * _loc10_;
            _loc5_.y = _loc9_;
            this["_skillProps" + param1.ps].push(_loc5_);
            _loc8_++;
         }
         var _loc4_:MovieClip = mc["p" + param1.ps]["keyCodeMc"];
         mc["p" + param1.ps].addChild(_loc4_);
      }
      
      public function updatePropNum() : void
      {
         var _loc1_:PropCatchSkill = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _skillProps1.length)
         {
            _loc1_ = _skillProps1[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _skillProps2.length)
         {
            _loc1_ = _skillProps2[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      public function changeToSkillMode(param1:UserVO) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         if(!param1)
         {
            return;
         }
         if(param1.mode == 1)
         {
            return;
         }
         param1.mode = 1;
         var _loc4_:Array = this["_skillProps" + param1.ps];
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            PropCatchSkill(_loc4_[_loc6_]).dispose();
            _loc4_[_loc6_].parent.removeChild(_loc4_[_loc6_]);
            _loc6_++;
         }
         _loc4_.length = 0;
         var _loc2_:Array = this["_pskill" + param1.ps];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            mc["p" + param1.ps].addChild(_loc2_[_loc5_]);
            _loc5_++;
         }
         var _loc3_:MovieClip = mc["p" + param1.ps]["keyCodeMc"];
         mc["p" + param1.ps].addChild(_loc3_);
      }
      
      public function changeUserVo(param1:UserVO) : void
      {
         if(this.isOpenHorseXP())
         {
            this.currUserVo = param1;
            if(this.currUserVo.type == ManType.HORSE)
            {
               this.showHosrseXP(true,param1.ps);
               this.updateXPH(param1);
            }
            else
            {
               showHosrseXP(false,param1.ps);
            }
         }
         if(_guideWs && _guideWs["p" + param1.ps])
         {
            _guideWs["p" + param1.ps].visible = false;
         }
         if(_guideWs && _guideWs["p1"])
         {
            if(_guideWs && _guideWs["p1"].visible == false)
            {
               if(_guideWs && _guideWs["p2"])
               {
                  if(_guideWs && _guideWs["p2"].visible == false)
                  {
                     _guideWs.visible = false;
                  }
               }
            }
         }
      }
      
      public function showHosrseXP(param1:Boolean, param2:int) : void
      {
         if(_mc1["p" + param2].mcXPH)
         {
            _mc1["p" + param2].mcXPH.visible = param1;
            _mc1["p" + param2].mcXPHBar.visible = param1;
         }
         _mc1["p" + param2].mcXPA.visible = !param1;
         _mc1["p" + param2].mcXP.visible = !param1;
      }
      
      public function updateXPH(param1:UserVO) : void
      {
         var _loc2_:Number = param1.xp / CommonConfig.xpMax;
         if(_loc2_ > 1)
         {
            _loc2_ = 1;
         }
         _mc1["p" + param1.ps].mcXPHBar.mcMask.scaleX = _loc2_;
         if(_loc2_ >= 1)
         {
            _mc1["p" + param1.ps].mcXPH.gotoAndStop(3);
         }
         else
         {
            _mc1["p" + param1.ps].mcXPH.gotoAndStop(1);
         }
      }
      
      public function releaseWuShuanByHorse(param1:UserVO) : void
      {
         _mc1["p" + param1.ps].mcXPHBar.mcMask.scaleX = 1;
         _mc1["p" + param1.ps].mcXPH.gotoAndStop(1);
         new HorseXPProgress(param1 as HorseVO,_mc1["p" + param1.ps].mcXPHBar.mcMask);
      }
      
      private function isOpenHorseXP() : Boolean
      {
         return true;
      }
      
      public function removeGuideWS() : void
      {
         if(_guideWs)
         {
            _guideWs.stop();
            if(_guideWs.parent && _guideWs.parent.contains(_guideWs))
            {
               _guideWs.parent.removeChild(_guideWs);
            }
            _guideWs = null;
         }
      }
   }
}

