package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import viewers.entitys.Entity;
   
   public class GetHurtingConNode extends ConditionNode
   {
      
      public function GetHurtingConNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
         var _loc2_:Boolean = Entity(this.input).currentActionState != 5;
         returnResultToParent(_loc2_);
         exit();
      }
   }
}

