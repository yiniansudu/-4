package viewers.entitys.man.enemys
{
   import com.game.engine.utils.SimpleTextLog;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.ai.acs.SeekTargetAI;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3821 extends MonsterEntity
   {
      
      private var idleWaitTime:Number;
      
      private var currWaitTime:Number;
      
      protected var _seekTargetAI:SeekTargetAI;
      
      public function E3821()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.idleWaitTime = 3000;
         if(this.userVo.configVo.param2)
         {
            this.idleWaitTime = this.userVo.configVo.param2.idleWaitTime;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currWaitTime > 0)
         {
            currWaitTime -= param1;
            if(currWaitTime <= 0)
            {
               this._armature.animation.gotoAndPlay("escape");
            }
         }
         if(_seekTargetAI)
         {
            _seekTargetAI.advanceTime(param1);
         }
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
         SimpleTextLog.getIns().log2("onFrameEvent" + param1.frameLabel);
         if(param1.frameLabel == "toIdle")
         {
            this.toIdle();
            this.currWaitTime = this.idleWaitTime;
         }
         else if(param1.frameLabel == "toAppear")
         {
            this.buildAppear();
         }
         else if(param1.frameLabel == "toEffect1")
         {
            if(!this.getIsAttacking())
            {
               this.toIdle();
               this.toAttack(71);
               if(_seekTargetAI)
               {
                  _seekTargetAI.destroy();
                  _seekTargetAI = null;
               }
            }
         }
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         this.toseek();
      }
      
      protected function toseek() : void
      {
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_loc1_)
         {
            _loc1_ = this.getPlayer();
         }
         if(_loc1_)
         {
            _seekTargetAI = new SeekTargetAI(this,_loc1_,new Point());
         }
      }
   }
}

