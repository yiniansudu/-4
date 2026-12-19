package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import flash.geom.Point;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3123 extends MonsterEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _toskill3:Boolean;
      
      private var _inSkill3:Boolean;
      
      public function E3123()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(_actionState == 73)
         {
            return;
         }
         if(_toskill3 && param1 != 73)
         {
            return;
         }
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_toskill3)
         {
            toAttack(73);
         }
         if(_actionState == 73)
         {
            _toskill3 = false;
            this.isUnbeatable = true;
            if(_inSkill3 == false)
            {
               if(this.userVo.isDie == false)
               {
                  GameFrame.juggler.delayCall(change,825);
               }
               _inSkill3 = true;
            }
         }
      }
      
      override protected function onAttacking() : void
      {
         if(_actionState == 73)
         {
            skillConfigVo.summonCoord = new Point();
            skillConfigVo.summonMonster = 3124;
            _skillConfigVo3 = skillConfigVo;
         }
         super.onAttacking();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie1,40000);
      }
      
      private function goToDie1() : void
      {
         this.isUnbeatable = true;
         _toskill3 = true;
      }
      
      private function change() : void
      {
         ApplicationFacade.getInstance().sendNotification("nfRemoveBoss",this.userVo);
         super.checkZhaoHuan(_skillConfigVo3);
         this.display.visible = false;
         this.birthId = -1;
         goToDie();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 73)
         {
            return;
         }
         super.onAnimationPlayComplete();
      }
   }
}

