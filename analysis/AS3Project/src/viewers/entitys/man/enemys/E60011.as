package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E60011 extends MonsterEntity
   {
      
      private var _skillConfigVo1_1:SkillConfigVO;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _nowTime:Number = 0;
      
      private var _needDie:Boolean;
      
      private var _effect1_1:SkillEntity;
      
      private var _effect1_2:SkillEntity;
      
      private var _oldDir:int;
      
      public function E60011()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         _nowTime += param1;
         if(_effect1_1 && _effect1_1.deleted == false)
         {
            this.bodyPosition.x = _effect1_1.bodyPosition.x;
         }
         if(_nowTime >= 15000)
         {
            _needDie = true;
            totodie();
         }
         if(_effect1_1 && _effect1_1.isDie)
         {
            _effect1_1 = null;
            if(_needDie == false)
            {
               _effect1_2 = addSKillEntity("effect1_2",_skillConfigVo1,this.position.clone(),false,this.userVo.campId);
            }
         }
         if(_effect1_2 && _effect1_2.deleted)
         {
            _effect1_2 = null;
            updateDirection(_oldDir);
            this.display.visible = true;
            if(_AI)
            {
               stopAI(_AI);
            }
            _nowTime = 15000;
         }
      }
      
      private function totodie() : void
      {
         if(_effect1_2 == null)
         {
            goToDie();
         }
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override public function canCollide() : Boolean
      {
         return false;
      }
      
      override public function setParent(param1:Entity) : void
      {
         super.setParent(param1);
         if(param1)
         {
            this.userVo.atk = param1.userVo.allatk;
            this.userVo.critical = param1.userVo.allcritical;
            this.userVo.lucky = param1.userVo.alllucky;
            this.userVo.reduceMagDef = param1.userVo.reduceMagDef;
            this.userVo.hit = param1.userVo.allhit;
            this.userVo.protectedData.setValue("atk",this.userVo.atk);
            this.userVo.protectedData.setValue("critical",this.userVo.critical);
            this.userVo.protectedData.setValue("lucky",this.userVo.lucky);
            this.userVo.protectedData.setValue("reduceMagDef",this.userVo.reduceMagDef);
            this.userVo.protectedData.setValue("hit",this.userVo.hit);
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         if(_effect1_1 || _effect1_2)
         {
            return;
         }
         super.toAttack(param1);
      }
      
      override protected function skill1() : void
      {
         if(_effect1_1 || _effect1_2)
         {
            return;
         }
         super.skill1();
         if(!_skillConfigVo1_1)
         {
            _skillConfigVo1_1 = skillConfigVo.clone();
            _skillConfigVo1_1.back = true;
            _skillConfigVo1_1.shootThrough = 0;
            _skillConfigVo1 = skillConfigVo.clone();
            _skillConfigVo1.shootTime = 0;
            _skillConfigVo1.shootSpeedX = 0;
         }
         GameFrame.juggler.delayCall(addEff1_1,264);
      }
      
      private function addEff1_1() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         _oldDir = this.direction;
         _effect1_1 = addSKillEntity("effect1_1",_skillConfigVo1_1,_loc1_,true,this.userVo.campId);
         this.display.visible = false;
      }
   }
}

