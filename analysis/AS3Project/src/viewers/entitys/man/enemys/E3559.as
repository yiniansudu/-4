package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3559 extends MonsterEntity
   {
      
      public function E3559()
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
         GameFrame.juggler.delayCall(toAttack,3000,71);
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         param5 = 3;
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
   }
}

