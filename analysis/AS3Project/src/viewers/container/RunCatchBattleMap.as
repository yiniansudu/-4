package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.engine.utils.Timer;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import nape.space.Space;
   import utils.Physics;
   import viewers.component.AnimationMovieclip;
   import viewers.container.layers.TopLayerMediator;
   import viewers.container.layers.UILayer;
   import viewers.container.map.ObjectLayerContainer;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.BattleItemEntity;
   import viewers.entitys.others.HurtEntity;
   
   public class RunCatchBattleMap extends CatchBattleMap
   {
      
      private var _inHorseNum:int = 0;
      
      private var mcs:Array;
      
      private var pm:int;
      
      protected var _objectC:ObjectLayerContainer;
      
      private var _uiLayer:UILayer;
      
      private var checkPauseInter:int;
      
      protected var _runTip3:MovieClip;
      
      private var _timer:Timer;
      
      protected var _running:Boolean;
      
      private var _triggerID:int = 100;
      
      private var _hasCatch:Boolean;
      
      protected var _bitmap1:Bitmap;
      
      protected var _bitmap2:Bitmap;
      
      protected var _bitmap3:Bitmap;
      
      private var _ready:Boolean;
      
      protected var _run_tip1:AnimationMovieclip;
      
      private var _items:Object = {};
      
      protected var _ww:Number = 1200;
      
      private var _totalN:int = 0;
      
      protected var _readyRun:Boolean;
      
      public function RunCatchBattleMap()
      {
         super();
         screenWidth = 9999999999;
         _running = true;
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         var _loc2_:int = 0;
         super.onMapComplete(param1);
         _loc2_ = 0;
         while(_loc2_ < _bgContainer.tmxLayers.length)
         {
            if(_bgContainer.tmxLayers[_loc2_] is ObjectLayerContainer)
            {
               _objectC = _bgContainer.tmxLayers[_loc2_] as ObjectLayerContainer;
               break;
            }
            _loc2_++;
         }
         beforeDrawNext();
         _player1.userVo.isRun = true;
         if(_player2)
         {
            _player2.userVo.isRun = true;
         }
         createUI();
         drawNext();
         _ready = false;
      }
      
      protected function beforeDrawNext() : void
      {
      }
      
      protected function createUI() : void
      {
         var _loc2_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc2_.viewer.createMask();
         var _loc1_:Class = AssetManager.getIns().getClass("mission","run_tip1");
         _run_tip1 = new AnimationMovieclip(_loc1_,false);
         _run_tip1.addEventListener("complete",onTip1C);
         tipsprite.addChild(_run_tip1);
         _run_tip1.x = 940 / 2;
         _run_tip1.y = 130;
         _run_tip1.mc.mc.visible = false;
         _run_tip1.mc.mc_r1.visible = false;
         _run_tip1.mc.mc_r2.visible = false;
         _run_tip1.mc.mc_r3.visible = false;
         if(_run_tip1.mc.mc_r4)
         {
            _run_tip1.mc.mc_r4.visible = false;
         }
      }
      
      protected function onTip1C(param1:Event) : void
      {
         param1.currentTarget.removeEventListener("complete",onTip1C);
         startRun();
         createRunTip2();
      }
      
      protected function createRunTip2() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Class = AssetManager.getIns().getClass("mission","run_tip2");
         _runTip2 = new _loc1_();
         if(tipsprite)
         {
            tipsprite.addChild(_runTip2);
         }
         _runTip2.x = 940 / 2;
         _runTip2.y = 10;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _runTip2.mc_dis["m" + (_loc2_ + 1)].gotoAndStop(1);
            _loc2_++;
         }
      }
      
      protected function startRun() : void
      {
         if(isDeleted)
         {
            return;
         }
         clearInterval(this.checkPauseInter);
         GameFrame.getCurrentFrame().resume();
         _player1.handKey(68,1);
         _player1.keyControl.double = true;
         if(_player2)
         {
            _player2.handKey(39,1);
            _player2.keyControl.double = true;
         }
         var _loc1_:TopLayerMediator = ApplicationFacade.getInstance().retrieveMediator("TopLayerMediator") as TopLayerMediator;
         _loc1_.viewer.removeMask();
         this._readyRun = true;
      }
      
      override protected function createTip3() : void
      {
         if(_runTip3 || isDeleted)
         {
            return;
         }
         var _loc1_:Class = AssetManager.getIns().getClass("mission","run_tip3");
         _runTip3 = new _loc1_();
         tipsprite.addChild(_runTip3);
         _runTip3.x = 940 / 2;
         _runTip3.y = 130;
         _runTip3.mc.visible = false;
         _runTip3.mc_r1.visible = false;
         _runTip3.mc_r2.visible = false;
         _runTip3.mc_r3.visible = false;
         if(_runTip3.mc_r4)
         {
            _runTip3.mc_r4.visible = false;
         }
         _timer = new Timer(gameOver,3000);
         _timer.start();
      }
      
      override protected function updateTip2(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = param1;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ < 1200)
         {
            _runTip2.mc_dis.gotoAndStop(1);
         }
         else
         {
            _runTip2.mc_dis.gotoAndStop(2);
         }
         var _loc3_:Array = String(_loc2_).split("");
         _loc3_ = _loc3_.reverse();
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _runTip2.mc_dis["m" + (_loc4_ + 1)].gotoAndStop(1);
            _loc4_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _runTip2.mc_dis["m" + (_loc5_ + 1)].gotoAndStop(int(_loc3_[_loc5_]) + 1);
            _loc5_++;
         }
         if(param1 < -int(_boss.skillConfigVo.skillScope[0]))
         {
            _boss.toAttack(0);
         }
      }
      
      private function gameOver() : void
      {
         ApplicationFacade.getInstance().sendNotification("cmdMissionComplete",{"result":0});
      }
      
      override protected function removeTip3() : void
      {
         if(!_runTip3)
         {
            return;
         }
         if(_runTip3)
         {
            _runTip3.stop();
            if(_runTip3.parent && _runTip3.parent.contains(_runTip3))
            {
               _runTip3.parent.removeChild(_runTip3);
            }
         }
         if(_timer)
         {
            _timer.destroy();
         }
         _timer = null;
         _runTip3 = null;
      }
      
      override public function destroy() : void
      {
         removeTip3();
         super.destroy();
         clearInterval(this.checkPauseInter);
      }
      
      override public function goInNextScreen() : void
      {
         _running = false;
         if(_player1)
         {
            _player1.keyControl.reset();
         }
         if(_player2)
         {
            _player2.keyControl.reset();
         }
         var _loc1_:Point = getExitPos();
         _map.getExitBattleGateway(_loc1_.x,_loc1_.y,150,160);
         updateRightWall(_loc1_.x + 100);
         BattleModelManager.getIns().stagePort.x = BattleModelManager.getIns().viewPort.x;
         updateLeftWall(BattleModelManager.getIns().viewPort.x);
      }
      
      protected function getExitPos() : Point
      {
         return new Point(_bossposition.x + 300,_bossposition.y - 160);
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 65 || param1.keyCode == 68 || param1.keyCode == 37 || param1.keyCode == 39)
         {
            if(_running)
            {
               return;
            }
         }
         super.onKeyDown(param1);
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 65 || param1.keyCode == 68 || param1.keyCode == 37 || param1.keyCode == 39)
         {
            if(_running)
            {
               return;
            }
         }
         super.onKeyUp(param1);
      }
      
      private function drawNext() : void
      {
         var _loc3_:int = 0;
         var _loc1_:BattleItemEntity = null;
         var _loc11_:Point = null;
         var _loc9_:Boolean = false;
         var _loc2_:ObjectVO = null;
         var _loc4_:int = 0;
         var _loc15_:int = 0;
         var _loc5_:int = 0;
         var _loc14_:int = 0;
         var _loc17_:int = 0;
         var _loc8_:ObjectVO = null;
         var _loc6_:int = 0;
         var _loc12_:ObjectVO = null;
         if(_totalN > 0)
         {
            return;
         }
         _nowScreen = _nowScreen + 1;
         var _loc16_:Vector.<Entity> = BattleModelManager.getIns().entitys.concat();
         _loc3_ = 0;
         while(_loc3_ < _loc16_.length)
         {
            _loc1_ = _loc16_[_loc3_] as BattleItemEntity;
            if(_loc1_)
            {
               _loc11_ = _loc1_.display.localToGlobal(new Point());
               _loc11_.x;
               _loc9_ = true;
               if(_bossposition && _bossposition.length != 0)
               {
                  if(_bossposition.x < _loc1_.position.x + 940)
                  {
                     _loc9_ = false;
                  }
               }
               if(_loc11_.x < -600 && _loc9_)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc1_.Id,true);
               }
               else if(_loc1_.properties.properties.hasOwnProperty("itemId") && _loc1_.properties.properties.itemId == 1026 && _loc11_.x >= _player1.position.x + 480)
               {
                  BattleModelManager.getIns().removeEntityByUid(_loc1_.Id,true);
               }
            }
            _loc3_++;
         }
         _loc16_.length = 0;
         _loc16_ = null;
         _objectC.items.length = 0;
         _objectC.jiTriggers.length = 0;
         _objectC.camps[0].length = 0;
         _objectC.camps[1].length = 0;
         _objectC.camps[2].length = 0;
         if(isComplete)
         {
            return;
         }
         var _loc13_:int = createRand();
         _loc13_ = onRand(_loc13_);
         createBG();
         var _loc7_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
         var _loc10_:Vector.<ObjectVO> = new Vector.<ObjectVO>();
         SimpleTextLog.getIns().log2("rand==========" + _loc13_);
         if(!_items[_loc13_])
         {
            _loc4_ = 0;
            while(_loc4_ < _objectC.layerVO.objects.length)
            {
               _loc2_ = _objectC.layerVO.objects[_loc4_];
               if(_loc2_.properties.hasOwnProperty("screen"))
               {
                  if(_loc2_.properties.screen == _loc13_)
                  {
                     _loc10_.push(_loc2_);
                  }
               }
               _loc4_++;
            }
            _items[_loc13_] = _loc10_;
         }
         _loc7_.length = 0;
         _loc15_ = 0;
         while(_loc15_ < _items[_loc13_].length)
         {
            _loc2_ = _items[_loc13_][_loc15_];
            _loc2_ = _loc2_.clone();
            _loc2_.x += _ww - 1200;
            _loc7_.push(_loc2_);
            _loc15_++;
         }
         this.buildMonster(_loc13_);
         _ww += 1200;
         _loc5_ = 0;
         while(_loc5_ < _loc7_.length)
         {
            _loc2_ = _loc7_[_loc5_];
            if(_loc2_.properties.hasOwnProperty("trigger"))
            {
               _loc14_ = int(_loc2_.properties.trigger);
               _triggerID = _triggerID + 1;
               _loc17_ = 0;
               while(_loc17_ < _loc7_.length)
               {
                  _loc8_ = _loc7_[_loc17_];
                  if(_loc8_.properties.hasOwnProperty("triggerID"))
                  {
                     if(_loc8_.properties.triggerID == _loc14_)
                     {
                        _loc2_.properties.trigger = _loc8_.properties.triggerID = _triggerID;
                        break;
                     }
                  }
                  _loc17_++;
               }
            }
            _loc5_++;
         }
         _totalN = _loc7_.length;
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc12_ = _loc7_[_loc6_];
            if(_loc12_.properties.hasOwnProperty("triggerIDArr"))
            {
               delete _loc12_.properties["triggerIDArr"];
            }
            if(_loc12_.type != "viewers.component.CreateMonsterTrigger" && _loc12_.type != "viewers.entitys.others.BattleExitGateway" && _loc12_.type != "models.vo.MonsterBirthVO")
            {
               GameFrame.juggler.delayCall(delayDraw,33 * _loc6_,_loc12_,_loc6_);
            }
            _loc6_++;
         }
      }
      
      protected function buildMonster(param1:int) : void
      {
      }
      
      protected function createRand() : int
      {
         return BattleModelManager.getIns().getRandom() * 5 + 2;
      }
      
      protected function onRand(param1:int) : int
      {
         return param1;
      }
      
      protected function createBG() : void
      {
         var _loc1_:Bitmap = null;
         var _loc5_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc2_:Point = null;
         if(!_bitmap1)
         {
            _loc1_ = TMXLayer(_bgContainer.bg1.getChildAt(0)).getChildAt(0) as Bitmap;
            _bitmap1 = _loc1_;
            _bgContainer.bg1.addChild(_loc1_);
         }
         var _loc3_:Bitmap = new Bitmap(_bitmap1.bitmapData);
         _loc3_.x = _ww;
         _bgContainer.bg1.addChild(_loc3_);
         _loc4_ = 0;
         while(_loc4_ < _bgContainer.bg1.numChildren)
         {
            _loc5_ = _bgContainer.bg1.getChildAt(_loc4_);
            _loc2_ = _loc5_.localToGlobal(new Point());
            if(_loc2_.x < -1200)
            {
               _bgContainer.bg1.removeChildAt(_loc4_);
               break;
            }
            _loc4_++;
         }
      }
      
      private function delayDraw(param1:ObjectVO, param2:int) : void
      {
         if(_map.deleted || isDeleted)
         {
            return;
         }
         _objectC.drawTrigger(param1);
         this.onDrawAfter();
         if(param2 == _totalN - 1)
         {
            _map.createItems();
            _map.getEnemys();
            createJITrigger();
            _totalN = 0;
         }
      }
      
      protected function onDrawAfter() : void
      {
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         this.topause(param1);
         return _loc7_;
      }
      
      protected function topause(param1:UserVO) : void
      {
         if(param1.campId == 2 && param1.type == "monster")
         {
            GameFrame.getCurrentFrame().pause();
            checkPauseInter = setInterval(this.checkpause,33);
         }
      }
      
      override protected function onEnter(param1:Number) : void
      {
         if(isDeleted)
         {
            return;
         }
         var _loc2_:Number = this._player1.position.x;
         if(_boss)
         {
            if(_boss.position.x > _loc2_)
            {
               _loc2_ = _boss.position.x;
            }
         }
         _loc2_ = Math.abs(_loc2_);
         var _loc3_:int = Math.ceil(_loc2_ / 1200);
         if(_loc3_ + 1 >= _nowScreen)
         {
            drawNext();
         }
         super.onEnter(param1);
      }
      
      override protected function clearHurtEntity() : void
      {
         var _loc5_:int = 0;
         var _loc3_:HurtEntity = null;
         var _loc1_:Body = null;
         var _loc7_:int = 0;
         var _loc2_:BodyUserData = null;
         var _loc6_:Vector.<Entity> = BattleModelManager.getIns().entitys.concat();
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = _loc6_[_loc5_] as HurtEntity;
            if(_loc3_)
            {
               _loc3_.destory();
            }
            else if(_loc6_[_loc5_] && _loc6_[_loc5_].body && _loc6_[_loc5_].body.userData.data)
            {
               if(_loc6_[_loc5_].body.userData.data.group == "groupItem")
               {
                  _loc6_[_loc5_].destory();
               }
            }
            _loc5_++;
         }
         _loc6_ = null;
         var _loc4_:Space = Physics.Ins.space;
         _loc7_ = 0;
         while(_loc7_ < _loc4_.bodies.length)
         {
            _loc1_ = _loc4_.bodies.at(_loc7_);
            _loc2_ = _loc1_.userData.data;
            if(_loc2_)
            {
               if(!(_loc2_.group == "wall" || _loc2_.group == "ground" || _loc2_.group == "role" || _loc2_.group == "battleGateWay"))
               {
                  _loc4_.bodies.remove(_loc1_);
               }
            }
            _loc7_++;
         }
      }
      
      private function checkpause() : void
      {
         if(GameFrame.getCurrentFrame() && !GameFrame.getCurrentFrame().isPause && !_readyRun)
         {
            SimpleTextLog.getIns().log2("GameFrame.getCurrentFrame().isPause=" + GameFrame.getCurrentFrame().isPause);
            GameFrame.getCurrentFrame().pause();
         }
      }
   }
}

