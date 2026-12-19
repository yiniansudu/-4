package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3557 extends MonsterEntity
   {
      
      public function E3557()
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
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         if(this.userVo.campId == 1)
         {
            GameFrame.juggler.delayCall(goToDie,5000);
         }
      }
   }
}

