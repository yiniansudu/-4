package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import flash.geom.Point;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4165 extends MonsterEntity
   {
      
      private var _offset:Point;
      
      private var _master:Entity;
      
      private var _lifeTime:int;
      
      public function E4165()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.isHide = true;
         this.userVo.canNotAddBuff = true;
         this.userVo.noAddBuff = true;
         if(this.userVo.configVo.param2)
         {
            this.setLifeTime(this.userVo.configVo.param2.lifeTime || 10000);
         }
         else
         {
            this.setLifeTime(10000);
         }
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
   }
}

