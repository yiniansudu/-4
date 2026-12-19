package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import flash.geom.Point;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.ApplicationFacade;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3124 extends MonsterEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _inSkill3:Boolean;
      
      private var _toskill3:Boolean;
      
      public function E3124()
      {
         super();
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
         var _loc2_:UserVO = this.userVo;
         var _loc3_:int = param1.userVo.hp + this.userVo.hpMax * 0.25;
         _loc2_.updateHP(-(this.userVo.hpMax - _loc3_),false);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.birthId = 1;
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
            skillConfigVo.summonMonster = 3125;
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
            this.birthId = -1;
            goToDie();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.setxy(0,0);
         super.onHurtVelocity(param1);
      }
   }
}

