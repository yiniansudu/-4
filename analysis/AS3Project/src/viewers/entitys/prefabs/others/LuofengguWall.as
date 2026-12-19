package viewers.entitys.prefabs.others
{
   import com.game.engine.character.ActionState;
   import models.managers.BattleModelManager;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.prefabs.WBattleItem;
   
   public class LuofengguWall extends WBattleItem
   {
      
      private var canHit:Boolean;
      
      public function LuofengguWall()
      {
         super();
      }
      
      override protected function onHurtAfter() : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:MonsterEntity = null;
         _loc2_ = null;
         _loc3_ = 0;
         _loc1_ = null;
         super.onHurtAfter();
         if(_attackUserVo && _attackUserVo.isRole)
         {
            if(properties.properties.hasOwnProperty("playerHitMonsterTrigger"))
            {
               _loc2_ = properties.properties.playerHitMonsterTrigger.split(",");
               _loc3_ = 0;
               while(_loc3_ < _loc2_.length)
               {
                  _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_loc2_[_loc3_]) as MonsterEntity;
                  if(_loc1_)
                  {
                     _loc1_.toAttack(ActionState.getStateByName(_loc2_[_loc3_ + 1]));
                  }
                  _loc3_ += 2;
               }
            }
         }
         else if(properties.properties.hasOwnProperty("monsterHitMonsterTrigger"))
         {
            _loc2_ = properties.properties.monsterHitMonsterTrigger.split(",");
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc1_ = BattleModelManager.getIns().getPlayerByEntityChar(_loc2_[_loc3_]) as MonsterEntity;
               if(_loc1_)
               {
                  _loc1_.toAttack(ActionState.getStateByName(_loc2_[_loc3_ + 1]));
               }
               _loc3_ += 2;
            }
         }
      }
   }
}

