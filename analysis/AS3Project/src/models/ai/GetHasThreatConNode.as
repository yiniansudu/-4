package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import viewers.entitys.man.PlayerEntity;
   
   public class GetHasThreatConNode extends ConditionNode
   {
      
      public function GetHasThreatConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc3_:PlayerEntity = input as PlayerEntity;
         var _loc2_:PlayerEntity = _loc3_.userVo.getHatredEntity();
         if(_loc2_)
         {
            _loc1_ = true;
         }
         return _loc1_;
      }
   }
}

