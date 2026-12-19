package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3679 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var effect1_1:SkillEntity;
      
      private var effect1_1ChangeDir:Boolean;
      
      private var effect1ChangeDir:Boolean;
      
      private var _effect2Y:Number;
      
      private var effect3ChangePos:Boolean;
      
      private var _canZ:Boolean;
      
      private var attackCfg:SkillConfigVO;
      
      public function E3679()
      {
         super();
      }
      
      override protected function hide(param1:Number) : void
      {
         GameFrame.juggler.delayCall(this.destory,330);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(deleted)
         {
            return;
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         var _loc2_:SkillConfigVO = this.getSkillConfigVo(41);
         this.attackCfg = _loc2_;
         if(attackCfg && currentActionState == 41)
         {
            GameFrame.juggler.delayCall(addAttk1,1020);
            GameFrame.juggler.delayCall(addAttk1,1590);
         }
      }
      
      private function addAttk1() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         this.addSKillEntity(this.attackCfg.assetLink[0],this.attackCfg,this.position.clone(),true,this.userVo.campId);
      }
   }
}

