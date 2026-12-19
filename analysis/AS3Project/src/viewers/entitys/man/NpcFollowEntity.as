package viewers.entitys.man
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.ai.acs.AIBasic;
   import models.ai.acs.SeekAI;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import viewers.entitys.Entity;
   
   public class NpcFollowEntity extends MonsterEntity
   {
      
      private var _p:Vector2D = new Vector2D();
      
      public function NpcFollowEntity()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:Entity = null;
         if(isDie || deleted)
         {
            return;
         }
         super.onCreateAfter();
         var _loc2_:Entity = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo1.entitieId);
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(UserModelManager.getIns().playerUserVo2.entitieId);
         }
         if(_loc2_ && _loc2_.isDie == false)
         {
            if(_p.x == _loc2_.position.x)
            {
               GameFrame.juggler.delayCall(onCreateAfter,1000);
               return;
            }
            _p = _loc2_.position.clone();
            gotoSeek(_loc2_,[100,100,0,0],0,1000,null);
         }
         else if(_loc1_ && _loc1_.isDie == false)
         {
            if(_p.x == _loc1_.position.x)
            {
               GameFrame.juggler.delayCall(onCreateAfter,1000);
               return;
            }
            _p = _loc1_.position.clone();
            gotoSeek(_loc1_,[100,100,0,0],0,1000,null);
         }
      }
      
      override public function stopAI(param1:AIBasic, param2:Boolean = false) : void
      {
         super.stopAI(param1);
         if(param1 is SeekAI)
         {
            onCreateAfter();
         }
      }
      
      override public function clearStiff() : void
      {
         super.clearStiff();
         removeAI();
         onCreateAfter();
      }
      
      override public function getType() : String
      {
         return "npc";
      }
   }
}

