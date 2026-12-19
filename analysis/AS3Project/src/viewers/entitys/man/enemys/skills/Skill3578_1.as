package viewers.entitys.man.enemys.skills
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3578_1 extends SkillEntity
   {
      
      public function Skill3578_1(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function toNext() : void
      {
         super.toNext();
         var _loc4_:Vector2D = new Vector2D(this.userVo.x,this.userVo.y - 7);
         var _loc3_:SkillConfigVO = getSkillconfig2();
         _loc3_.shootTime = -1;
         _loc3_.shootFrame = -1;
         _loc3_.assetLink = null;
         _loc3_.x = 0;
         _loc3_.y = 0;
         _loc3_.arrow = 1;
         _loc3_.gravity = 0;
         _loc3_.shootTime = 800;
         var _loc2_:Vector2D = this.position.clone();
         _loc2_ = _loc4_.subtract(_loc2_);
         _loc3_.shootSpeedX = Math.abs(_loc2_.x) / (_loc3_.shootTime / 1000) / 3;
         _loc3_.shootSpeedY = _loc2_.y / (_loc3_.shootTime / 1000) / 3;
         var _loc1_:int = 1;
         if(_loc2_.x < 0)
         {
            _loc1_ = -1;
         }
         addSKillEntity(this.effName,_loc3_,this.position,false,this.userVo.campId,1,2,2,-1,null,_loc1_);
      }
   }
}

