package viewers.container
{
   import com.game.utils.Vector2D;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class CangWuYuanBattleMap extends BattleMap
   {
      
      private var _hasBoss:Boolean;
      
      public function CangWuYuanBattleMap()
      {
         super();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         if(param1.configVo.boss == 1)
         {
            _hasBoss = true;
         }
         return super.createMonster(param1,param2,param3,param4,param5);
      }
      
      override public function HasBoss() : Boolean
      {
         return _hasBoss;
      }
   }
}

