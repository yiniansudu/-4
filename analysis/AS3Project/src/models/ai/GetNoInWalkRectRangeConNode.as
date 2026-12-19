package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   
   public class GetNoInWalkRectRangeConNode extends ConditionNode
   {
      
      protected var _actionName:String;
      
      public function GetNoInWalkRectRangeConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Rectangle = new Rectangle(this.data.value[0],this.data.value[1],this.data.value[2],this.data.value[3]);
         _loc2_ = BattleModelManager.getIns().getManInRect(input as Entity,_loc1_);
         return !_loc2_;
      }
   }
}

