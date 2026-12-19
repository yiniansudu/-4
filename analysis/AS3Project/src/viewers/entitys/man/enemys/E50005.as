package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E50005 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E50005()
      {
         super();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _skillConfigVo2 = skillConfigVo;
         GameFrame.juggler.delayCall(addEffect2_1,759);
      }
      
      private function addEffect2_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc3_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc1_)
         {
            _loc3_ = _loc1_.position.clone();
         }
         _loc3_.y = this.position.y;
         var _loc2_:SkillConfigVO = _skillConfigVo2;
         addSKillEntity("effect2_1",_loc2_,_loc3_,false,this.userVo.campId);
      }
   }
}

