package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3699 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      public function E3699()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!this._skillConfigVo1)
         {
            this._skillConfigVo1 = skillConfigVo;
         }
         GameFrame.juggler.delayCall(addeffect1_1,825);
         GameFrame.juggler.delayCall(addeffect1_1,1089);
      }
      
      private function addeffect1_1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity(_skillConfigVo1.assetLink[0],_skillConfigVo1,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
   }
}

