package viewers.entitys.prefabs
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.utils.Vector2D;
   import models.vo.BodyUserData;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.man.PlayerEntity;
   
   public class WMoveItem extends WTrigger
   {
      
      private var moveNames:Array;
      
      private var moveLayers:Array;
      
      private var moveSpeed:Array;
      
      private var moveTime:int;
      
      private var moveDelay:Number;
      
      private var _time:Number = 0;
      
      private var _moveEnabled:Boolean;
      
      private var resetMoveTime:Boolean;
      
      private var resetMoveDelay:Boolean;
      
      public function WMoveItem(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         if(this.objvo.properties.moveNames)
         {
            this.moveNames = this.objvo.properties.moveNames.split(",");
         }
         if(this.objvo.properties.moveLayers)
         {
            this.moveLayers = this.objvo.properties.moveLayers.split(",");
         }
         this.moveSpeed = this.objvo.properties.moveSpeed.split(",");
         this.moveTime = this.objvo.properties.moveTime;
         this.moveDelay = this.objvo.properties.moveDelay || 0;
         this.resetMoveTime = this.objvo.properties.resetMoveTime;
         this.resetMoveDelay = this.objvo.properties.resetMoveDelay;
      }
      
      override protected function onEnter(param1:BodyUserData) : void
      {
         super.onEnter(param1);
         _moveEnabled = true;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc5_:TMXLayer = null;
         var _loc2_:BattleMap = null;
         var _loc6_:Map = null;
         _loc7_ = 0;
         var _loc3_:PlayerEntity = null;
         var _loc4_:Vector2D = null;
         super.advanceTime(param1);
         if(!this._moveEnabled)
         {
            return;
         }
         if(this.moveDelay > 0)
         {
            this.moveDelay -= param1;
            return;
         }
         if(this._moveEnabled)
         {
            this._time += param1;
            if(this.moveLayers)
            {
               _loc7_ = 0;
               while(_loc7_ < this.moveLayers.length)
               {
                  _loc5_ = this.getBgByName(this.moveLayers[_loc7_]);
                  if(_loc5_)
                  {
                     _loc5_.x += param1 / 1000 * moveSpeed[0];
                     _loc5_.y += param1 / 1000 * moveSpeed[1];
                  }
                  _loc7_++;
               }
            }
            if(this.moveNames)
            {
               _loc2_ = BattleMap.Ins as BattleMap;
               _loc6_ = _loc2_.map;
               _loc7_ = 0;
               while(_loc7_ < this.moveNames.length)
               {
                  _loc3_ = _loc6_.getEntityByName(this.moveNames[_loc7_]) as PlayerEntity;
                  if(_loc3_)
                  {
                     if(!_loc3_.isDie)
                     {
                        _loc4_ = GameFrame.normalToBodyVelocity(moveSpeed[0],moveSpeed[1]);
                        _loc3_.updateBodyVelocityNow(new Vec2(_loc4_.x,_loc4_.y));
                        if(this._time >= this.moveTime)
                        {
                           _loc3_.updateBodyVelocityNow(new Vec2(0,0));
                        }
                     }
                  }
                  _loc7_++;
               }
            }
            if(this._time >= this.moveTime)
            {
               _moveEnabled = false;
               if(this.resetMoveTime)
               {
                  this._time = 0;
               }
               if(this.resetMoveDelay)
               {
                  this.moveDelay = this.objvo.properties.moveDelay || 0;
               }
            }
         }
      }
   }
}

