package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3278 extends MonsterEntity
   {
      
      private var _eff2:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3278()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff2 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 72)
         {
            if(nowAnimation.currentFrame >= 13)
            {
               addeff2_1();
            }
         }
      }
      
      private function addeff2_1() : void
      {
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
         }
         addSKillEntity("effect2_1",_skillConfigVo2,_loc2_,false,this.userVo.campId);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
   }
}

