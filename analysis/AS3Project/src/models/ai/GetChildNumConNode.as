package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import models.vo.BehaviorConfigVO;
   import viewers.entitys.man.ManEntity;
   
   public class GetChildNumConNode extends ConditionNode
   {
      
      public function GetChildNumConNode()
      {
         super();
      }
      
      override public function set data(param1:BehaviorConfigVO) : void
      {
         super.data = param1;
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:int = int(ManEntity(input).GetChildNum());
         return _loc2_ >= data.value[0] && _loc2_ <= data.value[1];
      }
   }
}

