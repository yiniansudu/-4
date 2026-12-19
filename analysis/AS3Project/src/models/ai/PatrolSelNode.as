package models.ai
{
   import com.game.engine.ai.behaviors.node.SequenceNode;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   
   public class PatrolSelNode extends SequenceNode
   {
      
      public function PatrolSelNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         return super.checkCondition();
      }
      
      private function checkManFirstInView() : void
      {
         var _loc1_:Vector.<Entity> = undefined;
         _loc1_ = BattleModelManager.getIns().getManInView(input as Entity);
         if(_loc1_.length > 0)
         {
         }
      }
   }
}

