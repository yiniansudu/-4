package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3476 extends MonsterEntity
   {
      
      public function E3476()
      {
         super();
      }
      
      override public function canAttCollide() : Boolean
      {
         return false;
      }
      
      override public function canCollide() : Boolean
      {
         return false;
      }
      
      override public function toAttack(param1:int) : void
      {
         param1 = 71;
         super.toAttack(param1);
      }
      
      override protected function createSonMonster(param1:SkillConfigVO, param2:Vector2D, param3:int = 1) : void
      {
         super.createSonMonster(param1,param2);
      }
      
      override protected function onCreateUVOAtZhaoHuan(param1:UserVO) : void
      {
         param1.campId = 1;
         super.onCreateUVOAtZhaoHuan(param1);
      }
   }
}

