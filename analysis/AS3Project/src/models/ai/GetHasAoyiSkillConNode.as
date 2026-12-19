package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import com.game.engine.character.ActionState;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.ManEntity;
   
   public class GetHasAoyiSkillConNode extends ConditionNode
   {
      
      public function GetHasAoyiSkillConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:SkillConfigVO = null;
         try
         {
            _loc1_ = ManEntity(this.input).userVo.configVo.skills[ActionState.getName(756)];
            if(_loc1_.level > 0)
            {
               return true;
            }
         }
         catch(error:Error)
         {
         }
         return false;
      }
   }
}

