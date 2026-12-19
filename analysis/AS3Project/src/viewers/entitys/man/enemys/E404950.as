package viewers.entitys.man.enemys
{
   import dragonBones.events.FrameEvent;
   import viewers.entitys.man.MonsterEntity;
   
   public class E404950 extends MonsterEntity
   {
      
      public function E404950()
      {
         super();
      }
      
      override public function setToDie() : void
      {
         this.Enabled = false;
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         isCloseAI = true;
         isReadyCanAI = false;
         this.armature.animation.gotoAndPlay("dead_down");
         _actionState = 0;
         _actionState == 100;
         _isDie = true;
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toDie")
         {
            this.toDie();
         }
      }
   }
}

