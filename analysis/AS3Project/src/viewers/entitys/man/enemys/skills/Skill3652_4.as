package viewers.entitys.man.enemys.skills
{
   import com.game.engine.battle.interfaces.ICollide;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3652_4 extends SkillEntity
   {
      
      public function Skill3652_4(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function collided(param1:ICollide, param2:ICollide) : void
      {
         var _loc6_:UserVO = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         super.collided(param1,param2);
         var _loc3_:SkillEntity = param1 as SkillEntity;
         if(_loc3_)
         {
            trace("sk.effName=" + _loc3_.effName);
         }
         if(!_loc3_ || _loc3_.effName != "effect4_1")
         {
            return;
         }
         if(param2 && param2 is RoleEntity)
         {
            _loc6_ = RoleEntity(param2).userVo;
            _loc5_ = Math.round(_loc6_.hp * 0.9);
            _loc4_ = Math.round(_loc6_.mp * 0.9);
            _loc6_.updateHP(-_loc5_,true);
            _loc6_.updateMp(-_loc4_,true);
         }
      }
   }
}

