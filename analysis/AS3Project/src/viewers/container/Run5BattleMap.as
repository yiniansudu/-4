package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.KeyboardEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.MonsterBirthVO;
   import models.vo.MonsterConfigVO;
   import models.vo.RoleConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.phys.BodyType;
   import viewers.component.AnimationMovieclip;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.HurtEntity;
   
   public class Run5BattleMap extends Run1BattleMap
   {
      
      private var _go:Boolean;
      
      private var fixeds:Array;
      
      private var playerStartX:Number = -1;
      
      private var _isStarted:Boolean;
      
      private var _dropInfo:Object = {};
      
      private var TotalDis:int = 15000;
      
      private var _dropMonsters:Array = [];
      
      private var _boxs:Array = [];
      
      private var _deleyBoxTime:int = 0;
      
      private var rand:int;
      
      private var isBossPause:Boolean;
      
      private var checkPauseInter:int;
      
      public function Run5BattleMap()
      {
         super();
      }
      
      private function checkpause() : void
      {
         if(GameFrame.getCurrentFrame() && !GameFrame.getCurrentFrame().isPause && !_readyRun)
         {
            SimpleTextLog.getIns().log2("GameFrame.getCurrentFrame().isPause=" + GameFrame.getCurrentFrame().isPause);
            GameFrame.getCurrentFrame().pause();
         }
      }
      
      override protected function startRun() : void
      {
         super.startRun();
         clearInterval(this.checkPauseInter);
      }
      
      override protected function onMapComplete1() : void
      {
         var _loc1_:Object = null;
         if(this._levInfo && this._levInfo.param)
         {
            _loc1_ = JSON.parse(this._levInfo.param);
            this.TotalDis = _loc1_.totalDistance || this.TotalDis;
         }
         if(this._levInfo)
         {
            this._levInfo.closeSuitSkill = true;
         }
      }
      
      override protected function onKeyDown(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 74 || param1.keyCode == 97)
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
         if(param1.keyCode == 74 || param1.keyCode == 97)
         {
            if(_running)
            {
               return;
            }
         }
         super.onKeyUp(param1);
      }
      
      override protected function createBG() : void
      {
         var _loc1_:TMXLayer = null;
         var _loc2_:TMXLayer = null;
         var _loc4_:Bitmap = null;
         var _loc6_:DisplayObject = null;
         var _loc5_:int = 0;
         var _loc3_:Point = null;
         if(!_bitmap1)
         {
            _loc1_ = TMXLayer(_bgContainer.bg1.getChildAt(0));
            _loc2_ = TMXLayer(_bgContainer.bg1.getChildAt(1));
            _bitmap1 = _loc1_.getChildAt(0) as Bitmap;
            _bitmap2 = _loc2_.getChildAt(0) as Bitmap;
            _bgContainer.bg1.removeChildren();
         }
         if(this.rand == 1 || this.rand == 3 || this.rand == 5)
         {
            _loc4_ = new Bitmap(_bitmap2.bitmapData);
         }
         else if(this.rand == 2 || this.rand == 4 || this.rand == 6)
         {
            _loc4_ = new Bitmap(_bitmap1.bitmapData);
         }
         _loc4_.smoothing = false;
         _loc4_.x = _ww - 1200;
         _loc4_.y = 0;
         _bgContainer.bg1.addChild(_loc4_);
         _loc5_ = 0;
         while(_loc5_ < _bgContainer.bg1.numChildren)
         {
            _loc6_ = _bgContainer.bg1.getChildAt(_loc5_);
            _loc3_ = _loc6_.localToGlobal(new Point());
            if(_loc3_.x < -1200)
            {
               _bgContainer.bg1.removeChildAt(_loc5_);
               break;
            }
            _loc5_++;
         }
      }
      
      override protected function createUI() : void
      {
         super.createUI();
         if(_run_tip1)
         {
            _run_tip1.mc.mx.visible = false;
            _run_tip1.mc.mc.visible = false;
            _run_tip1.mc.mc_r1.visible = false;
            _run_tip1.mc.mc_r2.visible = false;
            _run_tip1.mc.mc_r3.visible = false;
            _run_tip1.mc.mc_r4.visible = false;
            _run_tip1.mc.mc_r5.visible = true;
         }
         var _loc1_:Class = AssetManager.getIns().getClass("mission","run_tip5");
         _runTip2 = new _loc1_();
         tipsprite.addChild(_runTip2);
         _runTip2.x = 940 / 2;
         _runTip2.y = 10;
         _runTip2.mc_mask.scaleX = 0;
         _runTip2.mc_xing.x = _runTip2.mc_mask.x + _runTip2.mc_mask.width;
      }
      
      override protected function createRunTip2() : void
      {
         _isStarted = true;
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:Boolean = false;
         var _loc8_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5);
         if(param1.configVo is MonsterConfigVO)
         {
            _loc7_ = true;
            if(param6 && param6.hasOwnProperty("isBoss"))
            {
               _loc7_ = false;
            }
            if(!_boss && _loc7_)
            {
               _boss = _loc8_;
               _loc8_.addHatred(UserModelManager.getIns().playerUserVo1.entitieId,1);
               if(_player2)
               {
                  _loc8_.addHatred(UserModelManager.getIns().playerUserVo2.entitieId,1);
               }
            }
            else
            {
               this._dropMonsters.push(_loc8_);
            }
         }
         return _loc8_;
      }
      
      override protected function topause(param1:UserVO) : void
      {
         if(!_boss)
         {
            super.topause(param1);
            this.isBossPause = true;
            checkPauseInter = setInterval(this.checkpause,33);
         }
      }
      
      override public function createMonster2(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null, param7:Object = null) : void
      {
         if(param7 && MonsterBirthVO(param7).properties.hasOwnProperty("isManualScreen"))
         {
            if(!this._dropInfo[MonsterBirthVO(param7).properties.isManualScreen])
            {
               this._dropInfo[MonsterBirthVO(param7).properties.isManualScreen] = [];
            }
            param3 = 0;
            this._dropInfo[MonsterBirthVO(param7).properties.isManualScreen].push({
               "uvo":param1,
               "pos":param2,
               "birthId":param3,
               "parent":param4,
               "scaleX":param5,
               "obj":param6
            });
         }
      }
      
      override protected function createTip3() : void
      {
         if(_runTip3)
         {
            return;
         }
         super.createTip3();
         if(_runTip3)
         {
            _runTip3.mc.visible = false;
            _runTip3.mx.visible = false;
            _runTip3.mc_r1.visible = false;
            _runTip3.mc_r2.visible = false;
            _runTip3.mc_r3.visible = false;
            _runTip3.mc_r4.visible = true;
         }
      }
      
      override protected function showCatch(param1:int, param2:int, param3:int = 100) : void
      {
      }
      
      override protected function getExitPos() : Point
      {
         return new Point(_bossposition.x + 300,-1);
      }
      
      override public function goInNextScreen() : void
      {
         var _loc8_:int = 0;
         var _loc7_:MonsterEntity = null;
         var _loc6_:Point = null;
         var _loc3_:Array = null;
         var _loc9_:int = 0;
         var _loc4_:Object = null;
         var _loc5_:MonsterEntity = null;
         if(_go)
         {
            return;
         }
         _go = true;
         _bossposition = this._player1.position;
         if(_player1.isDie && _player2 && _player2.isDie == false)
         {
            _bossposition = this._player2.position;
         }
         super.goInNextScreen();
         if(this._dropInfo[0])
         {
            _loc8_ = 0;
            while(_loc8_ < _dropMonsters.length)
            {
               _loc7_ = _dropMonsters[_loc8_];
               if(_loc7_ && !_loc7_.isDie)
               {
                  _loc6_ = _loc7_.display.localToGlobal(new Point());
                  _loc7_.goToDie();
               }
               _loc8_++;
            }
            _dropMonsters.length = 0;
            _loc3_ = this._dropInfo[0];
            _loc9_ = 0;
            while(_loc9_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc9_];
               _loc4_.pos.x = _bossposition.x + 200;
               _loc5_ = this.createMonster(_loc4_.uvo,_loc4_.pos,1,_loc4_.parent,_loc4_.scaleX,_loc4_.obj);
               this._boxs.push(_loc5_);
               this._deleyBoxTime = 3000;
               _loc9_++;
            }
         }
         var _loc1_:Class = AssetManager.getIns().getClass("mission","escapeSuccess_tip");
         var _loc2_:AnimationMovieclip = new AnimationMovieclip(_loc1_,false);
         _loc2_.mc.x = GameData.stage.stageWidth / 2;
         _loc2_.mc.y = GameData.stage.stageHeight / 4;
         tipsprite.addChild(_loc2_.mc);
      }
      
      override protected function sendSlowPlay() : void
      {
      }
      
      override protected function checkBoss() : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         var _loc1_:Vector.<Entity> = undefined;
         if(_go || !_isStarted)
         {
            return;
         }
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         if(_player1)
         {
            if(playerStartX == -1)
            {
               playerStartX = _player1.position.x;
            }
            _loc2_ = this._player1.position.x;
            _loc5_ = this._player1.position.y;
            if(_player2 && _player2.isDie == false)
            {
               if(_player1.isDie)
               {
                  _loc2_ = 2147483647;
                  _loc5_ = 2147483647;
               }
               _loc2_ = Math.min(_loc2_,this.player2.position.x);
               _loc5_ = Math.min(_loc5_,this.player2.position.y);
            }
         }
         if(_player1 || _player2)
         {
            _loc3_ = (_loc2_ - this.playerStartX) / TotalDis;
            if(_loc3_ >= 1)
            {
               _loc3_ = 1;
               if(_boss)
               {
                  _boss.goToDieNoKillBySelf();
                  _boss = null;
               }
            }
            if(_runTip2)
            {
               _runTip2.mc_mask.scaleX = _loc3_;
               _runTip2.mc_xing.x = _runTip2.mc_mask.x + _runTip2.mc_mask.width;
            }
         }
         if(_boss)
         {
            _boss.walkTo(_loc2_,_loc5_);
            _loc4_ = _boss.position.x;
            _loc1_ = BattleModelManager.getIns().getManInAttackRangeView(_boss,"attack1");
            if(_loc2_ - _loc4_ >= 400 && !_boss.getIsAttacking())
            {
               _boss.toAttack(71);
               return;
            }
            if(_loc1_.length > 0 && !_boss.getIsAttacking())
            {
               _boss.toAttack(41);
            }
         }
      }
      
      override protected function onEnter(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Point = null;
         var _loc4_:int = 0;
         _loc2_ = null;
         if(!_go)
         {
            _player1.handKey(68,1);
            _player1.keyControl.double = true;
            if(_player2)
            {
               _player2.handKey(39,1);
               _player2.keyControl.double = true;
            }
         }
         super.onEnter(param1);
         if(_go)
         {
            if(_deleyBoxTime > 0)
            {
               _deleyBoxTime -= param1;
               if(_deleyBoxTime <= 0)
               {
                  _loc5_ = 0;
                  while(_loc5_ < _boxs.length)
                  {
                     MonsterEntity(_boxs[_loc5_]).playAni(100,true);
                     ApplicationFacade.getInstance().sendNotification("cmdEntityDead",_boxs[_loc5_],null);
                     _loc5_++;
                  }
               }
            }
            return;
         }
         if(_objectC && _objectC.waters.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _objectC.waters.length)
            {
               if(_objectC.waters[_loc3_].objectVo.properties.fixedx)
               {
                  _objectC.waters[_loc3_].getBody().type = BodyType.KINEMATIC;
                  _loc2_ = this.localToGlobal(new Point());
                  _objectC.waters[_loc3_].getBody().position.x = -_loc2_.x + _objectC.waters[_loc3_].getBody().bounds.width / 2;
               }
               _loc3_++;
            }
         }
         if(this.fixeds && this.fixeds.length > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < this.fixeds.length)
            {
               _loc2_ = this.localToGlobal(new Point());
               if(this.fixeds[_loc4_].body)
               {
                  this.fixeds[_loc4_].body.position.x = -_loc2_.x + this.fixeds[_loc4_].body.bounds.width / 2;
               }
               _loc4_++;
            }
         }
      }
      
      override protected function onDrawAfter() : void
      {
         var _loc1_:int = 0;
         super.onDrawAfter();
         if(_objectC && _objectC.items.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < _objectC.items.length)
            {
               if(_objectC.items[_loc1_] && _objectC.items[_loc1_].properties && _objectC.items[_loc1_].properties.properties.fixedx)
               {
                  if(!this.fixeds)
                  {
                     this.fixeds = [];
                  }
                  if(this.fixeds.indexOf(_objectC.items[_loc1_]) < 0)
                  {
                     this.fixeds.push(_objectC.items[_loc1_]);
                  }
               }
               _loc1_++;
            }
         }
      }
      
      override protected function clearHurtEntity() : void
      {
         var _loc2_:int = 0;
         var _loc1_:HurtEntity = null;
         var _loc3_:Vector.<Entity> = BattleModelManager.getIns().entitys.concat();
         _loc2_ = 0;
         for(; _loc2_ < _loc3_.length; _loc2_++)
         {
            _loc1_ = _loc3_[_loc2_] as HurtEntity;
            if(_loc1_)
            {
               _loc1_.destory();
            }
            else if(_loc3_[_loc2_] && _loc3_[_loc2_].body && _loc3_[_loc2_].body.userData.data)
            {
               if(_loc3_[_loc2_].properties && _loc3_[_loc2_].properties.properties)
               {
                  SimpleTextLog.getIns().log2("es[j].body.userData.data.group",_loc3_[_loc2_].properties.properties.groupType,_loc3_[_loc2_].properties.properties.screen);
                  if(_loc3_[_loc2_].properties.properties.groupType == "ground" && _loc3_[_loc2_].properties.properties.screen != 1)
                  {
                     _loc3_[_loc2_].destory();
                     continue;
                  }
               }
               if(_loc3_[_loc2_].body.userData.data.group == "groupItem")
               {
                  _loc3_[_loc2_].destory();
               }
            }
         }
         _loc3_ = null;
      }
      
      override protected function createRand() : int
      {
         if(_nowScreen <= 2)
         {
            return 1;
         }
         return BattleModelManager.getIns().getRandom() * 5 + 2;
      }
      
      override protected function onRand(param1:int) : int
      {
         this.rand = param1;
         return super.onRand(param1);
      }
      
      override protected function buildMonster(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc10_:int = 0;
         var _loc9_:Vector2D = null;
         var _loc7_:RoleConfigVO = null;
         var _loc2_:UserVO = null;
         var _loc5_:MonsterEntity = null;
         var _loc8_:Number = NaN;
         var _loc6_:int = 0;
         _loc5_ = null;
         var _loc4_:Point = null;
         super.buildMonster(param1);
         if(this._dropInfo[param1])
         {
            _loc3_ = this._dropInfo[param1];
            _loc10_ = 0;
            while(_loc10_ < _loc3_.length)
            {
               _loc9_ = _loc3_[_loc10_].pos;
               _loc9_ = _loc9_.clone();
               _loc9_.x = _loc9_.x + (_ww - 1200);
               _loc7_ = _loc3_[_loc10_].uvo.configVo;
               _loc2_ = UserVO.buildFrom(_loc7_ as MonsterConfigVO);
               _loc2_.charID = _loc7_.id;
               _loc2_.configVo = _loc7_.clone();
               _loc2_.enabled = true;
               _loc2_.type = "monster";
               _loc5_ = this.createMonster(_loc2_,_loc9_,_loc3_[_loc10_].birthId,_loc3_[_loc10_].parent,_loc3_[_loc10_].scaleX,{"isBoss":false});
               _loc8_ = _ww - 1200;
               _loc5_.setScreen(new Rectangle(_loc8_,0,1200,_camera.stagePort.height));
               _loc10_++;
            }
         }
         _loc6_ = 0;
         while(_loc6_ < _dropMonsters.length)
         {
            _loc5_ = _dropMonsters[_loc6_];
            if(_loc5_ && !_loc5_.isDie)
            {
               _loc4_ = _loc5_.display.localToGlobal(new Point());
               if(_loc4_.x < -300)
               {
                  _loc5_.goToDie();
               }
            }
            _loc6_++;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         clearInterval(this.checkPauseInter);
      }
      
      override public function addNewPet(param1:UserVO) : void
      {
      }
      
      override public function setPetOnOff(param1:UserVO) : void
      {
      }
   }
}

