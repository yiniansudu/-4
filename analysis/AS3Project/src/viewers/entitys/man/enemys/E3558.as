package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3558 extends MonsterEntity
   {
      
      public function E3558()
      {
         super();
      }
      
      override public function canCollide() : Boolean
      {
         return false;
      }
      
      override public function getCollidedWidth(param1:ICollide) : Boolean
      {
         return false;
      }
      
      override public function canAttCollide() : Boolean
      {
         return super.canAttCollide();
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
         toAttack(71);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 71)
         {
            goToDie();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
   }
}

