package viewers.entitys.prefabs.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.ManModelManager;
   import models.proxys.SummerSurfingProxy;
   import models.vo.MonsterConfigVO;
   import models.vo.SummerSurfingVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.man.SummerRoleEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class SummerGameTrigger extends WTrigger
   {
      
      private var bgs:Array = [];
      
      private var arr:Array = [];
      
      private var tempCd:int = 1000;
      
      private var size:int = 50;
      
      private var g_w:int;
      
      private var g_h:int;
      
      private var _distPosxy:Object = [];
      
      private var _distPosy:Object = [];
      
      private var wts:Vector.<SummerItemEntity> = new Vector.<SummerItemEntity>();
      
      private var first:Array = [];
      
      private var firstTime:int = 300;
      
      private var fengTime:int;
      
      private var maxScale:int = 1;
      
      private var distance:Number = 0;
      
      private var gameObj:Object;
      
      private var _stop:Boolean;
      
      private var _curTime:Number = 0;
      
      private var currStopObj:Object = {};
      
      private var wave:SummerItemEntity;
      
      private var speedScale:Number = 1;
      
      private var currEffects:Array = [];
      
      private var currSpeedScale:Number;
      
      private var currChanges:Array;
      
      private var speedCfg:Array;
      
      private var proxy:SummerSurfingProxy;
      
      private var cfg:SummerSurfingVO;
      
      private var level:LevelConfigVO;
      
      private var _win:Boolean;
      
      private var groups:Array;
      
      private var groupRange:*;
      
      private var _poss:Array;
      
      private var _changeDistance:Array;
      
      private var _shark:SummerItemEntity;
      
      private var _seagullObj:Object;
      
      private var _sharklObj:Object;
      
      private var _currItemTime:Number;
      
      private var ID:int = 1;
      
      private var _roleCfg:Object;
      
      private var test:Object;
      
      public function SummerGameTrigger(param1:ObjectVO)
      {
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _loc2_ = null;
         _loc3_ = 0;
         super(param1);
         proxy = ApplicationFacade.getInstance().retrieveProxy("SummerSurfingProxy") as SummerSurfingProxy;
         proxy.parseAllGroup_Item();
         level = BattleModelManager.getIns().levelInfo;
         cfg = proxy.getConfigByStageId(level.id);
         groupRange = cfg.groupRange.split("|");
         _loc5_ = 0;
         while(_loc5_ < groupRange.length)
         {
            _loc2_ = groupRange[_loc5_].split(",");
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc2_[_loc3_] = parseInt(_loc2_[_loc3_]);
               _loc3_++;
            }
            groupRange[_loc5_] = _loc2_;
            _loc5_++;
         }
         speedCfg = cfg.speedUp.split("|");
         _loc4_ = 0;
         while(_loc4_ < speedCfg.length)
         {
            _loc2_ = speedCfg[_loc4_].split(",");
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc2_[_loc3_] = parseFloat(_loc2_[_loc3_]);
               _loc3_++;
            }
            speedCfg[_loc4_] = _loc2_;
            _loc4_++;
         }
         this._changeDistance = cfg.sceneChange.split(",");
         if(this.objvo.properties.hasOwnProperty("test"))
         {
            test = JSON.parse(this.objvo.properties.test);
            if(test.sceneChange)
            {
               this._changeDistance = test.sceneChange;
            }
         }
         if(isNaN(cfg.sharkSpeed))
         {
            cfg.sharkSpeed = getSharkCfg().speed;
         }
         if(!getSharkCfg().showTip)
         {
            getSharkCfg().showTip = 7500 * cfg.perMeter;
         }
      }
      
      public function get isWin() : Boolean
      {
         return _win;
      }
      
      private function get currState() : String
      {
         return this.gameObj.bgState[this.gameObj.bgIndex];
      }
      
      public function getSeagull() : Object
      {
         var _loc1_:Object = null;
         if(!_seagullObj)
         {
            if(this.objvo.properties.seagull)
            {
               _loc1_ = JSON.parse(this.objvo.properties.seagull);
            }
            else
            {
               _loc1_ = {
                  "id":4134,
                  "cd":10000,
                  "x":[-100,-200],
                  "y":[200,400]
               };
            }
            _loc1_.currCd = 1;
            _seagullObj = _loc1_;
         }
         return _seagullObj;
      }
      
      public function getSharkCfg() : Object
      {
         var _loc1_:Object = null;
         if(!_sharklObj)
         {
            if(this.objvo.properties.shark)
            {
               _loc1_ = JSON.parse(this.objvo.properties.shark);
            }
            else
            {
               _loc1_ = {
                  "appear_distance":3000,
                  "speed":10000
               };
            }
            _loc1_.currCd = 1;
            _sharklObj = _loc1_;
         }
         return _sharklObj;
      }
      
      public function getRoleCfg() : Object
      {
         var _loc1_:Object = null;
         if(!_roleCfg)
         {
            _loc1_ = JSON.parse(this.objvo.properties.role);
            _loc1_.upSpeed = cfg.upSpeed;
            _roleCfg = _loc1_;
         }
         return _roleCfg;
      }
      
      private function get changeDistance() : Number
      {
         if(this._changeDistance.length > 0)
         {
            return this._changeDistance[0];
         }
         return Infinity;
      }
      
      private function getItemY(param1:int) : Number
      {
         if(!cfg.poss)
         {
            cfg.poss = "100,200,300,400,500";
         }
         if(!_poss)
         {
            _poss = cfg.poss.split(",");
         }
         return _poss[param1 - 1];
      }
      
      public function Start() : void
      {
         var _loc12_:int = 0;
         var _loc6_:Object = null;
         var _loc10_:Number = NaN;
         var _loc3_:Class = null;
         var _loc5_:Sprite = null;
         var _loc11_:* = undefined;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:String = AssetsURL.getMapURL(BattleModelManager.getIns().levelInfo.mapURL + ".swf");
         var _loc1_:AssetItem = AssetManager.getIns().getAsset(_loc7_);
         var _loc2_:Object = JSON.parse(this.objvo.properties.bgs);
         bgs;
         var _loc4_:TMXLayer = getBgByName("bg10");
         _loc4_.removeChildren();
         _loc12_ = 0;
         while(_loc12_ < _loc2_.length)
         {
            _loc6_ = _loc2_[_loc12_];
            _loc6_.swi = 1;
            _loc6_.bg = [];
            _loc6_.bg2 = [];
            if(_loc6_.name == "game")
            {
               _loc6_.state = 0;
               _loc6_.bgIndex = 0;
               _loc6_.changeDistance = 1000;
               this.gameObj = _loc6_;
               this.bgs.push(_loc6_);
               _loc6_.speedX = cfg.roleSpeed;
            }
            else
            {
               if(_loc6_.name == "_water")
               {
                  _loc6_.speedX = cfg.roleSpeed;
               }
               _loc10_ = 1200;
               if(!_loc6_.hasOwnProperty("spaceX"))
               {
                  _loc6_.spaceX = 1200;
               }
               _loc10_ = Number(_loc6_.spaceX);
               _loc3_ = _loc1_.loaderInfo.applicationDomain.getDefinition("day" + _loc6_.name) as Class;
               _loc5_ = new Sprite();
               _loc4_.addChild(_loc5_);
               _loc11_ = new _loc3_();
               _loc8_ = 0;
               while(_loc8_ < 2)
               {
                  _loc6_.bitmap = new Bitmap(_loc11_);
                  _loc6_.bitmap.x = _loc8_ * _loc10_;
                  _loc6_.bitmap.y = _loc6_.y;
                  _loc5_.addChild(_loc6_.bitmap);
                  _loc6_.bg.push(_loc6_.bitmap);
                  _loc8_++;
               }
               _loc8_ = 0;
               while(_loc8_ < 2)
               {
                  _loc6_.bitmap = new Bitmap(_loc11_);
                  _loc6_.bitmap.x = _loc8_ * _loc10_;
                  _loc6_.bitmap.y = _loc6_.y;
                  _loc5_.addChild(_loc6_.bitmap);
                  _loc6_.bg2.push(_loc6_.bitmap);
                  _loc6_.bitmap.visible = false;
                  _loc8_++;
               }
               _loc6_.sprite = _loc5_;
               _loc6_.bitmapData = [_loc11_];
               _loc9_ = 1;
               while(_loc9_ < gameObj.bgState.length)
               {
                  _loc3_ = _loc1_.loaderInfo.applicationDomain.getDefinition(gameObj.bgState[_loc9_] + _loc6_.name) as Class;
                  _loc6_.bitmapData.push(new _loc3_());
                  _loc9_++;
               }
               this.bgs.push(_loc6_);
            }
            _loc12_++;
         }
         wave = Prefab.getObjByName("wave");
         wave.objvo.properties.cfg = {"effectType":-1};
         wave.objvo.properties.defaultAnimation = "day";
         wave.objvo.properties.speed = new Vector2D(cfg.waveSpeed,0);
         this.groups = proxy.groups.concat();
         BattleMap.Ins.addChildManTop(wave.display);
      }
      
      private function getWaveSpeed() : Number
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:Number = 0;
         _loc3_ = 0;
         while(_loc3_ < speedCfg.length)
         {
            _loc2_ = speedCfg[_loc3_];
            if(gameObj.x > _loc2_[0])
            {
               _loc1_ = Number(_loc2_[2]);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function getGameSpeed() : Number
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:Number = 0;
         _loc3_ = 0;
         while(_loc3_ < speedCfg.length)
         {
            _loc2_ = speedCfg[_loc3_];
            if(gameObj.x > _loc2_[0])
            {
               _loc1_ = Number(_loc2_[1]);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc18_:int = 0;
         var _loc7_:Object = null;
         _loc18_ = 0;
         _loc7_ = null;
         var _loc11_:Number = NaN;
         var _loc17_:int = 0;
         var _loc2_:Array = null;
         var _loc8_:int = 0;
         var _loc16_:Object = null;
         var _loc13_:Sprite = null;
         var _loc4_:Bitmap = null;
         var _loc5_:int = 0;
         var _loc19_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc15_:Bitmap = null;
         var _loc6_:int = 0;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc14_:Number = NaN;
         var _loc12_:Number = NaN;
         if(isWin)
         {
            return;
         }
         super.advanceTime(param1);
         if(currStopObj.cd > 0)
         {
            currStopObj.cd -= param1;
            if(currStopObj.cd <= 0)
            {
               _stop = false;
            }
         }
         if(currStopObj.hurtStandTime > 0)
         {
            currStopObj.hurtStandTime -= param1;
            if(currStopObj.hurtStandTime <= 0)
            {
               currStopObj.role.armature.animation.gotoAndPlay("runNormal");
            }
         }
         _loc18_ = 0;
         while(_loc18_ < currEffects.length)
         {
            _loc7_ = currEffects[_loc18_];
            _loc7_.cd = _loc7_.cd - param1;
            if(_loc7_.cd <= 0)
            {
               if(_loc7_.type == 1 || _loc7_.type == 2)
               {
                  speedScale += -_loc7_.value;
               }
               _loc7_.value = 0;
            }
            _loc18_++;
         }
         _loc18_ = currEffects.length - 1;
         while(_loc18_ >= 0)
         {
            _loc7_ = currEffects[_loc18_];
            if(_loc7_.cd <= 0)
            {
               currEffects.splice(_loc18_,1);
            }
            _loc18_--;
         }
         if(!getSharkCfg().has)
         {
            if(this.gameObj.x >= getSharkCfg().appear_distance)
            {
               getSharkCfg().has = true;
               createShark();
            }
         }
         if(!_stop)
         {
            _curTime += param1;
            _loc11_ = 0;
            _loc17_ = 0;
            while(_loc17_ < groupRange.length)
            {
               if(isNaN(_currItemTime))
               {
                  _loc2_ = groupRange[_loc17_];
                  if(_curTime >= _loc2_[0])
                  {
                     _currItemTime = _loc11_ = _loc2_[1] + (_loc2_[2] - _loc2_[1]) * BattleModelManager.getIns().getRandom();
                  }
               }
               _loc17_++;
            }
            if(_curTime >= _currItemTime)
            {
               _curTime = 0;
               _currItemTime = NaN;
               createItem();
            }
            _loc8_ = 0;
            while(_loc8_ < this.bgs.length)
            {
               _loc16_ = this.bgs[_loc8_];
               _loc13_ = _loc16_.sprite;
               _loc16_.currSpeedX = _loc16_.speedX * (param1 / 1000) * (speedScale + getGameSpeed());
               _loc16_.x += _loc16_.currSpeedX;
               if(_loc16_.name != "game")
               {
                  if(_loc16_.x > _loc16_.spaceX * _loc16_.swi)
                  {
                     _loc16_.swi++;
                     _loc4_ = _loc16_.bg.shift();
                     _loc4_.x = _loc4_.x + _loc16_.spaceX * 2;
                     _loc16_.bg.push(_loc4_);
                     _loc4_ = _loc16_.bg2.shift();
                     _loc4_.x = _loc4_.x + _loc16_.spaceX * 2;
                     _loc16_.bg2.push(_loc4_);
                  }
                  _loc13_.x = -_loc16_.x;
               }
               _loc8_++;
            }
            _loc5_ = wts.length - 1;
            while(_loc5_ >= 0)
            {
               _loc19_ = 0;
               if(wts[_loc5_].moveUpSpeed > 0)
               {
                  _loc3_ = getScale(wts[_loc5_].objvo.y);
                  wts[_loc5_].checkScale(_loc3_);
                  _loc19_ += param1 / 1000 * wts[_loc5_].moveUpSpeed;
               }
               wts[_loc5_].step(param1,-this.gameObj.currSpeedX + _loc19_);
               if(wts[_loc5_].objvo.x <= -100)
               {
                  wts[_loc5_].destroy();
                  wts.splice(_loc5_,1);
               }
               _loc5_--;
            }
            checkCreateItem();
            if(currChanges)
            {
               _loc6_ = 0;
               while(_loc6_ < currChanges.length)
               {
                  _loc15_ = currChanges[_loc6_];
                  _loc15_.alpha = _loc15_.alpha + 0.1;
                  if(_loc15_.alpha >= 1)
                  {
                     _loc15_.visible = false;
                  }
                  _loc6_++;
               }
               if(_loc15_.alpha >= 1)
               {
                  currChanges = null;
                  endChange();
               }
            }
            if(this.gameObj.x >= this.changeDistance && this.gameObj.state == 0)
            {
               this.gameObj.state = 1;
               _loc9_ = currState;
               changeBgs();
               this._changeDistance.shift();
               _loc10_ = currState;
               wave.PlayAni(_loc9_ + "_" + _loc10_);
            }
            this.distance = this.gameObj.x / this.cfg.perMeter;
            level.fu = this.distance;
            if(this.cfg.meterMax > 0 && level.fu >= this.cfg.meterMax)
            {
               this._win = true;
               calPrize();
            }
         }
         if(_shark)
         {
            _loc14_ = Number(cfg.sharkSpeed || 280);
            _loc14_ = _loc14_ * (param1 / 1000) - this.gameObj.currSpeedX;
            _shark.step(param1,_loc14_);
            if(_shark.objvo.x <= -100)
            {
               _shark.destroy();
               _shark = null;
            }
         }
         if(wave)
         {
            _loc12_ = Number(wave.objvo.properties.speed.x);
            _loc12_ = _loc12_ * (1 + getWaveSpeed());
            _loc12_ = _loc12_ * (param1 / 1000) - this.gameObj.currSpeedX;
            wave.step(param1,_loc12_);
         }
         if(getSeagull().currCd > 0)
         {
            getSeagull().currCd = getSeagull().currCd - param1;
            if(getSeagull().currCd <= 0)
            {
               this.createSeagull();
            }
         }
         if(!getSharkCfg().flag && this.gameObj.x >= getSharkCfg().showTip)
         {
            getSharkCfg().flag = true;
            EventManager.emit("sharkAppear");
         }
      }
      
      private function endChange() : void
      {
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Sprite = null;
         var _loc5_:int = 0;
         var _loc1_:Bitmap = null;
         var _loc6_:BitmapData = null;
         var _loc3_:int = int(this.gameObj.bgIndex);
         _loc7_ = 0;
         while(_loc7_ < this.bgs.length)
         {
            _loc4_ = this.bgs[_loc7_];
            _loc2_ = _loc4_.sprite;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.bg.length)
            {
               _loc1_ = _loc4_.bg[_loc5_];
               _loc6_ = _loc4_.bitmapData[_loc3_];
               _loc1_.bitmapData = _loc6_;
               _loc5_++;
            }
            _loc7_++;
         }
         this.gameObj.state = 0;
      }
      
      private function changeBgs() : void
      {
         var _loc7_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Sprite = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:Bitmap = null;
         var _loc6_:BitmapData = null;
         this.gameObj.bgIndex++;
         if(this.gameObj.bgIndex >= this.gameObj.bgState.length)
         {
            this.gameObj.bgIndex = 0;
         }
         currChanges = [];
         _loc7_ = 0;
         while(_loc7_ < this.bgs.length)
         {
            _loc4_ = this.bgs[_loc7_];
            _loc2_ = _loc4_.sprite;
            _loc3_ = int(this.gameObj.bgIndex);
            _loc5_ = 0;
            while(_loc5_ < _loc4_.bg2.length)
            {
               _loc1_ = _loc4_.bg2[_loc5_];
               _loc6_ = _loc4_.bitmapData[_loc3_];
               _loc1_.bitmapData = _loc6_;
               _loc1_.visible = true;
               _loc1_.alpha = 0;
               currChanges.push(_loc1_);
               _loc5_++;
            }
            _loc7_++;
         }
      }
      
      private function checkCreateItem() : void
      {
      }
      
      public function ToCatch(param1:SummerRoleEntity, param2:SummerItemEntity) : void
      {
         var _loc3_:Vec2 = null;
         if(param2.effectType == 1 || param2.effectType == 2)
         {
            currEffects.push({
               "type":param2.effectType,
               "cd":param2.effectTime,
               "value":param2.effectValue
            });
            speedScale += param2.effectValue;
            if(param2.hurtStand2Time > 0)
            {
               currStopObj.hurtStandTime = param2.hurtStand2Time;
               param1.armature.animation.gotoAndPlay("hurtStand2");
               param1.OnHurtStand2_4(param2.hurtStand2Time);
               currStopObj.role = param1;
            }
            if(param2.effectType == 1)
            {
               param2.destroy();
            }
         }
         else if(param2.effectType == 3)
         {
            this.stop(true);
            currStopObj.cd = param2.effectTime;
            currStopObj.hurtStandTime = param2.hurtStand3Time;
            param1.armature.animation.gotoAndPlay("hurtStand3");
            param1.OnHurtStand2_4(param2.hurtStand3Time);
            currStopObj.role = param1;
            _loc3_ = param1.bodyPosition;
            _loc3_.y = param2.Rigid.position.y;
         }
         else if(param2.effectType == 4)
         {
            this.stop(true);
            currStopObj.hurtStandTime = param2.hurtStand4Time;
            param1.armature.animation.gotoAndPlay("hurtStand4");
            param1.OnHurtStand2_4(param2.hurtStand4Time);
            currStopObj.role = param1;
         }
         else if(param2.effectType == 11)
         {
            if(param2.giveItem())
            {
               param2.giveItem();
               if(cfg.bonus > 0)
               {
                  level.fu3 += 1;
               }
            }
            param2.destroy();
         }
         else if(param2.effectType == -1)
         {
            this.stop(true);
            this._win = true;
            calPrize();
         }
         if(currStopObj)
         {
            SimpleTextLog.getIns().log2("currStopObj",currStopObj.hurtStandTime);
         }
      }
      
      public function OnHitItem(param1:SummerRoleEntity, param2:Object) : void
      {
         if(param2.effectType == 1 || param2.effectType == 2)
         {
            currEffects.push({
               "type":param2.effectType,
               "cd":param2.effectTime,
               "value":param2.effectValue
            });
            speedScale += param2.effectValue;
            if(param2.hurtStandTime > 0)
            {
               param1.OnHurtStand(param2);
               currStopObj.role = param1;
            }
            else if(param2.hurtStand2Time > 0)
            {
               currStopObj.hurtStandTime = param2.hurtStand2Time;
               param1.armature.animation.gotoAndPlay("hurtStand2");
               param1.OnHurtStand2_4(param2.hurtStand2Time);
               currStopObj.role = param1;
            }
         }
      }
      
      public function OnDropItem(param1:Object) : void
      {
         var _loc2_:int = int(param1.SummerSurfingItemID);
         addItemById(_loc2_,1,param1.x,param1.y);
      }
      
      public function ToExit(param1:SummerRoleEntity, param2:SummerItemEntity) : void
      {
         if(param2.effectType == 4)
         {
            this.stop(false);
         }
      }
      
      private function stop(param1:Boolean) : void
      {
         _stop = param1;
         this.gameObj.currSpeedX = 0;
      }
      
      private function getHasMax(param1:int) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:WTrigger = null;
         var _loc3_:int = 0;
         _loc4_ = wts.length - 1;
         while(_loc4_ >= 0)
         {
            _loc2_ = wts[_loc4_];
            if(_loc2_ && !_loc2_.deleted)
            {
               if(_loc2_.objvo.properties.color == param1 + 1)
               {
                  _loc3_++;
               }
            }
            if(_loc2_ && _loc2_.deleted)
            {
               wts.slice(_loc4_,1);
            }
            _loc4_--;
         }
         if(_loc3_ >= this.arr[param1].max * this.maxScale)
         {
            SimpleTextLog.getIns().log2("已达最大数量",param1);
            return true;
         }
         return false;
      }
      
      private function createItem() : void
      {
         var _loc1_:Object = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc2_:Number = 0;
         var _loc3_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < this.groups.length)
         {
            _loc1_ = this.groups[_loc7_];
            _loc1_.probability = Number(_loc1_.probability);
            if(this.gameObj.x >= _loc1_.distance[0] && (this.gameObj.x < _loc1_.distance[1] || _loc1_.distance[1] == -1))
            {
               _loc2_ += _loc1_.probability;
               _loc3_.push(_loc1_);
            }
            _loc7_++;
         }
         if(_loc3_.length == 0)
         {
            return;
         }
         _loc1_ = null;
         _loc2_ *= BattleModelManager.getIns().getRandom();
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc2_ <= _loc3_[_loc4_].probability)
            {
               break;
            }
            _loc2_ -= _loc1_.probability;
            _loc4_++;
         }
         if(_loc1_)
         {
            _loc5_ = 1;
            while(_loc5_ <= 5)
            {
               _loc6_ = "pos" + _loc5_;
               if(test && test.itemId)
               {
                  _loc1_[_loc6_] = test.itemId;
               }
               addItemById(_loc1_[_loc6_],_loc5_);
               _loc5_++;
            }
         }
      }
      
      private function addItemById(param1:int, param2:int, param3:int = 2147483647, param4:int = 2147483647) : void
      {
         var _loc11_:Object = null;
         var _loc7_:Array = null;
         var _loc10_:WTrigger = null;
         var _loc8_:ObjectVO = null;
         var _loc5_:Vector2D = null;
         var _loc9_:SummerItemEntity = null;
         var _loc6_:Number = NaN;
         if(param1 > 0)
         {
            _loc11_ = proxy.items[param1];
            if(!_loc11_.width)
            {
               _loc7_ = _loc11_.bodyRec.split(",");
               _loc11_.width = int(_loc7_[2]);
               _loc11_.height = int(_loc7_[3]);
            }
            _loc11_;
            _loc10_ = Prefab.getObjByName("s1");
            _loc8_ = _loc10_.objvo.clone();
            _loc8_.properties.active = true;
            _loc8_.x = 940 + 260;
            _loc8_.y = getItemY(param2);
            _loc8_.width = _loc11_.width;
            _loc8_.height = _loc11_.height;
            _loc8_.name = "item_" + ++ID;
            if(param3 != 2147483647)
            {
               _loc8_.x = param3;
            }
            if(param4 != 2147483647)
            {
               _loc8_.y = param4;
            }
            _loc5_ = new Vector2D(-300,0);
            _loc8_.properties.speed = _loc5_;
            _loc8_.properties.cfg = _loc11_;
            _loc8_.properties.resourceId = _loc11_.resourceId;
            _loc9_ = new SummerItemEntity(_loc8_);
            _loc6_ = getScale(_loc8_.y);
            if(_loc9_.display)
            {
               _loc9_.display.x = _loc8_.x;
               _loc9_.display.y = _loc8_.y;
               BattleMap.Ins.addChild1(_loc9_.display,false);
               _loc9_.display.scaleX = _loc9_.display.scaleY = _loc6_;
            }
            _loc9_.checkScale(_loc6_);
            Prefab.add(_loc9_);
            wts.push(_loc9_);
         }
      }
      
      private function createShark() : void
      {
         var _loc6_:Object = {};
         _loc6_.effectType = 11;
         _loc6_.effectValue = cfg.bonus;
         _loc6_.monsterId = 4135;
         var _loc5_:WTrigger = Prefab.getObjByName("s1");
         var _loc2_:ObjectVO = _loc5_.objvo.clone();
         _loc2_.properties.active = true;
         _loc2_.x = 940;
         _loc2_.y = getItemY(int(Math.random() * 5) + 1);
         var _loc1_:Vector2D = new Vector2D(-300,0);
         _loc2_.properties.speed = _loc1_;
         _loc2_.properties.cfg = _loc6_;
         var _loc3_:MonsterConfigVO = ManModelManager.getIns().getManById(_loc6_.monsterId,"monster") as MonsterConfigVO;
         _loc2_.properties.resourceId = _loc3_.resourcesId;
         var _loc4_:SummerItemEntity = new SummerItemEntity(_loc2_);
         if(_loc4_.display)
         {
            _loc4_.display.x = _loc2_.x;
            _loc4_.display.y = _loc2_.y;
            BattleMap.Ins.addChild1(_loc4_.display,false);
         }
         Prefab.add(_loc4_);
         _shark = _loc4_;
      }
      
      private function createSeagull() : void
      {
         var _loc2_:int = int(getSeagull().id);
         var _loc4_:MonsterConfigVO = ManModelManager.getIns().getManById(_loc2_,"monster") as MonsterConfigVO;
         _loc4_ = _loc4_.clone() as MonsterConfigVO;
         _loc4_.classType = 4134;
         var _loc1_:UserVO = UserVO.buildFrom(_loc4_);
         _loc1_.type = _loc4_.getType();
         _loc1_.charID = _loc4_.id;
         _loc1_.configVo = _loc4_;
         _loc1_.campId = 2;
         var _loc3_:Number = BattleModelManager.getIns().getRandom();
         var _loc7_:int = getSeagull().x[0] + (getSeagull().x[1] - getSeagull().x[0]) * _loc3_;
         var _loc5_:int = getSeagull().y[0] + (getSeagull().y[1] - getSeagull().y[0]) * _loc3_;
         var _loc6_:Vector2D = new Vector2D(_loc7_,_loc5_);
         ApplicationFacade.getInstance().sendNotification("addMonster",{
            "userVo":_loc1_,
            "pos":_loc6_,
            "scaleX":1,
            "birthId":1,
            "parent":null
         });
         getSeagull().currCd = _seagullObj.cd;
      }
      
      private function calPrize() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Array = cfg.perPrize.split(";");
         var _loc1_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_].split(",");
            _loc2_[0] = int(_loc2_[0]);
            _loc2_[1] = int(_loc2_[1]);
            if(this.distance >= _loc2_[0])
            {
               _loc1_ = int(_loc2_[1]);
            }
            _loc4_++;
         }
         level.fu2 = _loc1_;
      }
      
      public function getScale(param1:Number) : Number
      {
         var _loc4_:Array = getRoleCfg().scaleRange;
         var _loc3_:Number = Number(_loc4_[0]);
         var _loc2_:Number = Number(_loc4_[1]);
         var _loc5_:Number = Number(_loc4_[2]);
         var _loc6_:Number = Number(_loc4_[3]);
         return _loc3_ + (param1 - _loc5_) / (_loc6_ - _loc5_) * (_loc2_ - _loc3_);
      }
      
      private function get additional() : Object
      {
         return this.bgs.param.additional;
      }
   }
}

