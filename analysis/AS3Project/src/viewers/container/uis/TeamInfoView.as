package viewers.container.uis
{
   import com.bit101.components.HBox;
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.Filters;
   import com.game.utils.TimeUtil;
   import com.ywxgame.models.manager.EventManager;
   import controllers.team2.TeamHorseModelManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.setTimeout;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.EveryWeekManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.vo.module.TeamHorseVo;
   import modules.ApplicationFacade;
   import modules.createTeam.controller.PingRoomCmd;
   import modules.createTeam.model.CreateTeamManager;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import utils.WaitLayer;
   import viewers.component.AnimationMovieclip;
   import viewers.component.ViewerBasic;
   import viewers.container.BattleMap;
   import viewers.entitys.prefabs.Item;
   
   public class TeamInfoView extends ViewerBasic implements IAnimatable
   {
      
      public static var Map1:MovieClip;
      
      private var _teams:Array = TeamHorseModelManager.getIns().getTeams();
      
      private var teamInfo:MovieClip;
      
      private var showMcRank:Boolean;
      
      private var showMcProgress:Boolean;
      
      private var showBossTimeTip:Boolean;
      
      private var showFragment:Boolean;
      
      private var gameOverMc:MovieClip;
      
      private var showWaveProgress:Boolean;
      
      private var showMcHpBar:Boolean;
      
      private var showMcKey:Boolean;
      
      private var showMcMyKey:Boolean;
      
      private var tip:MovieClip;
      
      private var showMcSpeedBar:Object;
      
      private var mcBossReadyGo:AnimationMovieclip;
      
      public function TeamInfoView()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         EventManager.on("updateTeamInfo",this.updateInfo);
         EventManager.on("onTeamHorseBossHP",this.onTeamHorseBossHP);
         EventManager.on("onTeamHorseFail",this.onTeamHorseFail);
         EventManager.on("onTeamHorseBossFail",this.onTeamHorseBossFail);
         EventManager.on("onShowWin",this.onShowWin);
         EventManager.on("onPingAwaitRoom",this.onPingAwaitRoom);
         EventManager.on("bossStartTime",this.onbossStartTime);
         EventManager.on("bossStart",this.onbossStart);
         EventManager.on("showFragment",this.onshowFragment);
         EventManager.on("hideWaveProgress",this.onhideWaveProgress);
         EventManager.on("updateWaveProgress",this.onupdateWaveProgress);
         EventManager.on("onTeamHorseTeamHp",this.onTeamHorseTeamHp);
         EventManager.on("onFightAbnormal",this.onFightAbnormal);
         EventManager.on("onPickAddSpeed",this.onPickAddSpeed);
         EventManager.on("updateJiHuoIcon",this.onupdateJiHuoIcon);
         var _loc2_:String = ResourceManager.getIns().getAssetURLByName("teamhorseMission");
         var _loc1_:AssetItem = AssetManager.getIns().getAsset(_loc2_);
         if(!_loc1_)
         {
            AssetManager.getIns().loadAsset(_loc2_,"swf",onLoadUI);
         }
         else
         {
            this.onLoadUI(null);
         }
         GameFrame.juggler.add(this);
         SimpleTextLog.getIns().log("TeamInfoView.init(),isover=",TeamHorseModelManager.getIns().isOver);
         if(TeamHorseModelManager.getIns().isOver)
         {
            this.onTeamHorseFail(TeamHorseModelManager.getIns().getTeaHorseData());
         }
      }
      
      private function onupdateJiHuoIcon(param1:Object) : void
      {
         var _loc2_:MovieClip = null;
         if(teamInfo.mc_jihuo1.visible)
         {
            _loc2_ = teamInfo.mc_jihuo1;
         }
         if(teamInfo.mc_jihuo2.visible)
         {
            _loc2_ = teamInfo.mc_jihuo2;
         }
         if(_loc2_)
         {
            _loc2_["mc" + (param1.ind + 1)].gotoAndStop(param1.frame);
         }
      }
      
      private function onPickAddSpeed(param1:int) : void
      {
         var _loc2_:int = 0;
         if(teamInfo.mc_speedBar)
         {
            _loc2_ = int(teamInfo.mc_speedBar.currentFrame);
            if(param1 > 0)
            {
               _loc2_++;
            }
            else
            {
               _loc2_--;
            }
            _loc2_ = Math.max(_loc2_,1);
            if(_loc2_ > teamInfo.mc_speedBar.totalFrames)
            {
               _loc2_ = int(teamInfo.mc_speedBar.totalFrames);
            }
            teamInfo.mc_speedBar.gotoAndStop(_loc2_);
         }
      }
      
      private function onLoadUI(... rest) : void
      {
         var _loc7_:int = 0;
         var _loc2_:Object = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:Class = AssetManager.getIns().getClass("teamhorseMission","teamInfo");
         teamInfo = new _loc3_();
         this.addChild(teamInfo);
         if(_teams.length == 1)
         {
            teamInfo["mc_r2"].visible = false;
         }
         _loc7_ = 0;
         while(_loc7_ < 4)
         {
            teamInfo.mc_timeTip.mc_dis["m" + _loc7_].gotoAndStop(1);
            _loc7_++;
         }
         var _loc4_:LevelConfigVO = BattleModelManager.getIns().levelInfo;
         if(_loc4_ && _loc4_.param)
         {
            _loc2_ = JSON.parse(_loc4_.param);
            showMcProgress = _loc2_.showMcProgress == 1;
            showMcRank = _loc2_.showMcRank == 1;
            showBossTimeTip = _loc2_.showBossTimeTip == 1;
            showFragment = _loc2_.showFragment == 1;
            showWaveProgress = _loc2_.showWaveProgress == 1;
            this.showMcKey = _loc2_.showMcKey == 1;
            this.showMcHpBar = _loc2_.showMcHpBar == 1;
            this.showMcMyKey = _loc2_.showMcMyKey == 1;
            this.showMcSpeedBar = _loc2_.showMcSpeedBar == 1;
         }
         teamInfo.mc_progress.visible = showMcProgress;
         teamInfo.mc_progress.btn_out.visible = false;
         teamInfo.mc_rank.visible = showMcRank;
         teamInfo.mc_boss_timeTip.visible = showBossTimeTip;
         teamInfo.mc_showFragment.visible = showFragment;
         teamInfo.mc_waveProgress.visible = showWaveProgress;
         teamInfo.mc_myKey.visible = this.showMcMyKey;
         teamInfo.mc_boss_timeTip.mc_stats.gotoAndStop(1);
         teamInfo.mc_boss_timeTip.btn_hide.addEventListener("click",onHideMan);
         teamInfo.mc_boss_timeTip.btn_show.addEventListener("click",onShowMan);
         teamInfo.mc_boss_timeTip.btn_hide.visible = true;
         teamInfo.mc_boss_timeTip.btn_show.visible = false;
         teamInfo.mc_jihuo1.visible = _loc2_.showMcJiHuo == teamInfo.mc_jihuo1.name;
         teamInfo.mc_jihuo2.visible = _loc2_.showMcJiHuo == teamInfo.mc_jihuo2.name;
         teamInfo.mc_jihuo1.btn_showtip.addEventListener("click",onjihuobtn_showtip);
         teamInfo.mc_jihuo2.btn_showtip.addEventListener("click",onjihuobtn_showtip);
         teamInfo.mc_map1.visible = _loc2_.showMap == teamInfo.mc_map1.name;
         if(teamInfo.mc_map1.visible)
         {
            TeamInfoView.Map1 = teamInfo.mc_map1;
         }
         if(teamInfo.mc_speedBar)
         {
            teamInfo.mc_speedBar.gotoAndStop(1);
         }
         if(!this.showMcSpeedBar)
         {
            teamInfo.removeChild(teamInfo.mc_speedBar);
         }
         teamInfo.mc_progress.btn_in.addEventListener("click",onRankIn);
         teamInfo.mc_progress.btn_out.addEventListener("click",onRankout);
         teamInfo.mc_leaveByTeam1.visible = false;
         teamInfo.mc_failByMe1.visible = false;
         teamInfo.mc_failByTeam1.visible = false;
         teamInfo.mc_abnormal.visible = false;
         if(showMcProgress)
         {
            createTxt(teamInfo.mc_progress.mc.txt_win1);
            createTxt(teamInfo.mc_progress.mc.txt_win0);
            createTxt(teamInfo.mc_progress.mc.txt_fail0);
            createTxt(teamInfo.mc_progress.mc.txt_limit);
         }
         if(showMcRank)
         {
            _loc5_ = [16777113,13395711,3381759];
            _loc6_ = 40;
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length)
            {
               createRankTxt(teamInfo.mc_rank.mc,_loc5_[_loc8_],_loc6_);
               _loc6_ += 22;
               _loc8_++;
            }
         }
         updateInfo1();
         updateInfo();
      }
      
      private function updateInfo1(param1:Object = null) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:MovieClip = null;
         var _loc4_:int = 0;
         if(!this.teamInfo)
         {
            return;
         }
         _loc5_ = 0;
         while(_loc5_ < _teams.length)
         {
            _loc3_ = _teams[_loc5_].p1;
            _loc2_ = teamInfo["mc_r" + (_loc5_ + 1)];
            _loc2_.txt_lv.text = _loc3_.level;
            _loc4_ = ManModelManager.getIns().getRoleIconFrame(_loc3_.charID);
            _loc2_.head.gotoAndStop(_loc4_);
            _loc2_.mc_hpBar.visible = this.showMcHpBar;
            _loc5_++;
         }
      }
      
      private function updateInfo(param1:Object = null) : void
      {
         var _loc11_:String = null;
         var _loc2_:Item = null;
         var _loc9_:int = 0;
         var _loc8_:String = null;
         var _loc5_:int = 0;
         _loc5_ = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Object = null;
         var _loc10_:MovieClip = null;
         var _loc13_:Array = null;
         _loc5_ = 0;
         _loc4_ = 0;
         var _loc6_:int = 0;
         var _loc14_:int = 0;
         var _loc12_:Object = null;
         if(!this.teamInfo)
         {
            return;
         }
         if(param1 && param1.show)
         {
            this.teamInfo[param1.show].gotoAndPlay(2);
            if(param1.show == "mc_finishByTeam1")
            {
               _loc11_ = "洪荒锁链石";
               _loc2_ = BattleMap.Ins.map.getEntityByName(_loc11_) as Item;
               if(_loc2_)
               {
                  _loc9_ = int(TeamHorseModelManager.getIns().getProgress()[0]);
                  SimpleTextLog.getIns().log("updateInfo TeamHorseModelManager.getIns().getProgress=" + TeamHorseModelManager.getIns().getProgress());
                  _loc8_ = "open" + _loc9_;
                  _loc2_.ToPlay(_loc8_);
               }
            }
            else if(param1.show == "mc_leaveByTeam1" || param1.show == "mc_failByTeam1" || param1.show == "mc_failByMe1")
            {
               this.teamInfo[param1.show].gotoAndPlay(1);
               this.teamInfo[param1.show].mc_limit.gotoAndStop(param1.limit + 1);
               this.teamInfo[param1.show].visible = true;
               if(param1.show == "mc_leaveByTeam1")
               {
                  this.teamInfo[param1.show].mc_num.gotoAndStop(param1.num + 1);
               }
            }
         }
         if(param1 && param1.hide)
         {
            this.teamInfo[param1.hide].gotoAndStop(1);
         }
         teamInfo.mc_myKey;
         _loc13_ = TeamHorseModelManager.getIns().getWinData(NaN).old;
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            teamInfo.mc_myKey["mc_key" + _loc5_].gotoAndStop(1);
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc13_.length)
         {
            _loc4_ = 1;
            if(_loc13_[_loc5_].win == 0)
            {
               _loc4_ = 2;
            }
            if(_loc13_[_loc5_].win == 1)
            {
               _loc4_ = 3;
            }
            teamInfo.mc_myKey["mc_key" + _loc5_].gotoAndStop(_loc4_);
            _loc5_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _teams.length)
         {
            _loc3_ = _teams[_loc7_].p1;
            _loc10_ = teamInfo["mc_r" + (_loc7_ + 1)];
            _loc10_.mc_online.visible = _teams[_loc7_].onLine;
            _loc10_.mc_offline.visible = !_teams[_loc7_].onLine;
            _loc13_ = TeamHorseModelManager.getIns().getWinData(_teams[_loc7_].playerId).old;
            _loc5_ = 0;
            while(_loc5_ < _loc13_.length)
            {
               _loc4_ = 1;
               if(_loc13_[_loc5_].win == 0)
               {
                  _loc4_ = 2;
               }
               if(_loc13_[_loc5_].win == 1)
               {
                  _loc4_ = 3;
               }
               _loc10_["mc_key" + _loc5_].gotoAndStop(_loc4_);
               _loc5_++;
            }
            _loc6_ = int(_loc13_.length);
            while(_loc6_ < TeamHorseModelManager.getIns().getTotalStages().length)
            {
               _loc10_["mc_key" + _loc6_].gotoAndStop(1);
               _loc6_++;
            }
            if(!this.showMcKey)
            {
               _loc14_ = 0;
               while(_loc14_ < 3)
               {
                  _loc10_["mc_key" + _loc14_].visible = false;
                  _loc14_++;
               }
            }
            _loc7_++;
         }
         if(showMcProgress)
         {
            _loc12_ = TeamHorseModelManager.getIns().getProgress();
            teamInfo.mc_progress.mc.txt_win1.text = _loc12_[0] + "/" + _loc12_[2];
            teamInfo.mc_progress.mc.txt_win0.text = TeamHorseModelManager.getIns().getFightLimit();
            teamInfo.mc_progress.mc.txt_fail0.text = _loc12_[1];
            teamInfo.mc_progress.mc.txt_limit.text = _loc12_[0] + TeamHorseModelManager.getIns().getFightLimit() + _loc12_[1] - 5;
         }
      }
      
      private function createTxt(param1:TextField) : void
      {
         var _loc3_:TextField = new TextField();
         _loc3_.cacheAsBitmap = true;
         _loc3_.selectable = false;
         _loc3_.mouseEnabled = false;
         _loc3_.embedFonts = true;
         var _loc2_:TextFormat = param1.defaultTextFormat;
         var _loc4_:TextFormat = new TextFormat();
         _loc4_.font = "FZCuYuan-M03S";
         _loc4_.size = _loc2_.size;
         _loc4_.color = _loc2_.color;
         _loc4_.align = _loc2_.align;
         _loc3_.defaultTextFormat = _loc4_;
         _loc3_.filters = param1.filters;
         param1.parent.addChild(_loc3_);
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         _loc3_.width = param1.width;
         param1.parent[param1.name] = _loc3_;
         param1.parent.removeChild(param1);
      }
      
      private function createRankTxt(param1:MovieClip, param2:uint, param3:int) : void
      {
         var _loc7_:Sprite = new Sprite();
         _loc7_.y = param3;
         param1.addChild(_loc7_);
         var _loc5_:TextField = new TextField();
         _loc5_.cacheAsBitmap = true;
         _loc5_.selectable = false;
         _loc5_.mouseEnabled = false;
         _loc5_.width = 86;
         _loc5_.embedFonts = true;
         var _loc6_:TextFormat = new TextFormat();
         _loc6_.font = "FZCuYuan-M03S";
         _loc6_.size = 14;
         _loc6_.color = param2;
         _loc5_.defaultTextFormat = _loc6_;
         var _loc4_:GlowFilter = new GlowFilter(0,1,3,3,4);
         _loc5_.filters = [_loc4_];
         _loc7_.addChild(_loc5_);
         if(!param1["items"])
         {
            param1["items"] = [];
         }
         _loc5_.x = 8;
         param1["items"].push(_loc5_);
         _loc5_ = new TextField();
         _loc5_.cacheAsBitmap = true;
         _loc5_.selectable = false;
         _loc5_.mouseEnabled = false;
         _loc5_.autoSize = "left";
         _loc5_.embedFonts = true;
         _loc5_.defaultTextFormat = _loc6_;
         _loc5_.filters = [_loc4_];
         _loc7_.addChild(_loc5_);
         _loc5_.x = 94;
         param1["items"].push(_loc5_);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(!teamInfo)
         {
            return;
         }
         var _loc3_:MovieClip = teamInfo.mc_timeTip.mc_dis;
         if(this.showBossTimeTip)
         {
            _loc3_ = this.teamInfo["mc_boss_timeTip"].mc_dis;
         }
         var _loc2_:String = TimeUtil.FormSecondToTime(Math.round(BattleModelManager.getIns().levelInfo.countDownTime / 1000),"");
         var _loc4_:Array = _loc2_.split("");
         _loc5_ = 0;
         while(_loc5_ < 4)
         {
            _loc3_["m" + _loc5_].gotoAndStop(1);
            _loc5_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_["m" + _loc6_].gotoAndStop(int(_loc4_[_loc6_]) + 1);
            _loc6_++;
         }
      }
      
      private function onRankIn(param1:MouseEvent) : void
      {
         teamInfo.mc_progress.mc.visible = false;
         teamInfo.mc_progress.btn_out.visible = !teamInfo.mc_progress.btn_out.visible;
         teamInfo.mc_progress.btn_in.visible = !teamInfo.mc_progress.btn_in.visible;
      }
      
      private function onRankout(param1:MouseEvent) : void
      {
         teamInfo.mc_progress.mc.visible = true;
         teamInfo.mc_progress.btn_out.visible = !teamInfo.mc_progress.btn_out.visible;
         teamInfo.mc_progress.btn_in.visible = !teamInfo.mc_progress.btn_in.visible;
      }
      
      private function onbossStartTime(param1:Number) : void
      {
         var _loc4_:String = null;
         var _loc3_:MovieClip = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Class = null;
         if(this.showBossTimeTip)
         {
            _loc4_ = TimeUtil.FormSecondToTime(param1 / 1000,"");
            _loc3_ = this.teamInfo["mc_boss_timeTip"];
            if(_loc3_)
            {
               _loc5_ = _loc4_.split("");
               _loc6_ = 0;
               while(_loc6_ < 4)
               {
                  _loc3_.mc_dis["m" + _loc6_].gotoAndStop(1);
                  _loc6_++;
               }
               _loc7_ = 0;
               while(_loc7_ < _loc5_.length)
               {
                  _loc3_.mc_dis["m" + _loc7_].gotoAndStop(int(_loc5_[_loc7_]) + 1);
                  _loc7_++;
               }
            }
         }
         if(param1 <= 4000 && !this.mcBossReadyGo)
         {
            _loc2_ = AssetManager.getIns().getClass("teamhorseMission","readygo");
            this.mcBossReadyGo = new AnimationMovieclip(_loc2_,false);
            this.addChild(this.mcBossReadyGo.mc);
            this.mcBossReadyGo.mc.x = 940 / 2;
            this.mcBossReadyGo.mc.y = 590 / 2;
         }
      }
      
      private function onbossStart() : void
      {
         BattleModelManager.getIns().levelInfo.countDownTime = TeamHorseModelManager.getIns().bossCurrTime;
         teamInfo.mc_boss_timeTip.mc_stats.gotoAndStop(2);
      }
      
      private function onshowFragment(param1:int) : void
      {
         teamInfo.mc_showFragment.gotoAndStop(param1 + 1);
      }
      
      private function onTeamHorseBossFail(param1:Object) : void
      {
         this.onTeamHorseFail(param1);
         gameOverMc.mc_no6.visible = false;
      }
      
      private function onTeamHorseFail(param1:Object) : void
      {
         var _loc2_:Class = AssetManager.getIns().getClass("teamhorseMission","gameFail");
         gameOverMc = new _loc2_();
         this.addChild(gameOverMc);
         gameOverMc.btn_fhdt.addEventListener("click",onbtn_fhdtFail);
         this.calScore(param1);
      }
      
      private function onTeamHorseBossHP(param1:Object) : void
      {
         var _loc8_:Object = null;
         var _loc2_:Array = null;
         var _loc11_:Object = null;
         var _loc7_:Array = null;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:TextField = null;
         var _loc3_:TextField = null;
         if(showMcRank)
         {
            _loc2_ = teamInfo.mc_rank.mc["items"];
            _loc11_ = param1.pos;
            _loc7_ = [];
            for(var _loc6_:String in _loc11_)
            {
               _loc7_[int(_loc6_)] = {
                  "hurt":_loc11_[_loc6_].hurt,
                  "hurtPercent":_loc11_[_loc6_].percent || 0,
                  "name":TeamHorseModelManager.getIns().getPlayerNameByIndx(int(_loc6_))
               };
               if(_loc6_ == TeamHorseModelManager.getIns().posKey)
               {
                  _loc8_ = _loc7_[int(_loc6_)];
               }
            }
            _loc12_ = _loc7_.length - 1;
            while(_loc12_ >= 0)
            {
               if(_loc7_[_loc12_].name == null)
               {
                  _loc7_.splice(_loc12_,1);
               }
               _loc12_--;
            }
            _loc7_.sortOn("hurtPercent",0x10 | 2);
            _loc9_ = 0;
            _loc10_ = 0;
            while(_loc10_ < _loc7_.length)
            {
               _loc5_ = _loc7_[_loc10_];
               _loc4_ = _loc2_[_loc9_];
               _loc3_ = _loc2_[_loc9_ + 1];
               _loc4_.text = _loc10_ + 1 + "." + Unify.getSimpleString(_loc5_.name,4);
               _loc3_.text = "伤害" + _loc5_.hurt + "(" + _loc5_.hurtPercent + "%)";
               _loc9_ += 2;
               _loc10_++;
            }
            teamInfo.mc_rank.mc.t_me.text = "你对BOSS造成" + _loc8_.hurt + "(" + _loc8_.hurtPercent + "%)的伤害";
         }
      }
      
      private function onbtn_fhdtFail(param1:MouseEvent) : void
      {
         TeamHorseModelManager.getIns().Clear();
         ApplicationFacade.getInstance().sendNotification("cmdGoToTown");
      }
      
      private function onbtn_fhdt(param1:MouseEvent) : void
      {
         TeamHorseModelManager.getIns().exitRoom();
         TeamHorseModelManager.getIns().Clear();
         ApplicationFacade.getInstance().sendNotification("cmdGoToTown");
      }
      
      private function onShowWin(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:Class = AssetManager.getIns().getClass("teamhorseMission","gameWin");
         gameOverMc = new _loc2_();
         this.addChild(gameOverMc);
         gameOverMc.btn_get.addEventListener("click",onbtn_get);
         gameOverMc.btn_bb.addEventListener("click",onbtn_bb);
         gameOverMc.btn_bb.visible = false;
         gameOverMc.btn_fhdt.addEventListener("click",onbtn_fhdt);
         var _loc8_:TeamHorseVo = Unify.vo(param1.id,"TeamHorse.xml");
         var _loc4_:HBox = new HBox(gameOverMc.mc_showProp);
         var _loc6_:Array = _loc8_.showPropId.split(";");
         var _loc5_:Array = _loc8_.showPropNum.split(";");
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc3_ = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
            _loc3_.addEvent();
            _loc3_.newAddEventListener("mouseOver",onMousePropHandler);
            _loc3_.addProp(new Prop(_loc6_[_loc7_]));
            _loc3_.addFenShu(_loc5_[_loc7_]);
            _loc4_.addChild(_loc3_);
            _loc7_++;
         }
         this.calScore(param1);
         this.updateReward();
      }
      
      private function updateReward() : void
      {
         var _loc1_:int = CreateTeamManager.getIns().helpVo.weekRewardNum - EveryWeekManager.getIns().createTeamRewardCount;
         gameOverMc.txt_remain.text = String(_loc1_);
         gameOverMc.btn_buy.visible = !_loc1_;
         gameOverMc.btn_buy.addEventListener("click",onbtn_buy);
      }
      
      private function onbtn_buy(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var self:TeamInfoView = this;
         CreateComponent.createWarnBar("确定花费" + CreateTeamManager.getIns().helpVo.ticket + "点券购买奖励次数吗？",0,false).backFunction = function():void
         {
            TeamHorseModelManager.getIns().buyCount(self.onBuyComplete);
         };
      }
      
      private function onBuyComplete() : void
      {
         this.updateReward();
      }
      
      private function calScore(param1:Object) : void
      {
         var hpMax:Number;
         var posda:Object;
         var ar:Array;
         var ind:String;
         var old:Array;
         var t:int;
         var i2:int;
         var score1:int;
         var score2:int;
         var i:int;
         var j:int;
         var mc:MovieClip;
         var da:Object;
         var k:int;
         var k1:int;
         var res:Object = param1;
         if(!res)
         {
            return;
         }
         hpMax = TeamHorseModelManager.getIns().getBossHpMax();
         posda = res.pos;
         ar = [];
         for(ind in posda)
         {
            old = posda[ind].old;
            t = 0;
            i2 = 0;
            while(i2 < old.length)
            {
               if(old[i2].win == 1)
               {
                  t = t + 1;
               }
               i2 = i2 + 1;
            }
            score1 = 200 * t;
            score2 = Math.round(1800 * posda[ind].percent / 100);
            ar[int(ind)] = {
               "hurt":posda[ind].hurt,
               "hurtPercent":TeamHorseModelManager.getPercent(posda[ind].hurt / hpMax),
               "score":score1 + score2,
               "old":old,
               "onLine":TeamHorseModelManager.getIns().getPlayerOnlineByIndx(int(ind)),
               "name":TeamHorseModelManager.getIns().getPlayerNameByIndx(int(ind)),
               "uid":TeamHorseModelManager.getIns().getPlayerUIDByIndx(int(ind))
            };
         }
         i = ar.length - 1;
         while(i >= 0)
         {
            if(ar[i].name == null)
            {
               ar.splice(i,1);
            }
            i = i - 1;
         }
         ar.sortOn("score",0x10 | 2);
         j = 0;
         while(j < 3)
         {
            mc = gameOverMc["mc_r" + j];
            da = ar[j];
            if(!da)
            {
               mc.visible = false;
            }
            else
            {
               mc["mc_icon"].gotoAndStop(j + 1);
               createTxt(mc.txt_name);
               mc.txt_name.text = Unify.getSimpleString(da.name,6);
               mc.txt_damage.text = da.hurtPercent + "%";
               k = 0;
               while(k < da.old.length)
               {
                  mc["mc_key" + k].gotoAndStop(da.old[k].win + 2);
                  k = k + 1;
               }
               k1 = 0;
               while(k1 < 3)
               {
                  if(mc["mc_key" + k1].currentFrame == 1 && !da.onLine)
                  {
                     mc["mc_key" + k1].visible = false;
                  }
                  k1 = k1 + 1;
               }
               mc.txt_score.text = da.score;
               mc.alpha = 0;
               mc.mc_offline.visible = !da.onLine;
               mc.txt_name.mouseEnabled = true;
               mc.txt_name.doubleClickEnabled = true;
               mc.txt_name.name = String(da.uid);
               mc.txt_name.addEventListener("doubleClick",function(param1:MouseEvent):void
               {
                  Unify.copyString(param1.currentTarget.name);
               });
            }
            setTimeout(showmcr,j * 500,mc);
            j = j + 1;
         }
      }
      
      private function showmcr(param1:MovieClip) : void
      {
         param1.alpha = 1;
      }
      
      private function onbtn_bb(param1:MouseEvent) : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_BACKPACK");
      }
      
      private function onbtn_get(param1:MouseEvent) : void
      {
         WaitLayer.Show();
         TeamHorseModelManager.getIns().getTeamHorseBossReward(this.ongetTeamHorseBossReward);
      }
      
      private function ongetTeamHorseBossReward(param1:*) : void
      {
         WaitLayer.Remove();
         SimpleTextLog.getIns().log("ongetTeamHorseBossReward",JSON.stringify(param1));
         if(param1.code == 200)
         {
            gameOverMc.btn_get.filters = [Filters.grayFilter];
            gameOverMc.btn_get.enabled = false;
            gameOverMc.btn_get.removeEventListener("click",onbtn_get);
         }
         ApplicationFacade.getInstance().sendNotification("CMD_GET_REWARD",param1);
         EveryWeekManager.getIns().initData(param1);
         this.updateReward();
      }
      
      private function onPingAwaitRoom(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc2_:MovieClip = null;
         _loc3_ = null;
         _loc2_ = null;
         if(!this.teamInfo)
         {
            return;
         }
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _teams.length)
         {
            _loc3_ = _teams[_loc4_];
            _loc2_ = teamInfo["mc_r" + (_loc4_ + 1)];
            if(_loc3_.hasOwnProperty("onLine") && _loc3_.onLine == false)
            {
               PingRoomCmd.setWeb(_loc2_.mc_ping,null);
            }
            _loc4_++;
         }
         if(TeamHorseModelManager.getIns().isMe(param1.uid))
         {
            PingRoomCmd.setWeb(teamInfo.mc_myKey.mc_ping,param1);
            return;
         }
         _loc4_ = 0;
         while(_loc4_ < _teams.length)
         {
            _loc3_ = _teams[_loc4_];
            _loc2_ = teamInfo["mc_r" + (_loc4_ + 1)];
            if(_loc3_.uid == param1.uid)
            {
               PingRoomCmd.setWeb(_loc2_.mc_ping,param1);
            }
            _loc4_++;
         }
      }
      
      protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
         }
      }
      
      override public function destroy() : void
      {
         if(gameOverMc && gameOverMc.parent && gameOverMc.parent.contains(gameOverMc))
         {
            gameOverMc.parent.removeChild(gameOverMc);
         }
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         EventManager.off("updateTeamInfo",this.updateInfo);
         EventManager.off("onTeamHorseBossHP",this.onTeamHorseBossHP);
         EventManager.off("onTeamHorseFail",this.onTeamHorseFail);
         EventManager.off("onTeamHorseBossFail",this.onTeamHorseBossFail);
         EventManager.off("onShowWin",this.onShowWin);
         EventManager.off("onPingAwaitRoom",this.onPingAwaitRoom);
         EventManager.off("bossStartTime",this.onbossStartTime);
         EventManager.off("bossStart",this.onbossStart);
         EventManager.off("showFragment",this.onshowFragment);
         EventManager.off("hideWaveProgress",this.onhideWaveProgress);
         EventManager.off("updateWaveProgress",this.onupdateWaveProgress);
         EventManager.off("onTeamHorseTeamHp",this.onTeamHorseTeamHp);
         EventManager.off("onFightAbnormal",this.onFightAbnormal);
         EventManager.off("onPickAddSpeed",this.onPickAddSpeed);
         super.destroy();
      }
      
      private function onhideWaveProgress() : void
      {
         if(teamInfo)
         {
            teamInfo.mc_waveProgress.visible = false;
         }
      }
      
      private function onupdateWaveProgress(param1:Object) : void
      {
         if(!teamInfo)
         {
            return;
         }
         var _loc2_:MovieClip = teamInfo.mc_waveProgress;
         _loc2_.mcmask.scaleX = 1 - param1.per;
         _loc2_.mcbar.x = -127 + 300 * _loc2_.mcmask.scaleX;
         if(_loc2_.txt_wave.text != "第" + param1.wave + "波")
         {
            _loc2_.txt_wave.text = "第" + param1.wave + "波";
         }
      }
      
      private function onShowMan(param1:MouseEvent) : void
      {
         teamInfo.mc_boss_timeTip.btn_hide.visible = true;
         teamInfo.mc_boss_timeTip.btn_show.visible = false;
         EventManager.emit("showMan",true);
      }
      
      private function onHideMan(param1:MouseEvent) : void
      {
         teamInfo.mc_boss_timeTip.btn_hide.visible = false;
         teamInfo.mc_boss_timeTip.btn_show.visible = true;
         EventManager.emit("showMan",false);
      }
      
      private function onTeamHorseTeamHp(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:MovieClip = null;
         var _loc2_:Number = NaN;
         if(this.showMcHpBar)
         {
            _loc5_ = 0;
            while(_loc5_ < _teams.length)
            {
               _loc4_ = _teams[_loc5_].p1;
               _loc3_ = teamInfo["mc_r" + (_loc5_ + 1)];
               if(_teams[_loc5_].onLine == false)
               {
                  _loc3_.mc_hpBar.mc_mask.scaleX = 0;
                  _loc3_.mc_hpBar.txt_hp.text = "0";
               }
               else if(param1.playerId == _teams[_loc5_].playerId)
               {
                  _loc2_ = param1.hp / param1.hpMax;
                  if(_loc2_ < 0)
                  {
                     _loc2_ = 0;
                  }
                  if(_loc2_ > 1)
                  {
                     _loc2_ = 1;
                  }
                  _loc3_.mc_hpBar.mc_mask.scaleX = _loc2_;
                  _loc3_.mc_hpBar.txt_hp.text = param1.hp + "";
               }
               _loc5_++;
            }
         }
      }
      
      private function onjihuobtn_showtip(param1:MouseEvent) : void
      {
         var _loc2_:Class = null;
         var _loc3_:LevelConfigVO = BattleModelManager.getIns().levelInfo;
         if(_loc3_ && _loc3_.paramObjc && _loc3_.paramObjc.showJiHuoTip)
         {
            _loc2_ = AssetManager.getIns().getClass("teamhorseMission",_loc3_.paramObjc.showJiHuoTip);
            tip = new _loc2_();
            this.addChild(tip);
            tip.x = 940 / 2;
            tip.y = 590 / 2;
            tip.btnClose.addEventListener("click",ontipbtnClose);
         }
      }
      
      private function ontipbtnClose(param1:MouseEvent) : void
      {
         if(tip && tip.parent && tip.parent.contains(tip))
         {
            tip.parent.removeChild(tip);
         }
         tip = null;
      }
      
      private function onFightAbnormal() : void
      {
         teamInfo.mc_abnormal.gotoAndPlay(1);
         teamInfo.mc_abnormal.visible = true;
      }
   }
}

