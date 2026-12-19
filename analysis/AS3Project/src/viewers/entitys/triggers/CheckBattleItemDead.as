package viewers.entitys.triggers
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.others.CheckBirthDead;
   
   public class CheckBattleItemDead implements IAnimatable
   {
      
      private var _time:Number = 0;
      
      private var objvo:ObjectVO;
      
      private var items:Array;
      
      private var isCheckOver:Boolean;
      
      private var moveNames:Array;
      
      private var moveLayers:Array;
      
      private var moveSpeedX:int;
      
      private var moveTime:int;
      
      private var moveDelay:Number;
      
      private var shake:Array;
      
      private var checkBirthDead:CheckBirthDead;
      
      private var _deleteItems:Array;
      
      private var playLayers:Array;
      
      private var moveSpeedY:int;
      
      public function CheckBattleItemDead(param1:ObjectVO)
      {
         super();
         this.objvo = param1;
         this.items = [];
         if(this.objvo.properties.items)
         {
            this.items = this.objvo.properties.items.split(";");
            GameFrame.juggler.add(this);
         }
         if(this.objvo.properties.moveNames)
         {
            this.moveNames = this.objvo.properties.moveNames.split(";");
         }
         if(this.objvo.properties.moveLayers)
         {
            this.moveLayers = this.objvo.properties.moveLayers.split(";");
         }
         this.moveSpeedX = this.objvo.properties.moveSpeedX;
         this.moveSpeedY = this.objvo.properties.moveSpeedY || 0;
         this.moveTime = this.objvo.properties.moveTime;
         if(this.objvo.properties.deleteItems)
         {
            this._deleteItems = this.objvo.properties.deleteItems.split(";");
         }
         if(this.objvo.properties.playLayers)
         {
            this.playLayers = this.objvo.properties.playLayers.split(";");
         }
         if(this.objvo.properties.hasOwnProperty("births"))
         {
            checkBirthDead = new CheckBirthDead(this.objvo);
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:BattleMap = null;
         var _loc8_:Map = null;
         var _loc10_:int = 0;
         var _loc3_:PlayerEntity = null;
         var _loc5_:Vector2D = null;
         _loc10_ = 0;
         var _loc6_:TMXLayer = null;
         var _loc7_:PlayerEntity = null;
         var _loc9_:Vector2D = null;
         var _loc4_:Point = null;
         this._time += param1;
         if(!this.isCheckOver)
         {
            if(this._time >= 500)
            {
               this._time -= 500;
               this.checkBattleItemIsDead();
            }
         }
         else
         {
            if(isNaN(this.moveDelay) == false)
            {
               this.moveDelay -= param1;
               if(this.moveDelay <= 0)
               {
                  this.moveDelay = NaN;
                  this._time = param1;
               }
               if(isNaN(this.moveDelay) == false)
               {
                  return;
               }
            }
            if(this.moveNames)
            {
               _loc2_ = BattleMap.Ins as BattleMap;
               _loc8_ = _loc2_.map;
               _loc10_ = 0;
               while(_loc10_ < this.moveNames.length)
               {
                  _loc3_ = _loc8_.getEntityByName(this.moveNames[_loc10_]) as PlayerEntity;
                  if(_loc3_)
                  {
                     if(!_loc3_.isDie)
                     {
                        _loc5_ = GameFrame.normalToBodyVelocity(moveSpeedX,this.moveSpeedY);
                        _loc3_.updateBodyVelocityNow(new Vec2(_loc5_.x,_loc5_.y));
                        if(this._time >= this.moveTime)
                        {
                           _loc3_.updateBodyVelocityNow(new Vec2(0,0));
                        }
                     }
                  }
                  _loc10_++;
               }
               if(this.moveLayers)
               {
                  _loc10_ = 0;
                  while(_loc10_ < this.moveLayers.length)
                  {
                     _loc6_ = this.getBgByName(this.moveLayers[_loc10_]);
                     if(_loc6_)
                     {
                        _loc6_.x += param1 / 1000 * moveSpeedX;
                        _loc6_.y += param1 / 1000 * this.moveSpeedY;
                     }
                     _loc10_++;
                  }
               }
               if(this._time >= this.moveTime)
               {
                  this.destroy();
               }
            }
            if(this._deleteItems)
            {
               this.deleteItems(this._deleteItems);
               _deleteItems.length = 0;
            }
            if(this.shake.length > 0)
            {
               if(int(this.shake[0]) <= this._time)
               {
                  this.shake.shift();
                  _loc7_ = this.getHatredEntity();
                  if(_loc7_)
                  {
                     _loc9_ = _loc7_.position;
                     _loc4_ = new Point(_loc9_.x,_loc9_.y);
                     ApplicationFacade.getInstance().sendNotification("nfShake",_loc4_);
                  }
               }
            }
         }
      }
      
      private function checkBattleItemIsDead() : void
      {
         var _loc8_:int = 0;
         var _loc4_:Entity = null;
         var _loc7_:int = 0;
         var _loc5_:TMXLayer = null;
         var _loc2_:MovieClip = null;
         var _loc3_:BattleMap = BattleMap.Ins as BattleMap;
         if(!_loc3_)
         {
            return;
         }
         var _loc1_:Boolean = true;
         var _loc6_:Map = _loc3_.map;
         _loc8_ = 0;
         while(_loc8_ < this.items.length)
         {
            _loc4_ = _loc6_.getEntityByName(this.items[_loc8_]);
            if(_loc4_)
            {
               if(!_loc4_.canCheck)
               {
                  _loc1_ = false;
                  break;
               }
            }
            _loc8_++;
         }
         if(this.checkBirthDead)
         {
            if(this.checkBirthDead.deleted == false)
            {
               _loc1_ = false;
            }
         }
         if(_loc1_)
         {
            SimpleTextLog.getIns().log2("items alldie=" + _loc1_);
            this.isCheckOver = true;
            this._time = 0;
            this.moveDelay = this.objvo.properties.moveDelay || 1000;
            this.shake = [];
            if(this.objvo.properties.hasOwnProperty("shake"))
            {
               this.shake = this.objvo.properties.shake.split(";");
            }
            if(this.playLayers)
            {
               _loc7_ = 0;
               while(_loc7_ < this.playLayers.length)
               {
                  _loc5_ = this.getBgByName(this.playLayers[_loc7_]);
                  if(_loc5_)
                  {
                     _loc2_ = _loc5_.getChildAt(0) as MovieClip;
                     if(_loc2_)
                     {
                        _loc2_.play();
                     }
                  }
                  _loc7_++;
               }
            }
         }
      }
      
      private function getHatredEntity() : PlayerEntity
      {
         var _loc1_:PlayerEntity = null;
         if(!_loc1_)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId) as PlayerEntity;
            if(!_loc1_ && UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
            {
               _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId) as PlayerEntity;
            }
         }
         return _loc1_;
      }
      
      public function destroy() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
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
      
      public function update() : void
      {
      }
      
      private function deleteItems(param1:Array) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Entity = null;
         var _loc3_:BattleMap = BattleMap.Ins as BattleMap;
         if(!_loc3_)
         {
            return;
         }
         var _loc2_:Boolean = true;
         var _loc5_:Map = _loc3_.map;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = _loc5_.getEntityByName(param1[_loc6_]);
            if(_loc4_)
            {
               _loc4_.destory();
            }
            _loc6_++;
         }
      }
   }
}

