package viewers.container
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.utils.setTimeout;
   import models.vo.UserVO;
   import modules.utils.CreateComponent;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.enemys.E3013;
   import viewers.entitys.man.enemys.E3027;
   import viewers.entitys.man.enemys.E3506;
   
   public class GuangHanGong16BattleMap extends BattleMap
   {
      
      public function GuangHanGong16BattleMap()
      {
         super();
      }
      
      override public function createMonster(param1:UserVO, param2:Vector2D, param3:int, param4:Entity, param5:int = 1, param6:Object = null) : MonsterEntity
      {
         var _loc7_:MonsterEntity = super.createMonster(param1,param2,param3,param4,param5,param6);
         if(_loc7_.userVo.campId == 2)
         {
            if(_loc7_ is E3013 == false && _loc7_ is E3027 == false && _loc7_ is E3506 == false)
            {
               _loc7_.addHatred(_player1.userVo.entitieId,999);
               if(_player2)
               {
                  _loc7_.addHatred(_player2.userVo.entitieId,999);
               }
            }
         }
         return _loc7_;
      }
      
      override public function OnNpcDead() : void
      {
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().pause();
         }
         CreateComponent.createAutoWarnBar("很遗憾！嫦娥重伤昏迷，任务失败。");
         setTimeout(super.OnNpcDead,3000);
      }
   }
}

