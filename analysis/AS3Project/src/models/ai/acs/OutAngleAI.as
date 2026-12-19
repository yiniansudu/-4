package models.ai.acs
{
   import com.game.utils.Vector2D;
   import models.vo.BehaviorConfigVO;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class OutAngleAI extends AIBasic
   {
      
      private var ang:Number;
      
      private var data:BehaviorConfigVO;
      
      public function OutAngleAI(param1:ManEntity, param2:BehaviorConfigVO)
      {
         this.data = param2;
         super(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(this.target.position.x < -100 || this.target.position.y < -100 || this.target.position.y > 590 + 100)
         {
            gotoDie();
         }
         super.advanceTime(param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override protected function init() : void
      {
         target.toWalk();
         ang = this.data.value[0];
         var _loc1_:Vector2D = new Vector2D(1,0);
         _loc1_.angle = ang / 180 * 3.141592653589793;
         target.setVelocity(target.userVo.walkSpeed * _loc1_.x,target.userVo.walkSpeed * _loc1_.y,target.userVo.isPk);
         super.init();
      }
      
      private function gotoDie() : void
      {
         RoleEntity(target).goToDie();
         destroy();
      }
   }
}

