package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3704 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3704()
      {
         super();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!this._skillConfigVo2)
         {
            this._skillConfigVo2 = this.skillConfigVo;
         }
         GameFrame.juggler.delayCall(this.addskill21,1617);
      }
      
      private function addskill21() : void
      {
         this.addSKillEntity(this._skillConfigVo2.assetLink[0],this._skillConfigVo2,this.position.clone(),true,this.userVo.campId);
      }
   }
}

