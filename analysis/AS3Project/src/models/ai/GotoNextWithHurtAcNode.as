package models.ai
{
   import com.game.engine.ai.behaviors.node.ActionNode;
   import viewers.entitys.man.PlayerEntity;
   
   public class GotoNextWithHurtAcNode extends ActionNode
   {
      
      public function GotoNextWithHurtAcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
         var _loc2_:PlayerEntity = PlayerEntity(param1);
         var _loc3_:int = _loc2_.userVo.nowSkillHit;
         if(_loc3_ > 0)
         {
            this.stop();
            returnResultToParent(true);
         }
         else
         {
            this.stop();
            returnResultToParent(false);
         }
      }
   }
}

