package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import flash.events.Event;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class GotoSkillRangeAcNode extends ActionNode
   {
      
      protected var _actionName:String;
      
      private var skillRange:Array;
      
      private var targetEntity:PlayerEntity;
      
      private var skillToward:int;
      
      public function GotoSkillRangeAcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
         var _loc2_:PlayerEntity = param1 as PlayerEntity;
         targetEntity = _loc2_.userVo.getHatredEntity();
         data.value[0] = 3000;
         if(targetEntity)
         {
            if(param1.isDie || param1.deleted)
            {
               this.stop();
               this.returnResultToParent(false);
               return;
            }
            skillRange = param1.getSkillScope(_actionName);
            if(!skillRange)
            {
               throw new Error("skillScope为空" + _loc2_.userVo.configVo.name + "-" + _actionName);
            }
            skillToward = SkillConfigVO(param1.userVo.configVo.skills[_actionName]).skillToward;
            if(getInRange())
            {
               this.stop();
               this.returnResultToParent(true);
               return;
            }
            ManEntity(param1).gotoSeek(targetEntity,skillRange,skillToward,data.value[0],root2);
            ManEntity(param1).addEventListener("stopSeek",onStopSeek);
         }
         else
         {
            this.stop();
            this.returnResultToParent(false);
         }
      }
      
      protected function onStopSeek(param1:Event) : void
      {
         this.stop();
         this.returnResultToParent(getInRange());
      }
      
      private function getInRange() : Boolean
      {
         return BattleModelManager.getIns().checkInRance(input.position,targetEntity.position,1,skillRange,skillToward);
      }
      
      override public function stop() : void
      {
         ManEntity(input).removeEventListener("stopSeek",onStopSeek);
         super.stop();
      }
      
      override public function stopBychange(param1:IActionNode) : void
      {
         ManEntity(input).removeEventListener("stopSeek",onStopSeek);
         super.stopBychange(param1);
      }
   }
}

