package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import models.managers.BattleModelManager;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Material;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class MoveEntity extends BattleItemEntity
   {
      
      private var speedY:Number;
      
      private var speedX:Number;
      
      private var moveTime:Number;
      
      private var moveLoop:Boolean;
      
      private var _totalTime:Number = 0;
      
      private var _dir:int;
      
      private var moveWrap:Boolean;
      
      private var _startPos:Vec2;
      
      private var moveable:Boolean;
      
      public function MoveEntity()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         speedX = properties.properties.speedX;
         speedY = properties.properties.speedY;
         moveTime = properties.properties.moveTime;
         if(properties.properties.moveLoop == "0")
         {
            moveLoop = false;
         }
         else if(properties.properties.moveLoop == "1")
         {
            moveLoop = true;
         }
         if(properties.properties.moveLoop == "0")
         {
            moveLoop = false;
         }
         else if(properties.properties.moveWrap == "1")
         {
            moveWrap = true;
         }
         GameFrame.juggler.add(this);
         _walkX_accelerationMax = Math.abs(speedX);
         _walkY_accelerationMax = Math.abs(speedY);
         _startPos = this.bodyPosition.copy();
         _dir = 1;
         setVelocity(speedX,speedY);
         _material = Material.steel();
         setMaterial(20,20);
         this.moveable = true;
         if(this.properties.properties.hasOwnProperty("moveable"))
         {
            this.moveable = this.properties.properties.moveable;
         }
      }
      
      override public function toWalk() : void
      {
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
      }
      
      override public function handEndOnFloor(param1:InteractionCallback) : void
      {
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(!this.moveable)
         {
            return;
         }
         super.advanceTime(param1);
         _totalTime += param1;
         if(_totalTime >= moveTime)
         {
            _totalTime -= moveTime;
            if(moveLoop)
            {
               _dir *= -1;
               setVelocity(speedX * _dir,_dir * speedY);
            }
            else
            {
               setVelocity(0,0);
            }
            if(moveWrap)
            {
               this.bodyPosition.setxy(_startPos.x,_startPos.y);
               setVelocity(speedX,speedY);
            }
            if(this.properties.properties.hasOwnProperty("destroyAfterStop"))
            {
               this.destory();
            }
         }
         if(BattleMap.Ins && BattleMap.Ins.isComplete && (BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.id == 42 || BattleModelManager.getIns().levelInfo.id == 420))
         {
            try
            {
               destory();
            }
            catch(error:Error)
            {
            }
         }
      }
      
      override public function getMoveType() : int
      {
         return 2;
      }
      
      override public function trigger(param1:Entity) : void
      {
         super.trigger(param1);
         if(!this.moveable)
         {
            this.moveable = true;
         }
      }
   }
}

