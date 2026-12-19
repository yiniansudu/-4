package models.ai.acs
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.ManEntity;
   
   public class WalkToAI extends AIBasic
   {
      
      protected var pos:Vector2D;
      
      protected var me:ManEntity;
      
      private var dir:int;
      
      private var _isComplete:Boolean;
      
      private var speedx:Number;
      
      public function WalkToAI(param1:ManEntity, param2:Vector2D)
      {
         this.pos = param2;
         this.me = param1;
         super(param1);
      }
      
      public function get isComplete() : Boolean
      {
         return _isComplete;
      }
      
      override protected function init() : void
      {
         dir = 1;
         if(pos.x < me.position.x)
         {
            dir = -1;
         }
         _totalTime = 1000;
         me.toWalk();
         this.speedx = target.userVo.walkSpeed * dir;
         me.setVelocity(speedx,0);
         super.init();
      }
      
      public function ReVel() : void
      {
         me.setVelocity(speedx,0);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         _nowTime += param1;
         super.advanceTime(param1);
         var _loc2_:Vector2D = this.pos.subtract(me.position);
         if(_loc2_.length < 50)
         {
            _isComplete = true;
            destroy();
         }
         else if(dir == 1 && me.position.x > this.pos.x)
         {
            _isComplete = true;
            destroy();
         }
         else if(dir == -1 && me.position.x < this.pos.x)
         {
            _isComplete = true;
            destroy();
         }
      }
   }
}

