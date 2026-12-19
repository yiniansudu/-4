package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   
   public class GetInWalkRectRangeConNode extends ConditionNode
   {
      
      protected var _actionName:String;
      
      public function GetInWalkRectRangeConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Rectangle = new Rectangle(this.data.value[0],this.data.value[1],this.data.value[2],this.data.value[3]);
         return BattleModelManager.getIns().getManInRect(input as Entity,_loc1_);
      }
   }
}

