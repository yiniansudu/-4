package modules.skywars
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   
   public class SkillGravityControl extends SkillControl
   {
      
      private var r:Number = 3.141592653589793;
      
      public function SkillGravityControl(param1:SWSKillEntity, param2:String, param3:SkillConfigVO, param4:*, param5:Vector2D, param6:Vector2D, param7:int, param8:RigidBody)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      override public function doInAdvance(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         super.doInAdvance(param1);
         if(this.rigidbody.deleted == false)
         {
            _loc2_ = Math.sin(r) * 100;
            r += 3.141592653589793 / 10;
            if(r < 3.141592653589793 * 3)
            {
               this.rigidbody.Velocity = new Vector2D(this.rigidbody.Velocity.x,_loc2_);
            }
         }
      }
   }
}

