package viewers.entitys.others
{
   import viewers.entitys.prefabs.WBattleItem;
   
   public class Ghost extends WBattleItem
   {
      
      public function Ghost()
      {
         super();
      }
      
      override protected function onHurtAfter() : void
      {
         super.onHurtAfter();
         this.currHurtCd = 999;
         ToPlay("idle1");
         isComplete = true;
      }
      
      override public function canCollide() : Boolean
      {
         if(isComplete)
         {
            return false;
         }
         return super.canCollide();
      }
   }
}

