package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3407 extends MonsterEntity
   {
      
      private static var _lifeTime:int = -1;
      
      public function E3407()
      {
         super();
      }
      
      override protected function onAttacking() : void
      {
         if(!skillConfigVo)
         {
         }
         super.onAttacking();
      }
      
      override protected function toRunAttack() : void
      {
         _actionState = 41;
         attack(41);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         startDie();
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
   }
}

