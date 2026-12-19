package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import com.game.engine.core.GameFrame;
   import models.vo.BehaviorConfigVO;
   
   public class GetAttCDConNode extends ConditionNode
   {
      
      private var _totalTime:Number = -100;
      
      private var _cd:int;
      
      private var nt:int = 0;
      
      public function GetAttCDConNode()
      {
         super();
      }
      
      override public function set data(param1:BehaviorConfigVO) : void
      {
         super.data = param1;
         _totalTime = data.value[0];
         _cd = 0;
      }
      
      override protected function onExecute(param1:Boolean) : void
      {
         super.onExecute(param1);
         _cd = _totalTime;
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:int = 0;
         if(_cd > 0)
         {
            _loc1_ = 100;
            try
            {
               if(this.input && this.input.getRealCD())
               {
                  if(this.nt > 0)
                  {
                     _loc1_ = GameFrame.time - this.nt;
                  }
               }
            }
            catch(error:Error)
            {
               _loc1_ = 100;
            }
            this.nt = GameFrame.time;
            _cd -= _loc1_;
         }
         if(_cd < 0)
         {
            _cd = 0;
         }
         return _cd == 0;
      }
   }
}

