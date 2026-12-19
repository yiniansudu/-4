package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import controllers.battle.teams.TeamReceiveServerFrame;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.clearInterval;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.net.SocketTeamProxy;
   import models.vo.KeySetVO;
   import models.vo.PkFrameVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.PreloadMediator;
   import viewers.container.layers.TopLayerMediator;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class TeamBattleMap extends BattleMap
   {
      
      private var _startTime:Number;
      
      private var _disstart:Number;
      
      private var _lastKeyDown:Array = [];
      
      private var _lastTime:int = 0;
      
      private var IntervalTime:int = 30;
      
      private var _interval:int;
      
      private var _timeTip:MovieClip;
      
      private var _sended:Boolean;
      
      private var _testTxt:TextField;
      
      private var _boss:MonsterEntity;
      
      private var _escape:Boolean;
      
      private var _ready:Boolean;
      
      private var _xinhao:MovieClip;
      
      private var _xinhao2:MovieClip;
      
      private var _roleInfo2:MovieClip;
      
      private var _pingValue2:Number = 0;
      
      public function TeamBattleMap()
      {
         super();
      }
      
      override protected function createPlayer() : void
      {
         var _loc1_:RoleEntity = null;
         var _loc5_:int = 0;
         var _loc3_:UserVO = null;
         var _loc4_:Number = NaN;
         var _loc2_:Number = _levInfo.birthPoint.x;
         _playerVec = new Vector.<RoleEntity>();
         _loc5_ = 0;
         while(_loc5_ < BattleModelManager.getIns().pkUser1.length)
         {
            _loc3_ = BattleModelManager.getIns().pkUser1[_loc5_];
            _loc3_.campId;
            _loc3_.x = _loc3_.children.x = _loc2_;
            _loc3_.y = _loc3_.children.y = _levInfo.birthPoint.y;
            _loc3_.inCampIndex = _loc3_.children.inCampIndex = _loc5_ + 1;
            _loc3_.ps = _loc3_.children.ps = 1;
            _loc3_.isTeam = true;
            _loc3_.children.isTeam = true;
            if(_loc3_.userId == UserModelManager.getIns().getCurretPlayerInfo().userId)
            {
               _loc3_.isTeamMe = true;
               _loc3_.children.isTeamMe = true;
               UserModelManager.getIns().playerUserVo1.inCampIndex = _loc3_.inCampIndex;
            }
            _loc3_ = _loc3_.getCurrentUVO();
            _loc1_ = createPlayerByUerVO(_loc3_,false);
            _loc1_.showName(16776960);
            _loc1_.showTitle();
            _loc4_ = 0;
            _loc1_.setScreen(new Rectangle(_loc4_,0,screenWidth,_camera.stagePort.height));
            _teamPlayers[_loc3_.inCampIndex] = _loc1_;
            if(_loc3_.userId == UserModelManager.getIns().getCurretPlayerInfo().userId)
            {
               _player1 = _loc1_;
            }
            _loc5_++;
         }
      }
      
      override protected function createEdgeWall1() : Body
      {
         return null;
      }
      
      override protected function createEdgeWall2() : Body
      {
         return null;
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
         var _loc2_:SocketTeamProxy = ApplicationFacade.getInstance().retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
         if(!_loc2_)
         {
            ApplicationFacade.getInstance().sendNotification("cmdGoToTown");
            return;
         }
         _gameFrame.stop();
         ApplicationFacade.getInstance().sendNotification("cmdTeamOperate",{
            "op":5,
            "back":onServerTimeback
         });
         _interval = setInterval(onEnterpk,2);
         _testTxt = new TextField();
         _testTxt.defaultTextFormat.size = 20;
         _testTxt.backgroundColor = 16777215;
         _testTxt.background = true;
         _testTxt.autoSize = "left";
         _testTxt.x = _testTxt.y = 200;
         PreloadMediator(ApplicationFacade.getInstance().retrieveMediator("PreloadMediator")).show();
         ApplicationFacade.getInstance().sendNotification("nfLoadingAssets","等待队友加入");
         createUI();
      }
      
      protected function createUI() : void
      {
         var _loc6_:int = 0;
         var _loc4_:UserVO = null;
         var _loc5_:int = 0;
         var _loc3_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc3_.viewer.createMask();
         var _loc1_:Class = AssetManager.getIns().getClass("mission","roleInfo2");
         var _loc2_:int = 40;
         if(!_roleInfo2)
         {
            _roleInfo2 = new _loc1_();
            _roleInfo2.x = 940 - 267;
            _roleInfo2.mouseEnabled = _roleInfo2.mouseChildren = false;
            tipsprite.addChild(_roleInfo2);
            _roleInfo2.btn_revive.visible = false;
            _roleInfo2.smallHead.gotoAndStop(1);
            _roleInfo2.smallHead.cdTime.gotoAndStop(100);
            _roleInfo2.mcHp.mcBar.mask = _roleInfo2.mcHp.mcMask;
            _roleInfo2.mcMp.mcBar.mask = _roleInfo2.mcMp.mcMask;
            _roleInfo2.mcExp.mcBar.mask = _roleInfo2.mcExp.mcMask;
            _loc6_ = 0;
            while(_loc6_ < BattleModelManager.getIns().pkUser1.length)
            {
               _loc4_ = BattleModelManager.getIns().pkUser1[_loc6_];
               if(_loc4_.userId != UserModelManager.getIns().getCurretPlayerInfo().userId)
               {
                  _roleInfo2.txt_lev.text = _loc4_.level + "";
                  _roleInfo2.txt_exp.text = _loc4_.experience + "/" + UserModelManager.getIns().getNextLevelExp(_loc4_.level);
                  _loc5_ = ManModelManager.getIns().getRoleIconFrame(_loc4_.charID);
                  _roleInfo2.head.gotoAndStop(_loc5_);
               }
               _loc6_++;
            }
         }
      }
      
      private function onServerTimeback(param1:Object) : void
      {
         var _loc2_:SocketTeamProxy = null;
         if(BattleModelManager.getIns().isTeam)
         {
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
            _loc2_.request("copy.copyHandler.loadComplete",null,rec1);
            SimpleTextLog.getIns().log(UserModelManager.getIns().getCurretPlayerInfo().userId + "->","copy.copyHandler.loadComplete",new Date());
         }
      }
      
      private function rec1(param1:Object) : void
      {
      }
      
      override public function Start() : void
      {
         var _loc2_:Class = null;
         super.Start();
         _startTime = new Date().time;
         _disstart = BattleModelManager.getIns().teamStartTime - BattleModelManager.getIns().teamEnterTime;
         _loc2_ = AssetManager.getIns().getClass("team","xinhao") as Class;
         _xinhao = new _loc2_();
         _tipsprite.addChild(_xinhao);
         _xinhao.x = 271;
         _xinhao.y = 10;
         _xinhao.gotoAndStop(1);
         _xinhao2 = new _loc2_();
         _tipsprite.addChild(_xinhao2);
         _xinhao2.scaleX = -1;
         _xinhao2.x = 660;
         _xinhao2.y = 10;
         _xinhao2.gotoAndStop(1);
         _loc2_ = AssetManager.getIns().getClass("team","ready321") as Class;
         _timeTip = new _loc2_();
         _timeTip.y = 590 / 2;
         _timeTip.x = 940 / 2;
         tipsprite.addChild(_timeTip);
         _timeTip.gotoAndStop(1);
         PreloadMediator(ApplicationFacade.getInstance().retrieveMediator("PreloadMediator")).hide();
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.viewer.removeMask();
      }
      
      private function ttt1() : void
      {
         ApplicationFacade.getInstance().sendNotification("qcSendKey",{
            "keyCode":68,
            "down":1,
            "playerIndex":_player1.userVo.inCampIndex
         });
      }
      
      private function ttt2() : void
      {
         ApplicationFacade.getInstance().sendNotification("qcSendKey",{
            "keyCode":68,
            "down":0,
            "playerIndex":_player1.userVo.inCampIndex
         });
      }
      
      private function onEnterpk() : void
      {
         var _loc1_:PkFrameVO = null;
         var _loc3_:Number = NaN;
         if(isDeleted)
         {
            return;
         }
         var _loc5_:int = getTimer();
         if(BattleModelManager.CurrentFrame < TeamReceiveServerFrame.FRAMES.length && TeamReceiveServerFrame.lock == false)
         {
            _loc1_ = TeamReceiveServerFrame.FRAMES[BattleModelManager.CurrentFrame];
            if(_loc1_)
            {
               for(var _loc2_:String in _loc1_.keys)
               {
                  onKeyDownPk(int(_loc2_),_loc1_.keys[_loc2_]);
               }
               if(getPlayerByInd(_loc1_.playerIndex) != _player1)
               {
                  _pingValue2 = _loc1_.pv;
               }
            }
            GameFrame.getCurrentFrame().nextFrameByManual();
            BattleModelManager.CurrentFrame++;
            if(BattleModelManager.CurrentFrame % 30 == 0)
            {
               _loc3_ = _loc5_ - _lastTime;
               if(_loc3_ <= 50)
               {
                  _xinhao.gotoAndStop(1);
               }
               else if(_loc3_ > 50 && _loc3_ <= 100)
               {
                  _xinhao.gotoAndStop(2);
               }
               else
               {
                  _xinhao.gotoAndStop(3);
               }
            }
            if(BattleModelManager.CurrentFrame % 150 == 0)
            {
               if(_pingValue2 <= 50)
               {
                  _xinhao2.gotoAndStop(1);
               }
               else if(_pingValue2 > 50 && _pingValue2 <= 100)
               {
                  _xinhao2.gotoAndStop(2);
               }
               else
               {
                  _xinhao2.gotoAndStop(3);
               }
            }
            _lastTime = _loc5_;
            if(_timeTip)
            {
               _timeTip.gotoAndStop(_timeTip.currentFrame + 1);
               if(_timeTip.currentFrame >= _timeTip.totalFrames)
               {
                  _timeTip.parent.removeChild(_timeTip);
                  _timeTip = null;
                  _ready = true;
               }
            }
            if(_roleInfo2)
            {
               for each(var _loc4_:PlayerEntity in _teamPlayers)
               {
                  if(_loc4_.userVo.isTeamMe == false)
                  {
                     _roleInfo2.txt_hp.text = Math.round(_loc4_.userVo.hp) + "/" + Math.round(_loc4_.userVo.hpMax);
                     _roleInfo2.txt_mp.text = Math.round(_loc4_.userVo.mp) + "/" + Math.round(_loc4_.userVo.mpMax);
                     updatePer(_roleInfo2.mcHp,_loc4_.userVo.hp / _loc4_.userVo.hpMax);
                     updatePer(_roleInfo2.mcMp,_loc4_.userVo.mp / _loc4_.userVo.mpMax);
                  }
               }
            }
            if(_testTxt)
            {
               _testTxt.text = "";
               for each(_loc4_ in _teamPlayers)
               {
                  _testTxt.text += _loc4_.userVo.userId + "___hp=" + _loc4_.userVo.hp + "/" + _loc4_.userVo.hpMax + "rehp=" + _loc4_.userVo.reHP + "" + "\n";
                  _testTxt.text += "___mp=" + _loc4_.userVo.mp + "/" + _loc4_.userVo.mpMax + "remp=" + _loc4_.userVo.reMP + "\n";
               }
               if(_boss)
               {
                  _testTxt.text += "___mp=" + _boss.userVo.hp + "/" + _boss.userVo.hpMax + "remp=" + _boss.userVo.reHP + "\n";
               }
            }
         }
         if(BattleModelManager.CurrentFrame >= BattleModelManager.getIns().maxFrame)
         {
            send();
         }
      }
      
      private function updatePer(param1:MovieClip, param2:Number) : void
      {
         param1.mcMask.scaleX = param2;
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(isComplete)
         {
         }
         if(_player1.userVo.isDie || _ready == false)
         {
            return;
         }
         if(_lastKeyDown.indexOf(param1.keyCode) > -1 || _player1.userVo.isDie)
         {
            return;
         }
         ApplicationFacade.getInstance().sendNotification("qcSendKey",{
            "keyCode":param1.keyCode,
            "down":1,
            "playerIndex":_player1.userVo.inCampIndex,
            "pv":_pingValue2
         });
         _lastKeyDown.push(param1.keyCode);
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(!_boss)
         {
            _boss = super.createMonster(param1,param2,param3,param4,param5,param6);
            return _boss;
         }
         return super.createMonster(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(isComplete)
         {
         }
         if(_player1.userVo.isDie || _ready == false)
         {
            return;
         }
         var _loc2_:int = _lastKeyDown.indexOf(param1.keyCode);
         if(_loc2_ > -1)
         {
            _lastKeyDown.splice(_loc2_,1);
            ApplicationFacade.getInstance().sendNotification("qcSendKey",{
               "keyCode":param1.keyCode,
               "down":0,
               "playerIndex":_player1.userVo.inCampIndex
            });
         }
      }
      
      public function onKeyDownPk(param1:int, param2:Array) : void
      {
         var _loc5_:KeySetVO = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 1;
         var _loc4_:PlayerEntity = getPlayerByInd(param1);
         if(_loc4_)
         {
            _loc5_ = _loc4_.userVo.keyBoard;
            _loc7_ = 0;
            while(_loc7_ < param2.length)
            {
               _loc3_ = int(param2[_loc7_]);
               if(_loc3_ == 27)
               {
                  _escape = true;
                  _loc4_.display.visible = false;
                  _loc4_.goToDie();
               }
               if(_loc3_ > 300)
               {
                  _loc6_ = 0;
                  _loc3_ -= 300;
               }
               if(_loc5_.indexOf(_loc3_) > -1)
               {
                  _loc4_.handKey(_loc3_,_loc6_);
               }
               _loc7_++;
            }
         }
      }
      
      private function getPlayerByInd(param1:int) : PlayerEntity
      {
         var _loc2_:PlayerEntity = _teamPlayers[param1];
         if(!_loc2_)
         {
            for each(var _loc3_:PlayerEntity in _teamPlayers)
            {
               if(_loc3_.userVo.userId == param1)
               {
                  _loc2_ = _loc3_;
                  break;
               }
            }
         }
         return _loc2_;
      }
      
      private function send() : void
      {
         if(_sended)
         {
            return;
         }
         _sended = true;
         ApplicationFacade.getInstance().sendNotification("qcCmdBattleExit",{"res":2});
      }
      
      override public function destroy() : void
      {
         clearInterval(_interval);
         ApplicationFacade.getInstance().removeProxy("teamLoginSocketProxy");
         if(_roleInfo2)
         {
            if(_roleInfo2.parent && _roleInfo2.parent.contains(_roleInfo2))
            {
               _roleInfo2.parent.removeChild(_roleInfo2);
            }
         }
         super.destroy();
      }
      
      override protected function updateUservo(param1:Number) : void
      {
         var _loc2_:UserVO = null;
         var _loc3_:int = 0;
         var _loc4_:Boolean = true;
         _loc3_ = 0;
         while(_loc3_ < BattleModelManager.getIns().pkUser1.length)
         {
            _loc2_ = BattleModelManager.getIns().pkUser1[_loc3_];
            _loc2_.advanceTime(param1);
            if(_loc2_.isDie == false)
            {
               _loc4_ = false;
            }
            _loc3_++;
         }
         if(_loc4_ && _sended == false)
         {
            _sended = true;
            ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
         }
         if(_player1 && _player1.userVo.isDie)
         {
            if(_escape && isComplete)
            {
               ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":1});
            }
         }
      }
      
      override protected function creteExitGateway() : void
      {
         super.creteExitGateway();
      }
      
      private function onEnterpkSm() : void
      {
         var _loc1_:PkFrameVO = null;
         if(isDeleted)
         {
            return;
         }
         if(BattleModelManager.CurrentFrame < TeamReceiveServerFrame.FRAMES.length && TeamReceiveServerFrame.lock == false)
         {
            _loc1_ = TeamReceiveServerFrame.FRAMES[BattleModelManager.CurrentFrame];
            if(_loc1_)
            {
               for(var _loc2_:String in _loc1_.keys)
               {
                  onKeyDownPkSm(int(_loc2_),_loc1_.keys[_loc2_]);
               }
            }
            BattleModelManager.CurrentFrame++;
         }
      }
      
      public function onKeyDownPkSm(param1:int, param2:Array) : void
      {
         var _loc5_:KeySetVO = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 1;
         var _loc4_:PlayerEntity = getPlayerByInd(param1);
         if(_loc4_)
         {
            _loc5_ = _loc4_.userVo.keyBoard;
            _loc7_ = 0;
            while(_loc7_ < param2.length)
            {
               _loc3_ = int(param2[_loc7_]);
               if(_loc3_ == 27)
               {
                  _escape = true;
               }
               if(_loc3_ > 300)
               {
                  _loc6_ = 0;
                  _loc3_ -= 300;
               }
               _loc7_++;
            }
         }
      }
   }
}

