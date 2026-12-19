package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import flash.events.Event;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class GotoSeekAcNode extends ActionNode
   {
      
      public function GotoSeekAcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         var _loc2_:Array = null;
         super.execute(param1);
         var _loc4_:PlayerEntity = param1 as PlayerEntity;
         var _loc3_:PlayerEntity = _loc4_.userVo.getHatredEntity();
         if(_loc3_)
         {
            _loc2_ = AITree(root).getAttackRange();
            if(!_loc2_)
            {
               _loc2_ = AITree(root).getAttackRange2();
            }
            ManEntity(param1).gotoSeek(_loc3_,_loc2_,0,-1,root2);
            ManEntity(param1).addEventListener("stopSeek",onStopSeek);
         }
      }
      
      protected function onStopSeek(param1:Event) : void
      {
         this.stop();
         this.returnResultToParent(true);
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

