package models.ai.acs
{
   import com.game.utils.Vector2D;
   import nape.geom.Vec2;
   import viewers.entitys.man.ManEntity;
   
   public class WalkToAI2 extends AIBasic
   {
      
      protected var pos:Vector2D;
      
      protected var me:ManEntity;
      
      private var dir:int;
      
      private var _isComplete:Boolean;
      
      public function WalkToAI2(param1:ManEntity, param2:Vector2D)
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
         _totalTime = 2000;
         me.toWalk();
         me.setVelocity(target.userVo.walkSpeed * dir,0);
         me.setDirection(1);
         super.init();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         _nowTime += param1;
         super.advanceTime(param1);
         var _loc2_:Vector2D = this.pos.subtract(me.position);
         if(_loc2_.length <= me.userVo.walkSpeed)
         {
            me.setVelocity(0,0);
            me.body.position = new Vec2(this.pos.x,this.me.body.position.y);
         }
         else if(_nowTime >= _totalTime)
         {
            _isComplete = true;
            destroy();
            me.body.position = new Vec2(this.pos.x,this.me.body.position.y);
         }
      }
   }
}

