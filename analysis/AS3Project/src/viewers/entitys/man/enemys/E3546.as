package viewers.entitys.man.enemys
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3546 extends MonsterEntity
   {
      
      public function E3546()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(isDie)
         {
            return;
         }
         var _loc2_:SkillConfigVO = _manConfigVo.skills[ActionState.getName(param1)];
         if(_loc2_.level > 0)
         {
            super.toAttack(param1);
         }
         else if(_AI)
         {
            _AI.destroy();
            _AI = null;
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,15000);
      }
      
      override public function goToDie() : void
      {
         this.display.visible = false;
         super.goToDie();
      }
      
      override public function setToDie() : void
      {
         super.setToDie();
         if(this.userVo.hp > 0)
         {
            this.userVo.updateHP(-this.userVo.hpMax,false);
         }
      }
   }
}

