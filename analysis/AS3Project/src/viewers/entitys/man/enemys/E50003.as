package viewers.entitys.man.enemys
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E50003 extends MonsterEntity
   {
      
      private var _effect3_2:SkillEntity;
      
      private var _canZH:Boolean;
      
      public function E50003()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_actionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 22)
            {
               addEffect3_2();
            }
         }
      }
      
      private function addEffect3_2() : void
      {
         if(_canZH)
         {
            return;
         }
         _canZH = true;
         checkZhaoHuan(skillConfigVo);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(_canZH == false)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      override public function skill(param1:int) : void
      {
         _canZH = false;
         super.skill(param1);
      }
   }
}

