package viewers.container
{
   import com.game.utils.Vector2D;
   import flash.display.MovieClip;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class New3BattleMap extends New2BattleMap
   {
      
      public function New3BattleMap()
      {
         super();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc8_:int = 0;
         var _loc7_:MonsterEntity = this.SuperCreateMonster(param1,param2,param3,param4,param5);
         if(param1.campId == 2)
         {
            _loc8_ = 0;
            while(_loc8_ < mcs.length)
            {
               MovieClip(mcs[_loc8_]).play();
               _loc8_++;
            }
            _map.findEntityByTriggerID(3);
            createSkillTip();
            _boss = _loc7_;
            _bossObj = null;
         }
         return _loc7_;
      }
   }
}

