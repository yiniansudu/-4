package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E60014 extends MonsterEntity
   {
      
      public function E60014()
      {
         super();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         GameFrame.juggler.delayCall(goToDie,2000);
      }
      
      override protected function onDieAfterVel() : void
      {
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
   }
}

