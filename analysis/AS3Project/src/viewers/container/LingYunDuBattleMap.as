package viewers.container
{
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class LingYunDuBattleMap extends BattleMap
   {
      
      private var _deadEntity:Entity;
      
      public function LingYunDuBattleMap()
      {
         super();
      }
      
      override public function initialization() : void
      {
         super.initialization();
      }
      
      override protected function onMapComplete(param1:Event) : void
      {
         super.onMapComplete(param1);
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         return super.createMonster(param1,param2,param3,param4,param5,param6);
      }
      
      override public function OnBossSkill3() : void
      {
         var _loc1_:Entity = null;
         _loc1_ = map.getEntityByTriggerID(1234);
         if(_loc1_)
         {
            _loc1_.destory();
         }
         _loc1_ = BattleMap.Ins.map.getEntityByTriggerID(999) as Entity;
         if(_loc1_)
         {
            _loc1_.destory();
         }
      }
   }
}

