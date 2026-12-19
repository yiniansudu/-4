package viewers.entitys.man.enemys
{
   import dragonBones.events.FrameEvent;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3757 extends MonsterEntity
   {
      
      private static const buffid:Number = 36000201;
      
      private var _hasBuff:Boolean;
      
      public function E3757()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:BuffVO = null;
         super.advanceTime(param1);
         if(currentActionState == 75 && _hasBuff)
         {
            _loc2_ = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,36000201);
            if(!_loc2_)
            {
               if(_AI)
               {
                  _AI.destroyByStop();
               }
               clearStiff();
               toIdle();
            }
         }
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         super.delBuff(param1);
         if(param1.config.id == 36000201)
         {
            _hasBuff = false;
         }
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         super.addBuff(param1,param2);
         if(param1.config.id == 36000201)
         {
            _hasBuff = true;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "onEffect5Complete")
         {
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 75)
         {
            if(_buff_hu_dun_attackVos.length > 0)
            {
               if(_AI)
               {
                  _AI.destroyByStop();
               }
               clearStiff();
               toIdle();
               isReadyCanAI = false;
               this.toAttack(42);
               return;
            }
            this.toIdle();
         }
         else if(_actionState == 42)
         {
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = true;
         }
         super.onAnimationPlayComplete();
      }
   }
}

