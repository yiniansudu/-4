package viewers.entitys.others
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class WindEntity extends VelocityTrigger
   {
      
      private var _velocity:Vector2D;
      
      private var _velo:Vec2;
      
      private var _manTypes:Array;
      
      private var _oldpos:Vec2;
      
      private var _cd:Number = 0;
      
      public function WindEntity()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         var _loc2_:Number = Number(properties.properties.speedX);
         var _loc3_:Number = Number(properties.properties.speedY);
         var _loc4_:Number = Number(properties.properties.moveTime);
         _walkX_accelerationMax = Math.abs(_loc2_);
         _walkY_accelerationMax = Math.abs(_loc3_);
         _velo = new Vec2(_loc2_,_loc3_);
         GameFrame.juggler.add(this);
         _oldpos = this.body.position.copy();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(BattleModelManager.getIns().nowScreen != this.properties.properties.inScreen)
         {
            if(BattleModelManager.getIns().nowScreen > this.properties.properties.inScreen)
            {
               destory();
            }
            return;
         }
         updateBodyVelocity(_velo);
         updateMc();
         if(_body)
         {
            if(this.position.x + this._body.bounds.width / 2 < (BattleModelManager.getIns().nowScreen - 1) * 940 && _velo.x < 0)
            {
               _cd += param1;
            }
            else if(this.position.x - this._body.bounds.width / 2 > BattleModelManager.getIns().nowScreen * 940 && _velo.x > 0)
            {
               _cd += param1;
            }
            if(_cd >= this.properties.properties.cd)
            {
               _cd = 0;
               this.bodyPosition.setxy(_oldpos.x,_oldpos.y);
            }
         }
      }
      
      private function updateMc() : void
      {
         if(!_nowMc)
         {
            return;
         }
         if(this._nowMc.currentFrame + 1 >= this._nowMc.totalFrames)
         {
            this._nowMc.gotoAndStop(1);
         }
         else
         {
            this._nowMc.gotoAndStop(this._nowMc.currentFrame + 1);
         }
      }
      
      override public function trigger(param1:Entity) : void
      {
         var _loc2_:Array = null;
         if(properties.properties.hasOwnProperty("manType"))
         {
            _loc2_ = properties.properties.manType.split("|");
            if(!_manTypes)
            {
               _manTypes = _loc2_;
            }
            if(param1 is RoleEntity)
            {
               if(_loc2_.indexOf(param1.userVo.type) < 0)
               {
                  return;
               }
            }
         }
         if(!this._velocity)
         {
            _loc2_ = this.properties.properties.velocity.split(",");
            this._velocity = new Vector2D(_loc2_[0],_loc2_[1]);
         }
         if(param1 is RoleEntity)
         {
            RoleEntity(param1).additionalWinVelocity.setxy(this._velocity.x,this._velocity.y);
         }
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
         if(param1 is RoleEntity)
         {
            RoleEntity(param1).additionalWinVelocity.setxy(0,0);
         }
      }
   }
}

