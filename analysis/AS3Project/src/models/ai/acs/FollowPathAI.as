package models.ai.acs
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import nape.geom.Vec2;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class FollowPathAI extends WalkToAI
   {
      
      private var path:Vector.<Vector2D>;
      
      private var ind:int = 0;
      
      private var moveDis:int;
      
      private var _hasMoveDis:int = 0;
      
      public function FollowPathAI(param1:ManEntity, param2:Vector2D, param3:Vector.<Vector2D>, param4:int = -1)
      {
         this.moveDis = param4;
         this.path = param3;
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         GameFrame.juggler.add(this);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Vec2 = null;
         var _loc3_:Vec2 = null;
         if(this.target.isDie || this.target.deleted)
         {
            destroy();
            return;
         }
         if(this.moveDis > 0 && _hasMoveDis > this.moveDis)
         {
            destroy();
            return;
         }
         if(ind < this.path.length)
         {
            _loc2_ = this.path[ind];
            _loc4_ = RoleEntity(this.target).bodyPosition.copy();
            RoleEntity(this.target).bodyPosition.setxy(this.pos.x + _loc2_.x,this.pos.y + _loc2_.y);
            _loc3_ = RoleEntity(this.target).bodyPosition.copy();
            _hasMoveDis += _loc3_.sub(_loc4_).length;
            this.path.shift();
            if(this.target.position.x < -100)
            {
               gotoDie();
            }
         }
         else
         {
            gotoDie();
         }
      }
      
      private function gotoDie() : void
      {
         RoleEntity(me).goToDie();
         destroy();
      }
   }
}

