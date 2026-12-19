package viewers.entitys.others
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.engine.utils.StringUtil;
   import flash.geom.Rectangle;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import models.GameData;
   import models.GameEvent;
   import models.managers.BattleModelManager;
   import models.vo.MonsterBirthVO;
   import modules.skywars.RigidBody;
   import viewers.component.CreateMonsterTrigger;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class CheckBirthDead implements IAnimatable
   {
      
      private var objvo:ObjectVO;
      
      private var births:Array;
      
      private var mdead:Array;
      
      private var checks:Array;
      
      private var _time:Number = 0;
      
      private var birthVos:Array = [];
      
      public var deleted:Boolean;
      
      private var _stagerec:Rectangle;
      
      private var _int:uint;
      
      private var __totalTime:int = 1000;
      
      public function CheckBirthDead(param1:ObjectVO)
      {
         super();
         this.objvo = param1;
         if(this.objvo.properties.births)
         {
            this.mdead = [];
            this.checks = [];
            this.births = this.objvo.properties.births.split(",");
            GameFrame.juggler.add(this);
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         this._time += param1;
         if(this._time >= 500)
         {
            this._time -= 500;
            this.checkMids();
         }
      }
      
      private function checkMids() : void
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:Vector.<CreateMonsterTrigger> = undefined;
         var _loc17_:int = 0;
         var _loc1_:CreateMonsterTrigger = null;
         var _loc12_:MonsterBirthVO = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc14_:Array = null;
         var _loc13_:Array = null;
         var _loc15_:int = 0;
         _loc7_ = 0;
         var _loc11_:Entity = null;
         var _loc4_:Vector.<ICollide> = undefined;
         var _loc16_:int = 0;
         var _loc3_:PlayerEntity = null;
         var _loc9_:Boolean = true;
         _loc7_ = 0;
         while(_loc7_ < this.births.length)
         {
            _loc2_ = int(this.births[_loc7_]);
            _loc8_ = BattleModelManager.getIns().getCreateMonsterTrigger();
            if(_loc8_.length == 0)
            {
               _loc9_ = false;
            }
            _loc17_ = 0;
            while(_loc17_ < _loc8_.length)
            {
               if(_loc9_)
               {
               }
               _loc1_ = _loc8_[_loc17_];
               _loc5_ = 0;
               while(_loc5_ < _loc1_.monsterBirths.length)
               {
                  _loc12_ = _loc1_.monsterBirths[_loc5_];
                  if(_loc12_.id == _loc2_)
                  {
                     if(this.birthVos.indexOf(_loc12_) == -1)
                     {
                        this.birthVos.push(_loc12_);
                     }
                     if(_loc12_.lifeTotal > 0)
                     {
                        SimpleTextLog.getIns().log2("点=" + _loc2_ + "还有怪");
                        _loc9_ = false;
                     }
                     break;
                  }
                  _loc5_++;
               }
               _loc17_++;
            }
            _loc7_++;
         }
         if(this.birthVos.length != this.births.length)
         {
            _loc9_ = false;
         }
         else
         {
            _loc9_ = true;
            _loc6_ = 0;
            while(_loc6_ < this.birthVos.length)
            {
               if(birthVos[_loc6_].lifeTotal > 0)
               {
                  _loc9_ = false;
                  break;
               }
               _loc6_++;
            }
         }
         var _loc10_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         if(!_loc10_)
         {
            _loc10_ = new Vector.<ICollide>();
         }
         if(_loc9_)
         {
            if(this.objvo.properties.deleteNames)
            {
               deleteNames(StringUtil.getSepArray(this.objvo.properties.deleteNames));
            }
            if(this.objvo.properties.stageChange)
            {
               _loc14_ = String(this.objvo.properties.stageChange).split(",");
               _stagerec = new Rectangle(_loc14_[0],_loc14_[1],_loc14_[2],_loc14_[3]);
               if(BattleMap(BattleMap.Ins))
               {
                  BattleMap(BattleMap.Ins).updateRightWall2(_stagerec.x + _stagerec.width);
               }
               _int = setInterval(ddd,33);
            }
            if(this.objvo.properties.dispatchEvent)
            {
               GameData.stage.dispatchEvent(new GameEvent(this.objvo.properties.dispatchEvent,this.objvo.properties.dispatchEvent));
            }
            if(this.objvo.properties.activeObjs)
            {
               activeObj(this.objvo.properties.activeObjs.split(","));
            }
            if(this.objvo.properties.triggerNames)
            {
               _loc13_ = this.objvo.properties.triggerNames.split(",");
               _loc15_ = 0;
               while(_loc15_ < _loc13_.length)
               {
                  _loc7_ = 0;
                  while(_loc7_ < _loc13_.length)
                  {
                     _loc11_ = BattleMap.Ins.map.getEntityByName(_loc13_[_loc7_]);
                     if(_loc11_)
                     {
                        try
                        {
                           _loc11_.trigger(null);
                        }
                        catch(error:Error)
                        {
                        }
                     }
                     _loc7_++;
                  }
                  _loc15_++;
               }
            }
            if(this.objvo.properties.killAllMonster)
            {
               _loc4_ = BattleModelManager.getIns().getCamp2().concat();
               _loc16_ = 0;
               while(_loc16_ < _loc4_.length)
               {
                  _loc3_ = PlayerEntity(_loc4_[_loc16_]);
                  if(_loc3_)
                  {
                     _loc3_.goToDieNoKillBySelf();
                  }
                  _loc16_++;
               }
            }
            this.destroy();
         }
      }
      
      private function deleteNames(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:TMXLayer = null;
         var _loc3_:Entity = null;
         var _loc2_:* = undefined;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = getBgByName(param1[_loc5_]);
            if(_loc4_)
            {
               _loc4_.destroy();
            }
            else
            {
               _loc3_ = this.getMapEntityByName(param1[_loc5_]);
               if(_loc3_)
               {
                  _loc3_.destory();
               }
               if(!_loc3_)
               {
                  _loc2_ = Prefab.getObjByName(param1[_loc5_]);
                  if(_loc2_ is WTrigger)
                  {
                     WTrigger(_loc2_).destroy();
                  }
                  if(_loc2_ is RigidBody)
                  {
                     RigidBody(_loc2_).Destroy();
                  }
               }
            }
            _loc5_++;
         }
      }
      
      private function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         if(!_loc3_.layers)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.layers.length)
         {
            _loc2_ = _loc3_.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
      
      private function getMapEntityByName(param1:String) : Entity
      {
         var _loc2_:Map = BattleMap.Ins.map;
         if(!_loc2_)
         {
            return null;
         }
         return _loc2_.getEntityByName(param1);
      }
      
      private function activeObj(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:* = undefined;
         var _loc3_:Entity = null;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = Prefab.getObjByName(param1[_loc4_]);
            if(_loc2_ is WTrigger)
            {
               _loc2_.active = true;
            }
            if(!_loc2_)
            {
               _loc3_ = this.getMapEntityByName(param1[_loc4_]);
               if(_loc3_)
               {
                  _loc3_.active = true;
               }
            }
            _loc4_++;
         }
      }
      
      public function destroy() : void
      {
         this.deleted = true;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
      }
      
      private function ddd() : void
      {
         if(BattleModelManager.getIns().stagePort)
         {
            BattleModelManager.getIns().stagePort.height = BattleModelManager.getIns().stagePort.height + (this._stagerec.height - BattleModelManager.getIns().stagePort.height) / 10;
            BattleModelManager.getIns().stagePort.width = BattleModelManager.getIns().stagePort.width + (this._stagerec.x + this._stagerec.width - BattleModelManager.getIns().stagePort.width) / 10;
            BattleModelManager.getIns().stagePort.x = BattleModelManager.getIns().stagePort.x + (this._stagerec.x - BattleModelManager.getIns().stagePort.x) / 10;
            BattleModelManager.getIns().stagePort.y = BattleModelManager.getIns().stagePort.y + (this._stagerec.y - BattleModelManager.getIns().stagePort.y) / 10;
            __totalTime -= 33;
            if(__totalTime <= 0)
            {
               clearInterval(_int);
            }
         }
      }
   }
}

