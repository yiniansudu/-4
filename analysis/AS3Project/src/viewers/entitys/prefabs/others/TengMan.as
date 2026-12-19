package viewers.entitys.prefabs.others
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import modules.skywars.RigidBody;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.others.BattleItemEntity;
   import viewers.entitys.prefabs.Item;
   import viewers.entitys.prefabs.Prefab;
   import viewers.entitys.prefabs.WTrigger;
   
   public class TengMan extends Item
   {
      
      private var _hitNum:int = 0;
      
      private var moveTime:int;
      
      private var item:BattleItemEntity;
      
      private var moveSpeedX:Number;
      
      private var moveSpeedY:Number;
      
      private var v:Vector2D;
      
      public function TengMan()
      {
         super();
      }
      
      public function Hit() : void
      {
         var _loc1_:Array = null;
         this._hitNum++;
         this.ToPlay("idle" + this._hitNum);
         if(this._hitNum == 2 && this.properties.properties.hasOwnProperty("onIdle2Move"))
         {
            _loc1_ = this.properties.properties.onIdle2Move.split(",");
            this.moveTime = _loc1_[3];
            this.moveSpeedX = _loc1_[1];
            this.moveSpeedY = _loc1_[2];
            item = BattleMap.Ins.map.getEntityByName(_loc1_[0]) as BattleItemEntity;
            v = GameFrame.normalToBodyVelocity(moveSpeedX,moveSpeedY);
            if(this.properties.properties.hasOwnProperty("activeObjs"))
            {
               this.activeObj(this.properties.properties.activeObjs.split(","),true);
            }
         }
      }
      
      private function activeObj(param1:*, param2:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc3_:* = undefined;
         _loc4_ = 0;
         for(; _loc4_ < param1.length; _loc4_++)
         {
            _loc3_ = Prefab.getObjByName(param1[_loc4_]);
            if(_loc3_ is WTrigger)
            {
               WTrigger(_loc3_).active = param2;
            }
            else if(_loc3_ is RigidBody)
            {
               _loc3_.active = param2;
            }
            else if(!_loc3_)
            {
               _loc3_ = BattleMap.Ins.map.getEntityByName(param1[_loc4_]);
               if(_loc3_)
               {
                  try
                  {
                     _loc3_.active = param2;
                  }
                  catch(error:Error)
                  {
                  }
                  continue;
               }
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.moveTime > 0)
         {
            this.moveTime -= param1;
            if(this.moveTime <= 0)
            {
               this.item.body.velocity = new Vec2();
            }
            else
            {
               this.item.body.velocity.setxy(v.x,v.y);
            }
         }
      }
   }
}

