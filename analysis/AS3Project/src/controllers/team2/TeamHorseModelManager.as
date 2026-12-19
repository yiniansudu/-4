package controllers.team2
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Singleton;
   import com.ywxgame.models.manager.EventManager;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.ClickRoleHead;
   import models.managers.EveryWeekManager;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import modules.createTeam.controller.PingRoomCmd;
   import modules.createTeam.model.CreateTeamProxy;
   import modules.utils.CreateComponent;
   import viewers.PreloadMediator;
   import viewers.container.BattleMap;
   
   public class TeamHorseModelManager extends Singleton implements IAnimatable
   {
      
      public static var ServerTime:Number;
      
      public static const PingTime:Number = 5000;
      
      public static const HpTime:Number = 2000;
      
      public static var WaitBossTime:Number = 30000;
      
      private var _isPlaying:Boolean = false;
      
      private var roomId:String;
      
      public var dungeonId:Number;
      
      private var callBack:Function;
      
      private var _isWait:Boolean;
      
      private var teamHorseData:Object;
      
      private var seating:Array;
      
      private var _posKey:String;
      
      private var _currEnterNum:int;
      
      private var _players:Array = [];
      
      private var _teams:Array;
      
      private var meUservo:UserVO;
      
      private var _bossData:Object;
      
      private var _totalTime:Object;
      
      private var seatingSource:Array;
      
      private var _Reward:Object;
      
      private var _waitToNextStage:int;
      
      private var _pingTime:Number = 0;
      
      private var _waitBossStartTime:Number;
      
      private var _waitBossTime:Number;
      
      private var _bossOut:Boolean;
      
      private var _bossCurrTime:int;
      
      private var _bossAllTime:Number;
      
      private var _isOver:Boolean;
      
      private var _isPause:Boolean;
      
      private var _watiBossLoading:int;
      
      private var _isWaitOtherFinish:Boolean;
      
      private var _teamsUvos:Array = [];
      
      private var _finishStageIds:Array = [];
      
      private var _waitBossWinTime:int;
      
      private var _kickOut:Boolean;
      
      private var _hpTime:int;
      
      private var _isWin:Boolean;
      
      private var buyCountCb:Function;
      
      public function TeamHorseModelManager()
      {
         super();
      }
      
      public static function getIns() : TeamHorseModelManager
      {
         return Singleton.getIns(TeamHorseModelManager);
      }
      
      public static function getPercent(param1:Number) : Number
      {
         var _loc2_:Number = Math.round(param1 * 1000000) / 1000000 * 100;
         return Math.round(_loc2_ * 100) / 100;
      }
      
      public function get isOver() : Boolean
      {
         return _isOver;
      }
      
      public function get teamsUvos() : Array
      {
         return _teamsUvos;
      }
      
      public function get posKey() : String
      {
         return _posKey;
      }
      
      public function get bossCurrTime() : int
      {
         return _bossCurrTime;
      }
      
      public function get bossOut() : Boolean
      {
         return _bossOut;
      }
      
      public function get Reward() : Object
      {
         return _Reward;
      }
      
      public function get bossData() : Object
      {
         return _bossData || {
            "bossId":3757,
            "hp":99999
         };
      }
      
      public function get totalTime() : Object
      {
         return _totalTime;
      }
      
      public function get waitBossTime() : Number
      {
         return _waitBossTime;
      }
      
      public function get isPlaying() : Boolean
      {
         return _isPlaying;
      }
      
      public function Start(param1:String) : void
      {
         this.roomId = param1;
         this._currEnterNum = 0;
         this._players = [];
         _pingTime = 0;
         _hpTime = 0;
         this._bossOut = false;
         this.meUservo = null;
         _isOver = false;
         this.teamHorseData = null;
         this.seating = null;
         this.seatingSource = null;
         this._bossData = null;
         this._teams = null;
         _isWaitOtherFinish = false;
         _teamsUvos = [];
         _finishStageIds.length = 0;
         _waitToNextStage = 0;
         this._kickOut = false;
         this._isWin = false;
         this.begin();
         this.showChat();
         PreloadMediator(ApplicationFacade.getInstance().retrieveMediator("PreloadMediator")).show();
         EventManager.off("onServerClose",this.onServerClose);
         EventManager.on("onServerClose",this.onServerClose);
      }
      
      private function onServerClose() : void
      {
         this._kickOut = true;
      }
      
      public function Clear() : void
      {
         this.roomId = null;
         ApplicationFacade.getInstance().removeCommand("CMD_PING_ROOM");
         this._isPlaying = false;
         this._isWait = false;
         this._bossOut = false;
         this.meUservo = null;
         _isOver = false;
         this._waitBossTime = NaN;
         this.teamHorseData = null;
         this.seating = null;
         this.seatingSource = null;
         this._teams = null;
         this._bossData = null;
         _isWaitOtherFinish = false;
         _finishStageIds.length = 0;
         _waitToNextStage = 0;
         _teamsUvos = [];
         EventManager.off("onServerClose",this.onServerClose);
         this._kickOut = false;
         this._isWin = false;
      }
      
      private function begin() : void
      {
         if(_bossData)
         {
            return;
         }
         var _loc3_:String = "scene.teamHandler.beginTeamHorseDungeon";
         var _loc1_:Object = {"roomId":this.roomId};
         var _loc2_:RequestVO = new RequestVO(_loc3_,_loc1_,onbeginTeamHorseDungeon);
         _loc2_.allwayCallBack = onbeginTeamHorseDungeon;
         sendNotification(_loc2_);
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
      }
      
      private function onbeginTeamHorseDungeon(param1:*) : void
      {
         var _loc5_:UserVO = null;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         ApplicationFacade.getInstance().removeMediator("BattleMapMediator");
         log("onbeginTeamHorseDungeon",param1);
         if(param1 && param1.code == 200)
         {
            _isPause = false;
            _isPlaying = true;
            setTime(param1.time);
            this._currEnterNum++;
            if(this._players.length == 0)
            {
               this._players = param1.room.players;
            }
            this.teamHorseData = param1.room.data.teamHorseData;
            _loc4_ = 0;
            while(_loc4_ < param1.room.players.length)
            {
               _loc2_ = param1.room.players[_loc4_];
               if(_loc2_ && _loc2_.playerId == UserModelManager.getIns().getCurretPlayerInfo().userId)
               {
                  _loc5_ = BattleModelManager.getIns().initTeamHorseUser(_loc2_.player,1,_loc2_.player.p1,1);
                  if(!meUservo)
                  {
                     meUservo = _loc5_;
                  }
               }
               _loc4_++;
            }
            this.seating = param1.room.seating;
            if(!this.seatingSource)
            {
               this.seatingSource = param1.room.seating;
            }
            _loc3_ = 0;
            while(_loc3_ < seating.length)
            {
               if(seating[_loc3_] == UserModelManager.getIns().getCurretPlayerInfo().userId)
               {
                  this._posKey = _loc3_ + "";
               }
               _loc3_++;
            }
            this._totalTime = 60;
            this._pingTime = 5000;
            this._hpTime = 2000;
            this.dungeonId = param1.dungeonId;
            resSetUserVo(this.meUservo);
            new TeamHorseLoading(dungeonId,new <UserVO>[this.meUservo]);
         }
      }
      
      private function resSetUserVo(param1:UserVO) : void
      {
         var _loc4_:int = 0;
         var _loc3_:UserVO = null;
         param1.onStart();
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(this.dungeonId);
         if(_loc2_.closeSkill && _loc2_.closeSkill.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.closeSkill.length)
            {
               _loc3_ = param1.getRootUservo();
               if(_loc3_ && int(_loc2_.closeSkill[_loc4_]) == 1)
               {
                  _loc3_.configVo.skills["effect" + (_loc4_ + 1)].closed = true;
                  if(_loc3_.children)
                  {
                     _loc3_.children.configVo.skills["effect" + (_loc4_ + 1)].closed = true;
                  }
               }
               _loc3_ = param1.children;
               if(_loc3_ && int(_loc2_.closeSkill[_loc4_]) == 1)
               {
                  _loc3_.configVo.skills["effect" + (_loc4_ + 1)].closed = true;
                  if(_loc3_.children)
                  {
                     _loc3_.children.configVo.skills["effect" + (_loc4_ + 1)].closed = true;
                  }
               }
               _loc4_++;
            }
         }
      }
      
      public function EndStage(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(_finishStageIds.indexOf(this.dungeonId) > -1)
         {
            return;
         }
         if(this._isWait)
         {
            return;
         }
         if(this._bossData)
         {
            return;
         }
         this._isWait = true;
         this.callBack = param1.callBack;
         var _loc4_:int = int(param1.result || 0);
         var _loc6_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(this.dungeonId);
         if(_loc6_.paramObjc && _loc6_.completeTime > 0 && _loc4_ == 1)
         {
            _loc2_ = int(_loc6_.paramObjc.countDownTime);
            if(_loc2_ - _loc6_.countDownTime <= _loc6_.completeTime)
            {
               _loc4_ = 0;
               SimpleTextLog.getIns().log("ctime=" + (_loc2_ - _loc6_.countDownTime),_loc6_.completeTime);
               EventManager.emit("onFightAbnormal");
            }
         }
         var _loc7_:String = "scene.teamHandler.endTeamHorseDungeon";
         var _loc3_:Object = {
            "roomId":this.roomId,
            "dungeonId":dungeonId,
            "win":_loc4_
         };
         var _loc5_:RequestVO = new RequestVO(_loc7_,_loc3_,onendTeamHorseDungeon);
         _loc5_.allwayCallBack = onendTeamHorseDungeon;
         sendNotification(_loc5_);
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
         _finishStageIds.push(this.dungeonId);
      }
      
      private function onendTeamHorseDungeon(param1:Object) : void
      {
         this._isWait = false;
         log("onendTeamHorseDungeon",param1);
         if(param1 && param1.code == 200)
         {
         }
      }
      
      private function onendTeamHorseDungeonHander(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(isMe(param1.playerId) && this._currEnterNum >= this.getTotalStages().length)
         {
            if(!this._bossData)
            {
               EventManager.emit("updateTeamInfo",{"show":"mc_waitOtherFinish"});
            }
            _isWaitOtherFinish = true;
            return;
         }
         var _loc4_:Array = this.getProgress();
         var _loc3_:int = _loc4_[0] + this.getFightLimit();
         log("this.getProgress()",_loc4_);
         log("this.getFightLimit()",this.getFightLimit());
         if(_loc3_ < _loc4_[2])
         {
            log("没有挑战次数",_loc3_);
            return;
         }
         if(_loc4_[0] >= _loc4_[2])
         {
            log("成功次数够了",{});
            return;
         }
         if(isMe(param1.playerId))
         {
            this._waitToNextStage = 3000;
            if(param1.win == 1)
            {
               EventManager.emit("updateTeamInfo",{"show":"mc_finishByMe1"});
            }
            else
            {
               _loc2_ = this.calNoTiaoZhanNum();
               EventManager.emit("updateTeamInfo",{
                  "show":"mc_failByMe1",
                  "limit":_loc2_
               });
            }
         }
      }
      
      public function attackTeamHorseBoss(param1:Number, param2:Boolean = false) : void
      {
         var _loc4_:int = 0;
         if(param2 && isNaN(param1))
         {
            _loc4_ = this.bossData.hp / 10;
            if(_loc4_ < 1000000)
            {
               _loc4_ = 1000000;
            }
            param1 = _loc4_;
         }
         param1 = int(param1);
         var _loc6_:String = "scene.teamHandler.attackTeamHorseBoss";
         var _loc3_:Object = {
            "roomId":this.roomId,
            "hurt":param1
         };
         var _loc5_:RequestVO = new RequestVO(_loc6_,_loc3_,onattackTeamHorseBoss);
         _loc5_.allwayCallBack = onattackTeamHorseBoss;
         sendNotification(_loc5_);
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
      }
      
      private function onattackTeamHorseBoss(param1:*) : void
      {
         log("onattackTeamHorseBoss",param1);
      }
      
      public function onTeamHorseDungeonFinish(param1:Object) : void
      {
         var _loc2_:int = 0;
         log("onTeamHorseDungeonFinish",param1);
         this.teamHorseData = param1.teamHorseData;
         this.onendTeamHorseDungeonHander(param1);
         if(param1.win == 1 && !isMe(param1.playerId))
         {
            EventManager.emit("updateTeamInfo",{"show":"mc_finishByTeam1"});
         }
         if(param1.win == 0 && !isMe(param1.playerId))
         {
            _loc2_ = this.calNoTiaoZhanNum();
            EventManager.emit("updateTeamInfo",{
               "show":"mc_failByTeam1",
               "limit":_loc2_
            });
         }
         else
         {
            EventManager.emit("updateTeamInfo");
         }
      }
      
      public function onTeamHorseFail(param1:Object) : void
      {
         log("onTeamHorseFail",param1);
         this._isOver = true;
         EventManager.emit("onTeamHorseFail",param1);
         this.closeChat();
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().pause();
         }
         this.exitRoom();
      }
      
      public function onTeamHorseBossFail(param1:Object) : void
      {
         log("onTeamHorseBossFail",param1);
         if(this._isOver)
         {
            return;
         }
         this._isOver = true;
         EventManager.emit("onTeamHorseBossFail",param1);
         this.closeChat();
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().pause();
         }
         this.exitRoom();
      }
      
      public function onTeamHorseBossBegin(param1:Object) : void
      {
         log("onTeamHorseBossBegin",param1);
         _isWaitOtherFinish = false;
         _isPause = false;
         this._bossData = param1;
         this.dungeonId = param1.dungeonId;
         this.meUservo.onStart();
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1.dungeonId);
         var _loc3_:Object = JSON.parse(_loc2_.param);
         this._bossCurrTime = _loc3_.countDownTime;
         this._bossAllTime = this._bossCurrTime;
         resSetUserVo(this.meUservo);
         this.meUservo.getRootUservo().isPKBoss = true;
         this.meUservo.getRootUservo().children.isPKBoss = true;
         EventManager.emit("updateTeamInfo",{"hide":"mc_waitOtherFinish"});
         EventManager.emit("updateTeamInfo",{"show":"mc_finishAll"});
         this._waitBossStartTime = param1.time;
         setTime(param1.time);
         WaitBossTime = param1.bossReadyTime || WaitBossTime;
         this._waitBossTime = WaitBossTime;
         this._watiBossLoading = 3000;
      }
      
      public function onTeamHorseBossHP(param1:Object) : void
      {
         log("onTeamHorseBossHP",param1);
         for(var _loc2_:String in param1)
         {
            this._bossData[_loc2_] = param1[_loc2_];
         }
         if(param1.hasOwnProperty("time"))
         {
            setTime(param1.time);
         }
         if(this.teamHorseData)
         {
            if(param1.pos)
            {
               this.teamHorseData.pos = param1.pos;
            }
         }
         EventManager.emit("onTeamHorseBossHP",param1);
      }
      
      public function onTeamHorseBossSuccess(param1:Object) : void
      {
         log("onTeamHorseBossSuccess",param1);
         if(this._isWin)
         {
            return;
         }
         this._isWin = true;
         param1.hp = 0;
         this._Reward = param1;
         EventManager.emit("onTeamHorseBossHP",param1);
         if(BattleMap.Ins)
         {
            BattleMap.Ins.stopStep();
         }
         this._waitBossWinTime = 1600;
         this.closeChat();
      }
      
      public function getTeamHorseBossReward(param1:Function) : void
      {
         var _loc4_:String = "scene.copyHandler.getTeamHorseBossReward";
         var _loc2_:Object = {
            "roomId":this.roomId,
            "token":this._Reward.token,
            "id":this._Reward.id
         };
         var _loc3_:RequestVO = new RequestVO(_loc4_,_loc2_,param1);
         _loc3_.allwayCallBack = param1;
         sendNotification(_loc3_);
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
      }
      
      public function onPlayerLeaveAwaitRoom(param1:Object) : void
      {
         var _loc10_:int = 0;
         var _loc14_:Object = null;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc13_:int = 0;
         var _loc12_:int = 0;
         var _loc11_:Object = null;
         var _loc18_:Object = null;
         var _loc17_:Array = null;
         _loc18_ = null;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         _loc10_ = 0;
         var _loc2_:int = 0;
         log("onPlayerLeaveAwaitRoom",param1);
         if(!this._isPlaying || _isOver)
         {
            return;
         }
         if(param1.roomId == this.roomId)
         {
            _loc10_ = 0;
            while(_loc10_ < this.getTeams().length)
            {
               _loc14_ = this.getTeams()[_loc10_];
               if(_loc14_.playerId == param1.exitPlayerId)
               {
                  _loc14_.onLine = false;
                  _loc14_.dead = true;
               }
               _loc10_++;
            }
         }
         var _loc16_:String = this.seatingSource.indexOf(Number(param1.exitPlayerId)) + "";
         this.teamHorseData = param1.room.data.teamHorseData;
         this.seating = param1.room.seating;
         var _loc5_:int;
         var _loc15_:int = _loc5_ = int(teamHorseData.pos[_loc16_].all.length);
         _loc6_ = 0;
         while(_loc6_ < _loc15_)
         {
            _loc7_ = teamHorseData.pos[_loc16_].old[_loc6_];
            if(_loc7_ && _loc7_.win != -1)
            {
               _loc5_--;
            }
            _loc6_++;
         }
         log("oldNum=" + _loc5_,{});
         EventManager.emit("updateTeamInfo");
         EventManager.emit("onPlayerLeaveAwaitRoom",param1);
         if(!_bossData && !_isOver)
         {
            _loc8_ = 0;
            _loc13_ = 0;
            _loc12_ = 0;
            _loc11_ = this.teamHorseData.pos;
            for(var _loc9_:String in _loc11_)
            {
               if(this.seating[_loc9_] > 0)
               {
                  _loc18_ = _loc11_[_loc9_];
                  _loc17_ = _loc18_.all;
                  _loc12_ += _loc17_.length;
               }
            }
            for(_loc9_ in _loc11_)
            {
               _loc18_ = _loc11_[_loc9_];
               _loc4_ = _loc18_.old;
               _loc3_ = 3;
               _loc10_ = 0;
               while(_loc10_ < _loc4_.length)
               {
                  if(_loc4_[_loc10_].win != -1 && this.seating[_loc9_] > 0)
                  {
                     _loc12_--;
                  }
                  if(_loc4_[_loc10_].win == 1)
                  {
                     _loc8_++;
                  }
                  else if(_loc4_[_loc10_].win == 0)
                  {
                     _loc13_++;
                  }
                  _loc10_++;
               }
            }
            SimpleTextLog.getIns().log("win=" + _loc8_,"noTiaoZhan=" + _loc12_);
            if(_loc8_ + _loc12_ < this.teamHorseData.successMaxCnt)
            {
               this.onTeamHorseFail({"pos":this.teamHorseData.pos});
            }
            else
            {
               _loc2_ = this.calNoTiaoZhanNum();
               EventManager.emit("updateTeamInfo",{
                  "show":"mc_leaveByTeam1",
                  "limit":_loc2_,
                  "num":_loc5_
               });
            }
         }
         else
         {
            this.onPlayerDead(param1);
         }
      }
      
      public function senDamage() : void
      {
         var _loc3_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Object = BattleModelManager.getIns().GetpkBossAttInfo();
         var _loc5_:Boolean = false;
         var _loc2_:int = 0;
         for(var _loc1_:String in _loc4_)
         {
            _loc3_ = _loc4_[_loc1_];
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               if(_loc3_[_loc6_] && _loc3_[_loc6_].hurt == this.bossData.bossId)
               {
                  _loc2_ += _loc3_[_loc6_].damage;
               }
               _loc6_++;
            }
         }
         if(_loc2_ == 0)
         {
            return;
         }
         this.attackTeamHorseBoss(_loc2_,false);
      }
      
      public function getPlayerNameByIndx(param1:int) : String
      {
         var _loc3_:int = 0;
         var _loc2_:Number = Number(this.seatingSource[param1]);
         if(_loc2_ > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < this._players.length)
            {
               if(this._players[_loc3_].playerId == _loc2_)
               {
                  return this._players[_loc3_].player.name;
               }
               _loc3_++;
            }
         }
         return null;
      }
      
      public function getPlayerUIDByIndx(param1:int) : Number
      {
         var _loc2_:Number = Number(this.seatingSource[param1]);
         return _loc2_ || 0;
      }
      
      public function getPlayerOnlineByIndx(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Number = Number(this.seatingSource[param1]);
         if(_loc2_ > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < this._players.length)
            {
               if(this._players[_loc3_].playerId == _loc2_)
               {
                  return this._players[_loc3_].player.onLine;
               }
               _loc3_++;
            }
         }
         return false;
      }
      
      public function getMe() : Array
      {
         if(!this.meUservo)
         {
            return [UserModelManager.getIns().playerUserVo1];
         }
         return [this.meUservo];
      }
      
      public function getTeams() : Array
      {
         var _loc1_:int = 0;
         if(!this._teams)
         {
            this._teams = [];
            _loc1_ = 0;
            while(_loc1_ < this._players.length)
            {
               this._players[_loc1_].player.onLine = true;
               if(isMe(this._players[_loc1_].playerId) == false)
               {
                  this._teams.push(this._players[_loc1_].player);
               }
               _loc1_++;
            }
         }
         return this._teams || [];
      }
      
      public function isMe(param1:*) : Boolean
      {
         return param1 == UserModelManager.getIns().getCurretPlayerInfo().userId;
      }
      
      public function getTotalStages() : Array
      {
         if(!this.teamHorseData)
         {
            return [];
         }
         return this.teamHorseData.pos[this._posKey].all || [];
      }
      
      public function getFightLimit() : int
      {
         var _loc1_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         if(!this.teamHorseData)
         {
            return _loc4_;
         }
         var _loc2_:int = int(this.teamHorseData.userPeerMax);
         for(var _loc3_:String in this.teamHorseData.pos)
         {
            if(this.seating[int(_loc3_)] != 0)
            {
               _loc4_ += _loc2_;
               _loc1_ = this.teamHorseData.pos[_loc3_].old || [];
               _loc5_ = 0;
               while(_loc5_ < _loc1_.length)
               {
                  if(_loc1_[_loc5_].win != -1)
                  {
                     _loc4_--;
                  }
                  _loc5_++;
               }
            }
         }
         return _loc4_;
      }
      
      public function getWinData(param1:Number) : Object
      {
         var _loc4_:String = null;
         if(!this.teamHorseData || !this.seatingSource)
         {
            return {
               "old":[],
               "all":[]
            };
         }
         var _loc3_:int = 0;
         if(isNaN(param1))
         {
            _loc4_ = this._posKey;
         }
         else
         {
            _loc4_ = this.seatingSource.indexOf(param1) + "";
         }
         return this.teamHorseData.pos[_loc4_] || {
            "old":[],
            "all":[]
         };
      }
      
      public function getProgress() : Array
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Array = [0,0,0,0];
         if(!this.teamHorseData)
         {
            return _loc1_;
         }
         var _loc6_:Object = this.teamHorseData.pos;
         for each(var _loc5_:Object in _loc6_)
         {
            _loc2_ = _loc5_.old;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.length)
            {
               if(_loc2_[_loc4_].win == 0)
               {
                  _loc1_[1]++;
               }
               if(_loc2_[_loc4_].win == 1)
               {
                  _loc1_[0]++;
               }
               _loc4_++;
            }
         }
         _loc1_[2] = this.teamHorseData.successMaxCnt;
         _loc1_[3] = this.teamHorseData.failMaxCnt;
         return _loc1_;
      }
      
      private function log(param1:String, param2:*) : void
      {
         if(param2)
         {
            SimpleTextLog.getIns().log2(param1 + "\n",JSON.stringify(param2));
         }
      }
      
      private function sendNotification(param1:RequestVO) : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",param1);
      }
      
      public function getBossHpMax() : Number
      {
         if(!this.teamHorseData)
         {
            return 0;
         }
         return this.teamHorseData.bossHp;
      }
      
      public function exitRoom() : void
      {
         var _loc1_:CreateTeamProxy = new CreateTeamProxy();
         _loc1_.roomExit({"roomId":roomId});
      }
      
      public function setTime(param1:Number) : void
      {
         ServerTime = param1;
         if(this._waitBossTime > 0 && !this._bossOut)
         {
            if(this._waitBossStartTime + WaitBossTime - ServerTime <= this._waitBossTime + 2000)
            {
               this._waitBossTime = this._waitBossStartTime + WaitBossTime - ServerTime;
            }
         }
         if(this._bossOut)
         {
            if(this._waitBossStartTime + this._bossAllTime - ServerTime <= this._bossCurrTime + 3000)
            {
               this._bossCurrTime = this._waitBossStartTime + this._bossAllTime - ServerTime;
               if(this._bossCurrTime <= 0)
               {
                  this._bossCurrTime = 0;
               }
               if(BattleModelManager.getIns().levelInfo)
               {
                  BattleModelManager.getIns().levelInfo.countDownTime = this._bossCurrTime;
               }
            }
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc5_:Vector.<UserVO> = undefined;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:UserVO = null;
         if(this._kickOut)
         {
            trace("this._kickOut");
            TeamHorseModelManager.getIns().Clear();
            ApplicationFacade.getInstance().sendNotification("cmdGoToTown");
            CreateComponent.createAutoWarnBar("",3,937);
            return;
         }
         if(_isOver || _isWin)
         {
            if(GameFrame.getCurrentFrame())
            {
               if(!GameFrame.getCurrentFrame().isPause)
               {
                  GameFrame.getCurrentFrame().pause();
               }
            }
         }
         if(_isOver || !isPlaying)
         {
            return;
         }
         if(this._pingTime > 0)
         {
            this._pingTime -= param1;
            if(this._pingTime <= 0)
            {
               this._pingTime = 5000;
               if(!ApplicationFacade.getInstance().hasCommand("CMD_PING_ROOM"))
               {
                  ApplicationFacade.getInstance().registerCommand("CMD_PING_ROOM",PingRoomCmd);
               }
               ApplicationFacade.getInstance().sendNotification("CMD_PING_ROOM",{"roomId":this.roomId});
            }
         }
         if(this._hpTime > 0 && _bossData)
         {
            this._hpTime -= param1;
            if(this._hpTime <= 0)
            {
               this.sendHpBroadcast();
               this._hpTime = 2000;
            }
         }
         if(this._waitToNextStage > 0)
         {
            this._waitToNextStage -= param1;
            if(this._waitToNextStage <= 0)
            {
               this.begin();
            }
         }
         if(_watiBossLoading > 0)
         {
            _watiBossLoading -= param1;
            if(_watiBossLoading <= 0)
            {
               ApplicationFacade.getInstance().removeMediator("BattleMapMediator");
               _loc5_ = new Vector.<UserVO>();
               _loc5_.push(this.meUservo);
               _loc2_ = this.getTeams();
               _loc6_ = 0;
               while(_loc6_ < _loc2_.length)
               {
                  _loc4_ = _loc2_[_loc6_];
                  if(_loc4_.onLine)
                  {
                     _loc3_ = BattleModelManager.getIns().initTeamHorseUser(_loc4_,1,_loc4_.p1,1);
                     _loc3_.isPKBoss = true;
                     _loc3_.isPk = true;
                     _loc3_.isFriend = true;
                     _loc3_.sword = {};
                     _loc3_.x = _loc3_.y = -1;
                     this._teamsUvos.push(_loc3_);
                     _loc5_.push(_loc3_);
                  }
                  _loc6_++;
               }
               new TeamHorseLoading(dungeonId,_loc5_);
            }
         }
         if(!isNaN(this._waitBossTime))
         {
            EventManager.emit("bossStartTime",this._waitBossTime);
            if(this._waitBossTime > 0)
            {
               this._waitBossTime -= param1;
               if(this._waitBossTime <= 0)
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_PING_ROOM",{"roomId":this.roomId});
               }
            }
            this.checkEmitBoss();
         }
         if(this._bossOut)
         {
            _bossCurrTime -= param1;
            if(this._bossCurrTime <= 0)
            {
               this._bossCurrTime = 0;
            }
         }
         if(this._waitBossWinTime > 0)
         {
            this._waitBossWinTime -= param1;
            if(this._waitBossWinTime <= 0)
            {
               EventManager.emit("onShowWin",this._Reward);
            }
         }
      }
      
      private function sendHpBroadcast() : void
      {
         var _loc3_:String = "room.awaitHandler.broadcast";
         var _loc1_:Object = {
            "eventName":"onTeamHorseTeamHp",
            "roomId":this.roomId,
            "data":{
               "roomId":this.roomId,
               "hp":this.meUservo.getCurrentUVO().hp || 0,
               "hpMax":this.meUservo.hpMax || 0,
               "playerId":this.meUservo.userId
            }
         };
         var _loc2_:RequestVO = new RequestVO(_loc3_,_loc1_,null);
         sendNotification(_loc2_);
      }
      
      private function checkEmitBoss() : void
      {
         var _loc1_:LevelConfigVO = null;
         if(isNaN(this._waitBossTime))
         {
            return;
         }
         if(ServerTime - this._waitBossStartTime >= WaitBossTime && !_bossOut)
         {
            this._waitBossTime = NaN;
            this._bossOut = true;
            EventManager.emit("bossStart");
            this._bossCurrTime -= WaitBossTime;
            _loc1_ = LevelModelManager.getIns().getLevelByID(this.dungeonId);
            if(_loc1_)
            {
               _loc1_.countDownTime = this._bossCurrTime;
            }
         }
      }
      
      public function countDownTime(param1:LevelConfigVO, param2:Number) : void
      {
         if(_isWaitOtherFinish && _bossData)
         {
            _isWaitOtherFinish = false;
         }
         if(_isOver || !isPlaying || _isPause || _isWaitOtherFinish)
         {
            return;
         }
         if(param1.countDownTime > 0)
         {
            param1.countDownTime -= param2;
            if(param1.countDownTime < 0)
            {
               param1.countDownTime = 0;
               ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
            }
         }
      }
      
      public function showChat() : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_CHAT","createTeam",this.roomId);
      }
      
      public function closeChat() : void
      {
         ApplicationFacade.getInstance().sendNotification("CMD_CREATE_CHAT","close");
      }
      
      public function Pause() : void
      {
         _isPause = true;
      }
      
      public function canRevive() : Boolean
      {
         var _loc1_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(this.dungeonId);
         return _loc1_.resurrection == 1;
      }
      
      public function getTeaHorseData() : Object
      {
         return this.teamHorseData;
      }
      
      public function calNoTiaoZhanNum() : int
      {
         var _loc10_:Object = null;
         var _loc8_:Array = null;
         _loc10_ = null;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc11_:Object = this.teamHorseData.pos;
         for(var _loc7_:String in _loc11_)
         {
            if(this.seating[_loc7_] > 0)
            {
               _loc10_ = _loc11_[_loc7_];
               _loc8_ = _loc10_.all;
               _loc2_ += _loc8_.length;
            }
         }
         for(_loc7_ in _loc11_)
         {
            _loc10_ = _loc11_[_loc7_];
            _loc4_ = _loc10_.old;
            _loc3_ = 3;
            _loc9_ = 0;
            while(_loc9_ < _loc4_.length)
            {
               if(_loc4_[_loc9_].win != -1 && this.seating[_loc7_] > 0)
               {
                  _loc2_--;
               }
               if(_loc4_[_loc9_].win == 1)
               {
                  _loc6_++;
               }
               else if(_loc4_[_loc9_].win == 0)
               {
                  _loc5_++;
               }
               _loc9_++;
            }
         }
         var _loc1_:int = this.teamHorseData.successMaxCnt - _loc6_;
         return int(_loc2_ - _loc1_ + 1);
      }
      
      public function onPlayerDead(param1:Object) : void
      {
         var _loc3_:int = 0;
         if(!this._bossData)
         {
            return;
         }
         var _loc2_:Boolean = true;
         _loc3_ = 0;
         while(_loc3_ < _players.length)
         {
            if(this._players[_loc3_].playerId == param1.playerId)
            {
               this._players[_loc3_].player.dead = true;
               EventManager.emit("onPlayerDead",{"exitPlayerId":param1.playerId});
            }
            if(!this._players[_loc3_].player.dead)
            {
               _loc2_ = false;
            }
            _loc3_++;
         }
         if(this._isWin || this._isOver)
         {
            return;
         }
         if(_loc2_)
         {
            this.onTeamHorseBossFail(this.teamHorseData);
         }
      }
      
      public function sendMeDead() : void
      {
         var _loc3_:String = "room.awaitHandler.broadcast";
         var _loc1_:Object = {
            "eventName":"onPlayerDead",
            "roomId":this.roomId,
            "data":{
               "roomId":this.roomId,
               "playerId":this.meUservo.userId
            }
         };
         var _loc2_:RequestVO = new RequestVO(_loc3_,_loc1_,null);
         sendNotification(_loc2_);
      }
      
      public function isDead(param1:Number) : Boolean
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _players.length)
         {
            if(this._players[_loc2_].playerId == param1)
            {
               return this._players[_loc2_].player.dead;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function buyCount(param1:Function) : void
      {
         var _loc4_:String = "scene.copyHandler.buyTeamHorseBossRewardCnt";
         var _loc2_:Object = {};
         var _loc3_:RequestVO = new RequestVO(_loc4_,_loc2_,onbuyCount);
         sendNotification(_loc3_);
         this.buyCountCb = param1;
      }
      
      private function onbuyCount(param1:Object) : void
      {
         EveryWeekManager.getIns().initData(param1);
         if(param1.hasOwnProperty("removeItems"))
         {
            ApplicationFacade.getInstance().sendNotification("CMD_REMOVE_PROP",param1);
         }
         if(param1.hasOwnProperty("spirit"))
         {
            ClickRoleHead.playerInfo.spirit = param1.spirit;
         }
         if(param1.hasOwnProperty("gem"))
         {
            ClickRoleHead.playerInfo.pointTicket = param1.gem;
         }
         ApplicationFacade.getInstance().sendNotification("CMD_GET_REWARD",param1);
         ApplicationFacade.getInstance().sendNotification("UPDATE_REWARD_COUNT");
         this.buyCountCb && this.buyCountCb();
      }
   }
}

