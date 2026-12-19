package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3346 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3346()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         var _loc1_:Vector2D = null;
         if(currentActionState == 72)
         {
            if(!_skillConfigVo2)
            {
               _skillConfigVo2 = skillConfigVo.clone();
            }
            _loc2_ = this.userVo.getHatredEntity();
            _loc3_ = new Vector2D(this.position.x + direction * 100,this.position.y);
            if(_loc2_)
            {
               _loc3_ = _loc2_.position.clone();
            }
            _loc1_ = _loc3_.subtract(this.position);
            skillConfigVo.shootSpeedY = Math.sin(_loc1_.angle) * _skillConfigVo2.shootSpeedX;
            skillConfigVo.shootSpeedX = Math.abs(Math.cos(_loc1_.angle) * _skillConfigVo2.shootSpeedX);
         }
         super.onBeginSkil();
      }
   }
}

