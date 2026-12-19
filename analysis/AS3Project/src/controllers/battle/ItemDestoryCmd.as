package controllers.battle
{
   import com.game.engine.tile.model.ObjectVO;
   import models.managers.BattleModelManager;
   import models.vo.DungeonItemVO;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.entitys.Entity;
   
   public class ItemDestoryCmd extends BattleCommand
   {
      
      public function ItemDestoryCmd()
      {
         super();
         trace("ItemDestoryCmd");
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc7_:int = 0;
         var _loc2_:Entity = null;
         super.execute(param1);
         var _loc4_:Entity = param1.getBody().entity;
         var _loc6_:DungeonItemVO = param1.getBody().itemVo;
         var _loc5_:ObjectVO = param1.getBody().objVo;
         var _loc3_:Boolean = true;
         if(_loc5_.properties.hasOwnProperty("dead"))
         {
            if(_loc5_.properties.dead == "1")
            {
               _loc3_ = false;
            }
         }
         if(!_loc5_.properties.hasOwnProperty("noDead"))
         {
            BattleModelManager.getIns().removeEntityByUid(_loc4_.Id,_loc3_);
         }
         if(_loc5_.properties.hasOwnProperty("trigger"))
         {
            _loc7_ = int(_loc5_.properties.trigger);
            _loc2_ = getBattleMap().map.findEntityByTriggerID(_loc7_);
            if(!_loc2_)
            {
            }
         }
      }
   }
}

