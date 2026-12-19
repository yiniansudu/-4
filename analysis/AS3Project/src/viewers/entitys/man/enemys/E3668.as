package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3668 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var effect1_1:SkillEntity;
      
      private var effect1_1ChangeDir:Boolean;
      
      private var effect1ChangeDir:Boolean;
      
      private var _effect2Y:Number;
      
      private var effect3ChangePos:Boolean;
      
      private var _canZ:Boolean;
      
      public function E3668()
      {
         super();
      }
      
      override protected function hide(param1:Number) : void
      {
         GameFrame.juggler.delayCall(this.hideOver,1683);
         GameFrame.juggler.delayCall(this.destory,1716);
      }
      
      private function hideOver() : void
      {
         _canZ = true;
         checkZhaoHuan(dieSkillConfigVo);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(deleted)
         {
            return;
         }
         if(_canZ == false)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
   }
}

