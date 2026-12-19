package models.ai.acs
{
   import viewers.entitys.man.ManEntity;
   
   public class JumpAI extends AIBasic
   {
      
      public function JumpAI(param1:ManEntity)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         target.handKey(75,1);
         target.handKey(75,0);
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

