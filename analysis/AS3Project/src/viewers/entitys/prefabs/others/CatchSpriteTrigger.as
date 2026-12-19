package viewers.entitys.prefabs.others
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.MathUtil;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import models.managers.BattleModelManager;
   import viewers.container.BattleMap;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class CatchSpriteTrigger extends WTrigger
   {
      
      private var params:Object;
      
      private var arr:Array = [];
      
      private var tempCd:int = 1000;
      
      private var size:int = 50;
      
      private var g_w:int;
      
      private var g_h:int;
      
      private var _distPosxy:Object = [];
      
      private var _distPosy:Object = [];
      
      private var wts:Vector.<WTrigger> = new Vector.<WTrigger>();
      
      private var first:Array = [];
      
      private var firstTime:int = 300;
      
      private var fengTime:int;
      
      private var maxScale:int = 1;
      
      public function CatchSpriteTrigger(param1:ObjectVO)
      {
         var _loc2_:int = 0;
         super(param1);
         params = JSON.parse(this.objvo.properties.params);
         this.arr = [redParam,greenParam,purpleParam];
         this.g_w = distRec[2] / size;
         this.g_h = distRec[3] / size;
         if(firstWaveCount > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < firstWaveCount)
            {
               first = first.concat(MathUtil.randNum(0,2));
               _loc2_ += 3;
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc2_:* = undefined;
         _loc2_ = undefined;
         super.advanceTime(param1);
         if(first.length > 0)
         {
            firstTime -= param1;
            if(firstTime <= 0)
            {
               create(first.shift());
               firstTime = 300;
            }
            return;
         }
         if(this.tempCd > 0)
         {
            this.tempCd -= param1;
         }
         if(this.tempCd <= 0)
         {
            this.create();
            if(fengTime > 0)
            {
               _loc4_ = int(additional.effect.addSummon);
               while(_loc4_ > 0)
               {
                  _loc4_--;
                  this.create();
               }
            }
            this.tempCd = this.summonCd + this.summonCdDt * BattleModelManager.getIns().getRandom();
         }
         _loc5_ = additional.summon.length - 1;
         while(_loc5_ >= 0)
         {
            _loc3_ = additional.summon[_loc5_];
            if(!_loc3_.hasOwnProperty("currTime"))
            {
               _loc3_.currTime = _loc3_.time + _loc3_.timeDt * BattleModelManager.getIns().getRandom();
            }
            _loc3_.currTime -= param1;
            if(_loc3_.currTime <= 0)
            {
               fengTime = _loc3_.duration + _loc3_.durationDt * BattleModelManager.getIns().getRandom();
               additional.summon.splice(_loc5_,1);
               _loc2_ = Prefab.getObjByName(additional.effect.itemName);
               if(_loc2_)
               {
                  _loc2_.active = true;
               }
               this.maxScale = 2;
               EventManager.emit("feng_tip");
            }
            _loc5_--;
         }
         if(fengTime > 0)
         {
            fengTime -= param1;
            if(fengTime <= 0)
            {
               _loc2_ = Prefab.getObjByName(additional.effect.itemName);
               if(_loc2_)
               {
                  _loc2_.active = false;
               }
               this.maxScale = 1;
            }
         }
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
      
      private function create(param1:int = -1) : void
      {
         var _loc6_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc8_:Vector2D = null;
         if(param1 == -1)
         {
            param1 = int(MathUtil.randNum(0,2)[0]);
         }
         var _loc9_:Boolean = getHasMax(param1);
         if(_loc9_)
         {
            _loc6_ = [0,1,2];
            _loc2_ = 0;
            while(_loc6_.length > 0)
            {
               _loc4_ = _loc6_.shift();
               if(_loc4_ != param1)
               {
                  _loc9_ = getHasMax(param1);
                  if(!_loc9_)
                  {
                     param1 = _loc4_;
                     break;
                  }
                  _loc2_++;
               }
            }
            if(_loc2_ >= 2)
            {
               SimpleTextLog.getIns().log2("所有已达最大数量");
               return;
            }
         }
         var _loc14_:WTrigger = Prefab.getObjByName("s" + (param1 + 1));
         var _loc13_:ObjectVO = _loc14_.objvo.clone();
         _loc13_.properties.active = true;
         var _loc15_:Array = this.randDist();
         _loc13_.properties.distGrid = _loc15_;
         var _loc16_:Number = Number(MathUtil.randNum(1,3)[0]);
         if(_loc16_ == 1)
         {
            _loc16_ = 1;
            _loc13_.x = -100;
            _loc13_.y = BattleModelManager.getIns().getRandom() * BattleModelManager.getIns().levelInfo.height;
         }
         else if(_loc16_ == 2)
         {
            _loc13_.x = BattleModelManager.getIns().levelInfo.width + 100;
            _loc13_.y = BattleModelManager.getIns().getRandom() * BattleModelManager.getIns().levelInfo.height;
         }
         else if(_loc16_ == 3)
         {
            _loc13_.x = BattleModelManager.getIns().getRandom() * BattleModelManager.getIns().levelInfo.width;
            _loc13_.y = -100;
         }
         else if(_loc16_ == 4)
         {
            _loc13_.x = BattleModelManager.getIns().getRandom() * BattleModelManager.getIns().levelInfo.width;
            _loc13_.y = BattleModelManager.getIns().levelInfo.height + 100;
         }
         var _loc10_:Number = distRec[0] + _loc15_[0] * size;
         var _loc12_:Number = distRec[1] + _loc15_[1] * size;
         var _loc5_:Number = this.arr[param1].speed + this.arr[param1].speedDt * BattleModelManager.getIns().getRandom();
         var _loc11_:Vector2D = new Vector2D(_loc10_,_loc12_);
         _loc11_ = _loc11_.subtract(new Vector2D(_loc13_.x,_loc13_.y));
         var _loc3_:Number = _loc11_.length;
         _loc11_.normalize();
         _loc8_ = _loc11_.multiply(_loc5_);
         _loc13_.properties.speed = GameFrame.normalToBodyVelocity(_loc8_.x,_loc8_.y);
         _loc13_.properties.incomeTime = _loc3_ / _loc5_ * 1000;
         _loc13_.properties.stayTime = this.arr[param1].stay + this.arr[param1].stayDt * BattleModelManager.getIns().getRandom();
         _loc13_.properties.color = param1 + 1;
         _loc13_.properties.collisionSuccessCd = this.collisionSuccessCd;
         _loc13_.properties.collisionFailCd = this.collisionFailCd;
         var _loc7_:WTrigger = new SpriteEntity(_loc13_);
         if(_loc7_.display)
         {
            _loc7_.display.x = _loc13_.x + _loc13_.width / 2;
            _loc7_.display.y = _loc13_.y + _loc13_.height;
            BattleMap.Ins.addChild1(_loc7_.display,false);
         }
         Prefab.add(_loc7_);
         _distPosxy[_loc15_[1]][_loc15_[0]] = _loc7_;
         wts.push(_loc7_);
      }
      
      private function randDist() : Array
      {
         var _loc2_:WTrigger = null;
         var _loc1_:int = -1;
         var _loc3_:int = -1;
         if(!_distPosxy[_loc1_])
         {
            _distPosxy[_loc1_] = [];
         }
         while(!_distPosxy[_loc1_][_loc3_])
         {
            _loc1_ = BattleModelManager.getIns().getRandom() * this.g_h;
            _loc3_ = BattleModelManager.getIns().getRandom() * this.g_w;
            if(!_distPosxy[_loc1_])
            {
               _distPosxy[_loc1_] = [];
            }
            if(!_distPosxy[_loc1_][_loc3_])
            {
               _distPosxy[_loc1_][_loc3_] = 1;
            }
            else
            {
               _loc2_ = _distPosxy[_loc1_][_loc3_];
               if(_loc2_ && _loc2_.deleted)
               {
                  _distPosxy[_loc1_][_loc3_] = 0;
               }
            }
         }
         return [_loc3_,_loc1_];
      }
      
      private function get distRec() : Object
      {
         return this.params.param.distRec;
      }
      
      private function get redParam() : Object
      {
         return this.params.param.red;
      }
      
      private function get greenParam() : Object
      {
         return this.params.param.green;
      }
      
      private function get purpleParam() : Object
      {
         return this.params.param.purple;
      }
      
      private function get summonCd() : int
      {
         return this.params.param.summonCd;
      }
      
      private function get summonCdDt() : int
      {
         return this.params.param.summonCdDt;
      }
      
      private function get collisionSuccessCd() : int
      {
         return this.params.param.collisionSuccessCd || 600;
      }
      
      private function get collisionFailCd() : int
      {
         return this.params.param.collisionFailCd || 600;
      }
      
      private function get firstWaveCount() : int
      {
         return this.params.param.firstWaveCount || 0;
      }
      
      private function get additional() : Object
      {
         return this.params.param.additional;
      }
   }
}

