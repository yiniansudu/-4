package viewers.entitys.man.enemys
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3875 extends MonsterEntity
   {
      
      private var _eff5:Boolean;
      
      private var _proSkill:SkillConfigVO;
      
      public function E3875()
      {
         super();
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         var _loc3_:int = 0;
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param2 == "protectSkill")
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            _loc3_ = 0;
            while(_loc3_ < this.skillControls.length)
            {
               this.skillControls[_loc3_].flagDel();
               _loc3_++;
            }
            this.skillControls.length = 0;
            toAttack(75);
         }
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
         if(isReadyCanAI == false)
         {
            if(_AI && _AI.isPause)
            {
               _AI.start();
            }
            isReadyCanAI = true;
         }
      }
      
      override public function toIdle() : void
      {
         super.toIdle();
         isReadyCanAI = true;
      }
      
      override protected function idle() : void
      {
         super.idle();
         isReadyCanAI = true;
      }
   }
}

