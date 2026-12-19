package controllers
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.LeagueBossVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LeagueBossHander extends SimpleCommand
   {
      
      public function LeagueBossHander()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Object = param1.getBody();
         SimpleTextLog.getIns().log2("<<<====================================");
         SimpleTextLog.getIns().log2("res.type=" + _loc2_.type);
         SimpleTextLog.getIns().log2(JSON.stringify(_loc2_));
         var _loc5_:LeagueBossVO = BattleModelManager.getIns().pkLegBossVO as LeagueBossVO;
         if(_loc5_)
         {
         }
         if(_loc2_.type == "onJoinLeagueBossCopy")
         {
            _loc5_.addUsers(_loc2_.message);
            _loc3_ = _loc2_.message || [];
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               facade.sendNotification("NF_LEG_BOSS_PLAYER_ENTER",_loc3_[_loc4_].userdata);
               _loc4_++;
            }
         }
         else if(_loc2_.type == "onExitLeagueBossCopy")
         {
            _loc5_.removeUsers(_loc2_.message.uid);
            facade.sendNotification("NF_LEG_BOSS_PLAYER_LEAVE",_loc2_.message.uid);
         }
         else if(_loc2_.type == "onLeagueBossHpChange")
         {
            _loc5_.bossHp = _loc2_.message.hp;
            _loc5_.bossHpMax = _loc2_.message.hpMax;
            if(_loc5_.bossId == int(_loc2_.message.bossId))
            {
               _loc5_.updateHp(_loc2_.message.hp);
            }
         }
         else if(_loc2_.type == "onBossCopyKillRank")
         {
            _loc5_.Rank(_loc2_.message);
            facade.sendNotification("NF_LEG_BOSS_RANK",_loc2_.message);
         }
         else if(_loc2_.type == "onFinishLeagueBossCopy")
         {
            _loc5_.end(_loc2_.message);
            facade.sendNotification("NF_LEG_BOSS_END",_loc2_.message);
         }
         else if(_loc2_.type == "onBossCopySelfHit")
         {
            if(_loc2_.message.uid == UserModelManager.getIns().getCurretPlayerInfo().userId)
            {
               _loc5_.playerCurrentDamage = _loc2_.message.hit;
            }
         }
         super.execute(param1);
      }
   }
}

