package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3840 extends MonsterEntity
   {
      
      private var birthAddBuffId:int;
      
      public function E3840()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function addBuff1() : void
      {
         if(!isNaN(birthAddBuffId))
         {
            BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
         }
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         return true;
      }
      
      override protected function onDamage(param1:Number) : void
      {
         super.onDamage(param1);
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         if(!BattleModelManager.isAttack(param2,_attackUserVo,false))
         {
            param1 = 0;
         }
         return super.onHurtCalDamageAfter(param1,param2);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 71)
         {
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function hide(param1:Number) : void
      {
         BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function die() : void
      {
         super.die();
         _nowAnimation.loop = true;
      }
   }
}

