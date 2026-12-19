package viewers.entitys.others
{
   import com.game.utils.Vector2D;
   import viewers.component.Trigger;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class VelocityTrigger extends Trigger
   {
      
      private var _velocity:Vector2D;
      
      public function VelocityTrigger()
      {
         super();
      }
      
      override public function trigger(param1:Entity) : void
      {
         var _loc2_:Array = null;
         if(!this._velocity)
         {
            _loc2_ = this.properties.properties.velocity.split(",");
            this._velocity = new Vector2D(_loc2_[0],_loc2_[1]);
         }
         if(param1 is RoleEntity)
         {
            RoleEntity(param1).setOtherVelocity(this._velocity.x,this._velocity.y);
         }
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
         if(param1 is RoleEntity)
         {
            RoleEntity(param1).setOtherVelocity(0,0);
         }
      }
   }
}

