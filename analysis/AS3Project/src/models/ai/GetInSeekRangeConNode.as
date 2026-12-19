package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   
   public class GetInSeekRangeConNode extends ConditionNode
   {
      
      public function GetInSeekRangeConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Vector.<Entity> = undefined;
         _loc1_ = BattleModelManager.getIns().getManInSeekRangeView(input as Entity);
         if(_loc1_.length > 0)
         {
            _loc2_ = true;
         }
         reP(_loc1_);
         return _loc2_;
      }
      
      private function reP(param1:Vector.<Entity>) : void
      {
         var ind:int;
         var j:int;
         var k:int;
         var ind1:int;
         var res:Vector.<Entity> = param1;
         var man:PlayerEntity = input as PlayerEntity;
         var ar:Array = man.userVo.getHatredMansEid();
         var i:int = 0;
         while(i < res.length)
         {
            ind = ar.indexOf(res[i].userVo.entitieId);
            if(ind != -1)
            {
               ar.splice(ind,1);
            }
            i = i + 1;
         }
         if(ar.length > 0)
         {
            j = 0;
            while(j < ar.length)
            {
               man.userVo.removeHatredByEid(ar[j]);
               j = j + 1;
            }
         }
         ar.length = 0;
         if(res.length > 0)
         {
            res.sort((function():*
            {
               var cccc:Function;
               return cccc = function(param1:Entity, param2:Entity):*
               {
                  if(param1.position.x < param2.position.x)
                  {
                     return -1;
                  }
                  if(param1.position.x > param2.position.x)
                  {
                     return 1;
                  }
                  return 0;
               };
            })());
            ar = man.userVo.getHatredMansEid();
            k = 0;
            while(k < res.length)
            {
               ind1 = -1;
               if(ar.length > 0)
               {
                  ind1 = ar.indexOf(res[k].userVo.entitieId);
               }
               if(ind1 == -1)
               {
                  man.addHatred(res[k].userVo.entitieId,0);
               }
               k = k + 1;
            }
         }
      }
   }
}

