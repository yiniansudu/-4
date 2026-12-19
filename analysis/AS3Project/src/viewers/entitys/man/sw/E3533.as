package viewers.entitys.man.sw
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import modules.skywars.SWManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3533 extends SWManEntity
   {
      
      public function E3533()
      {
         super();
      }
      
      override public function RelaseSkill(param1:int, param2:Vector2D, param3:Vector2D) : void
      {
         var _loc6_:SkillConfigVO = null;
         var _loc5_:PlayerEntity = null;
         var _loc4_:Vector2D = null;
         if(param1 == 41)
         {
            _loc6_ = skillConfigVo;
            _loc6_.arrow = 1;
            _loc6_.arrowDisAngle = 15;
            _loc6_.circleSize = 20;
            _loc5_ = getPlayer();
            if(!_loc5_)
            {
               return;
            }
            _loc4_ = _loc5_.position.clone();
            _loc4_.y = _loc4_.y - 40;
            param3 = _loc4_.subtract(this.position);
         }
         super.RelaseSkill(param1,param2,param3);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override public function setPath(param1:Vector.<Vector2D>) : void
      {
         super.setPath(param1);
      }
   }
}

