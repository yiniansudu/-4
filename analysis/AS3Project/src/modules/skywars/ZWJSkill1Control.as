package modules.skywars
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   
   public class ZWJSkill1Control extends SkillGravityControl
   {
      
      private var _reversed:Boolean;
      
      public function ZWJSkill1Control(param1:SWSKillEntity, param2:String, param3:SkillConfigVO, param4:*, param5:Vector2D, param6:Vector2D, param7:int, param8:RigidBody)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      override public function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.rigidbody.deleted == false && this.rigidbody.position.x + 100 >= 940 && !_reversed)
         {
            reverse();
         }
      }
      
      private function reverse() : void
      {
         this.rigidbody.gravMass = 0;
         _reversed = true;
         this.shootTime = GameFrame.time;
         var _loc1_:Vector2D = this.rigidbody.position.clone();
         _loc1_ = this._parent.position.subtract(_loc1_);
         _loc1_ = _loc1_.normalize();
         this.rigidbody.body.velocity.x *= _loc1_.x;
         this.rigidbody.body.velocity.y = _loc1_.y;
      }
      
      override protected function Destroy1() : void
      {
         if(!_reversed)
         {
            reverse();
            return;
         }
         super.Destroy1();
      }
   }
}

