package models.ai.acs
{
   import models.managers.BattleModelManager;
   import models.vo.BehaviorConfigVO;
   import viewers.entitys.man.ManEntity;
   
   public class IdleAI extends AIBasic
   {
      
      private var data:BehaviorConfigVO;
      
      public function IdleAI(param1:ManEntity, param2:BehaviorConfigVO)
      {
         this.data = param2;
         super(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         _nowTime += param1;
         if(_nowTime >= _totalTime)
         {
            destroy();
         }
         super.advanceTime(param1);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override protected function init() : void
      {
         target.toIdle();
         _totalTime = this.data.value[0];
         if(this.data.value.length == 2)
         {
            _totalTime = int(this.data.value[0]) + BattleModelManager.getIns().getRandom() * (int(this.data.value[1]) - int(this.data.value[0]));
         }
         super.init();
      }
   }
}

