package models.managers
{
   import com.game.utils.Singleton;
   import models.vo.module.DungeonTreasureVo;
   import modules.utils.Unify;
   
   public class EveryWeekManager extends Singleton
   {
      
      private var data:Object;
      
      public function EveryWeekManager()
      {
         super();
      }
      
      public static function getIns() : EveryWeekManager
      {
         return Singleton.getIns(EveryWeekManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.everyWeekSetting)
         {
            data = param1.everyWeekSetting;
         }
      }
      
      public function get rid() : String
      {
         return Unify.rid;
      }
      
      public function get week() : int
      {
         return DateModelManager.getIns().getServeDate().getDay();
      }
      
      public function getEveryWeekKey(param1:String) : String
      {
         return rid + param1;
      }
      
      public function getEveryDayKey(param1:String) : String
      {
         return [rid,week,param1].join("_");
      }
      
      public function getEveryDayKey2(param1:String) : String
      {
         return [param1,week].join("_");
      }
      
      public function get createTeamRewardCount() : int
      {
         var _loc1_:int = 0;
         if(data)
         {
            _loc1_ = int(data[getEveryWeekKey("thbweekRewardNum")] || 0);
         }
         return _loc1_;
      }
      
      public function get shenYuTaskdailyMax() : int
      {
         var _loc1_:int = 0;
         if(data)
         {
            _loc1_ = int(data[getEveryDayKey("shenYuTaskdailyMax")] || 0);
         }
         return _loc1_;
      }
      
      public function get applyForBossIndex() : int
      {
         var _loc1_:int = 0;
         if(data)
         {
            _loc1_ = int(data["applyForBossIndex"] || 0);
         }
         return _loc1_;
      }
      
      public function get composeSeedNum() : int
      {
         // The offline activity owns a per-save calendar day. It does not
         // receive the server's rotating record/weekday counter.
         var player:Object = UserModelManager.getIns().getCurretPlayerInfo();
         var seed:Object = player ? player.composeSeed : null;
         if(seed && seed.offlineDay)
         {
            var now:Date = new Date();
            return new Date(now.fullYear,now.month,now.date).time > seed.offlineDay ? 0 : int(seed.plays);
         }
         var _loc1_:int = 0;
         if(data)
         {
            _loc1_ = int(data[getEveryDayKey("composeseed")] || 0);
         }
         return _loc1_;
      }
      
      public function get fishProgress() : int
      {
         var _loc1_:int = 0;
         if(data)
         {
            _loc1_ = int(data[getEveryDayKey("fishProgress")] || 0);
         }
         return _loc1_;
      }
      
      public function get fishProgressReward() : Object
      {
         var _loc1_:Object = null;
         if(data)
         {
            _loc1_ = data[getEveryDayKey("fishProgress_reward")] || {};
         }
         return _loc1_;
      }
      
      public function get petCollect() : int
      {
         var _loc1_:int = 0;
         if(data)
         {
            _loc1_ = int(data[getEveryDayKey("petCollect")] || 0);
         }
         return _loc1_;
      }
      
      public function get horseCollect() : int
      {
         var _loc1_:int = 0;
         if(data)
         {
            _loc1_ = int(data[getEveryDayKey("horseCollect")] || 0);
         }
         return _loc1_;
      }
      
      public function get vipDailyReward() : int
      {
         var _loc1_:int = 0;
         if(data)
         {
            _loc1_ = int(data[getEveryDayKey2("vipDailyReward")] || 0);
         }
         return _loc1_;
      }
      
      public function getDtNum(param1:int) : int
      {
         var _loc2_:DungeonTreasureVo = null;
         var _loc3_:Array = null;
         var _loc5_:String = null;
         var _loc4_:int = 0;
         if(data)
         {
            _loc2_ = Unify.vo(param1,"DungeonTreasure.xml");
            _loc3_ = [rid,"DungeonTreasure",param1];
            if(_loc2_.resetType == 1)
            {
               _loc3_.push(week);
            }
            _loc5_ = _loc3_.join("_");
            _loc4_ = int(data[_loc5_] || 0);
         }
         return _loc4_;
      }
   }
}

