package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   
   public class E3385 extends MonsterEntity
   {
      
      public function E3385()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         this.userVo.canNotAddBuff = true;
         super.onCreateAfter();
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         if(skillConfigVo)
         {
            skillConfigVo.level = -2;
         }
      }
   }
}

