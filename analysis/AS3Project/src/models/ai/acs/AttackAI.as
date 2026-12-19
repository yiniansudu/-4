package models.ai.acs
{
   import viewers.entitys.man.ManEntity;
   
   public class AttackAI extends AIBasic
   {
      
      private var ac:int;
      
      public function AttackAI(param1:ManEntity, param2:int)
      {
         this.ac = param2;
         super(param1);
      }
      
      override protected function init() : void
      {
         target.toAttack(this.ac);
         super.init();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(!target.nowAnimation)
         {
            destroy();
            return;
         }
         super.advanceTime(param1);
         if(target.currentActionState == 1)
         {
            destroy();
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

