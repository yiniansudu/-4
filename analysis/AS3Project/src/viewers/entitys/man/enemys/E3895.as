package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import dragonBones.events.FrameEvent;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3895 extends MonsterEntity
   {
      
      private var _lifeTime:int;
      
      public function E3895()
      {
         super();
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toDie")
         {
            this.goToDie();
            this.display.visible = false;
         }
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(toskill4,_lifeTime);
      }
      
      private function toskill4() : void
      {
         toAttack(74);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.setLifeTime(this.userVo.configVo.param2.lifeTime || 5000);
      }
      
      override protected function onSetBleedBarY() : void
      {
         super.onSetBleedBarY();
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
   }
}

