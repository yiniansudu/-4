package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.ManConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class EDelayDie extends MonsterEntity
   {
      
      public function EDelayDie()
      {
         super();
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         super.setUserVo(param1,param2);
         toddd(15000);
      }
      
      protected function toddd(param1:int) : void
      {
         GameFrame.juggler.delayCall(goToDie,param1);
      }
      
      override protected function hide(param1:Number) : void
      {
         destory();
      }
   }
}

