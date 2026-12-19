package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.utils.TimeUtil;
   import controllers.battle.qc.QCOnServerFrame;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.clearInterval;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.ResourceManager;
   import models.net.SocketPKProxy;
   import models.vo.KeySetVO;
   import models.vo.PkFrameVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class QieCuoBattleMap extends BattleMap
   {
      
      private var _lastKeyDown:Array = [];
      
      private var _lastTime:int;
      
      private var IntervalTime:int = 30;
      
      private var _interval:int;
      
      private var _testT:TextField;
      
      private var _timeTip:MovieClip;
      
      private var _sended:Boolean;
      
      private var _newTest:Boolean = true;
      
      public function QieCuoBattleMap()
      {
         super();
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         super.onEnter(param1);
         if(BattleModelManager.getIns().isP2Pk)
         {
            BattleModelManager.CurrentFrame++;
            if(_timeTip)
            {
               _loc2_ = TimeUtil.FormSecondToTime((BattleModelManager.getIns().maxFrame - BattleModelManager.CurrentFrame) / 30,"");
               _loc3_ = _loc2_.split("");
               _loc4_ = 0;
               while(_loc4_ < 4)
               {
                  _timeTip.mc_dis["m" + _loc4_].gotoAndStop(1);
                  _loc4_++;
               }
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _timeTip.mc_dis["m" + _loc5_].gotoAndStop(int(_loc3_[_loc5_]) + 1);
                  _loc5_++;
               }
            }
            if(BattleModelManager.CurrentFrame >= BattleModelManager.getIns().maxFrame)
            {
               send();
            }
         }
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:SocketPKProxy = null;
         super.onMapComplete(param1);
         QCOnServerFrame.FRAMES.length = 0;
         if(BattleModelManager.getIns().isP2Pk == false)
         {
            _gameFrame.stop();
            _loc2_ = ApplicationFacade.getInstance().retrieveProxy("pkLoginSocketProxy") as SocketPKProxy;
            _loc2_.request("copy.copyHandler.loadComplete",null,rec1);
            if(_newTest == false)
            {
               _interval = setInterval(onEnterpk,5);
            }
            else
            {
               _interval = setInterval(onEnterpk2,1);
            }
         }
         SimpleTextLog.getIns().message = null;
         SimpleTextLog.getIns().clear();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("ui1013"),"swf",onAssok);
      }
      
      protected function one111(param1:Event) : void
      {
         onEnterpk2();
      }
      
      private function onAssok(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var _loc3_:Class = _loc2_.loaderInfo.applicationDomain.getDefinition("ass_time_jf_tip") as Class;
         _timeTip = new _loc3_();
         _timeTip.y = 10;
         _timeTip.x = 940 / 2;
         tipsprite.addChild(_timeTip);
         _timeTip.x = 940 / 2;
         _timeTip.y = 0;
         _timeTip.mc_dis["m0"].gotoAndStop(1);
         _timeTip.mc_dis["m1"].gotoAndStop(1);
         _timeTip.mc_dis["m2"].gotoAndStop(1);
         _timeTip.mc_dis["m3"].gotoAndStop(1);
         _timeTip.mc_dis["m0"].visible = false;
         if(BattleModelManager.getIns().isP2Pk)
         {
            Start();
         }
      }
      
      private function rec1(param1:Object) : void
      {
      }
      
      public function onEnterpk2() : void
      {
         var _loc1_:PkFrameVO = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(isDeleted)
         {
            return;
         }
         if(BattleModelManager.CurrentFrame < QCOnServerFrame.FRAMES.length)
         {
            _loc1_ = QCOnServerFrame.FRAMES[BattleModelManager.CurrentFrame];
            if(_loc1_)
            {
               for(var _loc2_:String in _loc1_.keys)
               {
                  onKeyDownPk(int(_loc2_),_loc1_.keys[_loc2_]);
               }
            }
            GameFrame.getCurrentFrame().nextFrameByManual();
            BattleModelManager.CurrentFrame++;
            if(_timeTip)
            {
               _loc3_ = TimeUtil.FormSecondToTime((BattleModelManager.getIns().maxFrame - BattleModelManager.CurrentFrame) / 30,"");
               _loc4_ = _loc3_.split("");
               _loc5_ = 0;
               while(_loc5_ < 4)
               {
                  _timeTip.mc_dis["m" + _loc5_].gotoAndStop(1);
                  _loc5_++;
               }
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _timeTip.mc_dis["m" + _loc6_].gotoAndStop(int(_loc4_[_loc6_]) + 1);
                  _loc6_++;
               }
            }
         }
         if(BattleModelManager.CurrentFrame >= BattleModelManager.getIns().maxFrame)
         {
            clearInterval(this._interval);
            send();
         }
      }
      
      private function onEnterpk() : void
      {
         var _loc1_:PkFrameVO = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         if(isDeleted)
         {
            return;
         }
         var _loc6_:int = getTimer();
         if(_loc6_ - _lastTime >= IntervalTime)
         {
            if(BattleModelManager.CurrentFrame < QCOnServerFrame.FRAMES.length)
            {
               trace(BattleModelManager.CurrentFrame,QCOnServerFrame.FRAMES.length);
               _loc1_ = QCOnServerFrame.FRAMES[BattleModelManager.CurrentFrame];
               if(_loc1_)
               {
                  for(var _loc2_:String in _loc1_.keys)
                  {
                     onKeyDownPk(int(_loc2_),_loc1_.keys[_loc2_]);
                  }
               }
               GameFrame.getCurrentFrame().nextFrameByManual();
               BattleModelManager.CurrentFrame++;
               if(_timeTip)
               {
                  _loc3_ = TimeUtil.FormSecondToTime((BattleModelManager.getIns().maxFrame - BattleModelManager.CurrentFrame) / 30,"");
                  _loc4_ = _loc3_.split("");
                  _loc5_ = 0;
                  while(_loc5_ < 4)
                  {
                     _timeTip.mc_dis["m" + _loc5_].gotoAndStop(1);
                     _loc5_++;
                  }
                  _loc7_ = 0;
                  while(_loc7_ < _loc4_.length)
                  {
                     _timeTip.mc_dis["m" + _loc7_].gotoAndStop(int(_loc4_[_loc7_]) + 1);
                     _loc7_++;
                  }
               }
            }
         }
         if(QCOnServerFrame.FRAMES.length - BattleModelManager.CurrentFrame > 2)
         {
            IntervalTime = 10;
         }
         else if(QCOnServerFrame.FRAMES.length - BattleModelManager.CurrentFrame > 1)
         {
            IntervalTime = 30;
         }
         if(BattleModelManager.CurrentFrame >= BattleModelManager.getIns().maxFrame)
         {
            clearInterval(this._interval);
            send();
         }
         _lastTime = _loc6_;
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
      
      private function onKeyDownPk(param1:int, param2:Array) : void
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
            return;
         }
         SimpleTextLog.getIns().logErr(param1 + "_" + _playerVec.length);
         throw new Error(param1 + "_" + _playerVec.length);
      }
      
      private function getPlayerByInd(param1:int) : PlayerEntity
      {
         if(_playerVec.length <= param1)
         {
            return null;
         }
         return _playerVec[param1];
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(BattleModelManager.getIns().isP2Pk)
         {
            super.onKeyDown(param1);
            return;
         }
         if(_lastKeyDown.indexOf(param1.keyCode) > -1)
         {
            return;
         }
         ApplicationFacade.getInstance().sendNotification("qcSendKey",{
            "keyCode":param1.keyCode,
            "down":1
         });
         _lastKeyDown.push(param1.keyCode);
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(BattleModelManager.getIns().isP2Pk)
         {
            super.onKeyUp(param1);
            return;
         }
         var _loc2_:int = _lastKeyDown.indexOf(param1.keyCode);
         if(_loc2_ > -1)
         {
            _lastKeyDown.splice(_loc2_,1);
         }
         ApplicationFacade.getInstance().sendNotification("qcSendKey",{
            "keyCode":param1.keyCode,
            "down":0
         });
      }
      
      override public function Start() : void
      {
         _lastTime = getTimer();
         super.Start();
      }
      
      private function tat() : void
      {
         var _loc1_:Array = [68,87,65,83,89,85,73,79,76];
         var _loc2_:int = int(_loc1_[int(BattleModelManager.getIns().getRandom() * _loc1_.length)]);
         onKeyDown(new KeyboardEvent("keyDown",true,false,0,_loc2_));
      }
      
      override protected function createPlayer() : void
      {
         var _loc1_:RoleEntity = null;
         var _loc5_:int = 0;
         var _loc3_:UserVO = null;
         var _loc4_:Number = NaN;
         var _loc2_:Number = 240;
         _playerVec = new Vector.<RoleEntity>();
         _loc5_ = 0;
         while(_loc5_ < BattleModelManager.getIns().pkUser1.length)
         {
            _loc3_ = BattleModelManager.getIns().pkUser1[_loc5_];
            _loc3_.x = _loc3_.children.x = _loc2_;
            _loc3_.y = _loc3_.children.y = _levInfo.birthPoint.y;
            if(_loc5_ == 1)
            {
               _loc2_ = 726;
               _loc3_.x = _loc3_.children.x = _loc2_;
               _loc3_.y = _loc3_.children.y = _levInfo.birthPoint.y;
            }
            _loc3_ = _loc3_.getCurrentUVO();
            _loc1_ = createPlayerByUerVO(_loc3_,false);
            _loc1_.showName(16776960);
            _loc1_.showTitle();
            _loc4_ = 0;
            _loc1_.setScreen(new Rectangle(_loc4_,0,screenWidth,_camera.stagePort.height));
            if(_loc5_ != 0)
            {
               _loc1_.updateDirection(-1);
            }
            _playerVec.push(_loc1_);
            if(_loc3_.isMePk)
            {
            }
            if(BattleModelManager.getIns().isP2Pk)
            {
               if(_loc5_ == 0)
               {
                  _player1 = _loc1_;
               }
               else
               {
                  _player2 = _loc1_;
               }
            }
            _loc5_++;
         }
      }
      
      override protected function updateUservo(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = "";
         _loc3_ = 0;
         while(_loc3_ < BattleModelManager.getIns().pkUser1.length)
         {
            BattleModelManager.getIns().pkUser1[_loc3_].advanceTime(param1);
            _loc2_ += BattleModelManager.getIns().pkUser1[_loc3_].name + " ," + BattleModelManager.getIns().pkUser1[_loc3_].hp + "," + BattleModelManager.getIns().pkUser1[_loc3_].mp + " ," + BattleModelManager.getIns().pkUser1[_loc3_].atk + " ," + BattleModelManager.getIns().pkUser1[_loc3_].phyDef + " ," + BattleModelManager.getIns().pkUser1[_loc3_].reHP + " ," + BattleModelManager.getIns().pkUser1[_loc3_].reMP + " ," + BattleModelManager.getIns().pkUser1[_loc3_].critical + " ," + BattleModelManager.getIns().pkUser1[_loc3_].magRes + " ," + BattleModelManager.getIns().pkUser1[_loc3_].toughness + " ," + BattleModelManager.getIns().pkUser1[_loc3_].guardian + " ," + BattleModelManager.getIns().pkUser1[_loc3_].lucky + " ," + BattleModelManager.getIns().pkUser1[_loc3_].dodge + "";
            _loc3_++;
         }
         if(_testT)
         {
            _testT.text = _loc2_;
         }
      }
      
      override protected function setPlayerMinX() : void
      {
      }
      
      override public function destroy() : void
      {
         clearInterval(_interval);
         super.destroy();
      }
      
      override public function ResSendRoleInfo() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _playerVec.length)
         {
            if(_playerVec[_loc1_] && _playerVec[_loc1_].userVo && _playerVec[_loc1_].userVo.isMePk)
            {
               ApplicationFacade.getInstance().sendNotification(Const.NF_UPDATE_KEY_SET,_playerVec[_loc1_].userVo);
            }
            _loc1_++;
         }
      }
   }
}

