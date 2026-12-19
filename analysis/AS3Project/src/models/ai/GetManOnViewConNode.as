package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import com.game.engine.battle.interfaces.ICollide;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class GetManOnViewConNode extends ConditionNode
   {
      
      public function GetManOnViewConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Vector.<Entity> = undefined;
         _loc1_ = BattleModelManager.getIns().getManInView(input as Entity);
         if(_loc1_.length == 0)
         {
            _loc2_ = true;
         }
         if(!_loc2_)
         {
            checkManFirstInView(_loc1_);
         }
         return _loc2_;
      }
      
      private function checkManFirstInView(param1:Vector.<Entity>) : void
      {
         var npc:Entity;
         var man1:Entity;
         var i:int;
         var cip:int;
         var vs:Vector.<ICollide>;
         var j:int;
         var res:Vector.<Entity> = param1;
         var man:PlayerEntity = input as PlayerEntity;
         if(man.userVo.getHatredEntity() == null)
         {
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
            }
            i = 0;
            while(i < res.length)
            {
               if(res[i].userVo.type == "npc")
               {
                  npc = res[i];
                  break;
               }
               if(res[i].userVo.type == "role" || res[i].userVo.type == ManType.HORSE || res[i].userVo.type == "monster" || res[i].userVo.type == "pet")
               {
                  man1 = res[i];
                  break;
               }
               i = i + 1;
            }
            cip = man.userVo.campId;
            vs = BattleModelManager.getIns().getOtherCamps(cip);
            j = 0;
            while(j < vs.length)
            {
               if(ManEntity(vs[j]).userVo.type == "npc")
               {
                  npc = ManEntity(vs[j]);
                  break;
               }
               j = j + 1;
            }
            if(npc)
            {
               man.addHatred(npc.userVo.entitieId,0);
            }
            else if(man1)
            {
               man.addHatred(man1.userVo.entitieId,0);
            }
         }
      }
   }
}

