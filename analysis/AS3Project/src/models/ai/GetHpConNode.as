package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import viewers.entitys.man.PlayerEntity;
   
   public class GetHpConNode extends ConditionNode
   {
      
      public function GetHpConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Number = PlayerEntity(input).userVo.hp / PlayerEntity(input).userVo.hpMax;
         if(_loc2_ > data.value[0] && _loc2_ <= data.value[1])
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
   }
}

