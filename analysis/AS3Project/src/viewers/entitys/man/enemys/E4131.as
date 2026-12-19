package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   
   public class E4131 extends MonsterEntity
   {
      
      public function E4131()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.isHide = true;
         this.userVo.canNotAddBuff = true;
         this.userVo.noAddBuff = true;
      }
   }
}

