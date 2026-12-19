package models.ai.acs
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.ManEntity;
   
   public class WalkAI3082 extends AIBasic
   {
      
      private var _dir:int = 0;
      
      private var _targetPosX:Number;
      
      private var _oldPosX:Number;
      
      public function WalkAI3082(param1:ManEntity, param2:int, param3:Number)
      {
         this._dir = param2;
         this._oldPosX = param1.position.x;
         this._targetPosX = this._oldPosX + param3 * param2;
         super(param1);
      }
      
      override protected function init() : void
      {
         var _loc3_:int = 1;
         _loc3_ = this._dir;
         var _loc6_:Number = _targetPosX;
         var _loc5_:Number = target.position.y;
         var _loc2_:Vector2D = new Vector2D(_loc6_,_loc5_);
         target.toWalk();
         var _loc4_:Vector2D = _loc2_.subtract(this.target.position);
         _loc4_ = _loc4_.normalize();
         if(_dir == 1)
         {
            if(_loc4_.x < 0)
            {
               _loc4_.x = 0;
            }
         }
         if(_dir == -1)
         {
            if(_loc4_.x > 0)
            {
               _loc4_.x = 0;
            }
         }
         var _loc1_:Number = target.userVo.walkSpeed * _loc4_.x;
         target.setVelocity(_loc1_,0);
         super.init();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         init();
         super.advanceTime(param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

