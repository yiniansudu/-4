package viewers.entitys.man.enemys.skills
{
   import com.game.engine.battle.interfaces.ICollide;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3684_1 extends SkillEntity
   {
      
      public var parentCb:Function;
      
      public function Skill3684_1(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function shootEnd() : void
      {
         clearShoot();
         toNext();
      }
      
      override protected function toNext() : void
      {
         super.toNext();
         var _loc2_:SkillConfigVO = getSkillconfig2();
         _loc2_.shootTime = -1;
         _loc2_.shootFrame = -1;
         _loc2_.assetLink = null;
         _loc2_.x = 0;
         _loc2_.y = 0;
         _loc2_.arrow = 0;
         _loc2_.gravity = 0;
         _loc2_.shootTime = 2000;
         _loc2_.shootSpeedX = 0;
         _loc2_.shootSpeedY = 0;
         _loc2_.shootThrough = 1;
         var _loc1_:SkillEntity = addSKillEntity("effect1_1",_loc2_,this.position,true,this.userVo.campId);
      }
      
      override protected function onHit(param1:ICollide, param2:ICollide) : void
      {
         super.onHit(param1,param2);
         this.parentCb && this.parentCb(param2,this.position);
      }
      
      private function reset(param1:RoleEntity) : void
      {
         param1.additionalOtherVelocity.setxy(0,0);
      }
   }
}

