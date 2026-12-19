package models.managers
{
   import com.game.utils.Singleton;
   import models.GameData;
   import models.vo.module.ItemVoManager;
   
   public class LoginRewardOtherManager extends Singleton
   {
      
      protected var _day:Number = 0;
      
      protected var _lastGetTime:Number = 0;
      
      protected var _allDay:int;
      
      public function LoginRewardOtherManager()
      {
         super();
      }
      
      public static function getIns() : LoginRewardOtherManager
      {
         return Singleton.getIns(LoginRewardOtherManager);
      }
      
      public function initData(param1:Object) : void
      {
         _lastGetTime = _day = 0;
         if(param1 && param1.hasOwnProperty("lastGetTime"))
         {
            _lastGetTime = param1.lastGetTime;
            _day = param1.day;
         }
         _allDay = ItemVoManager.getIns().landingRewardOtherVos.length;
      }
      
      public function get lastGetTime() : Number
      {
         return _lastGetTime;
      }
      
      public function get day() : Number
      {
         return _day;
      }
      
      public function get allDay() : Number
      {
         return _allDay;
      }
      
      public function get todayIsGetReward() : Boolean
      {
         var _loc2_:int = DateModelManager.getIns().getMonthDateNum(lastGetTime);
         var _loc3_:int = DateModelManager.getIns().getMonthDateNum(GameData.time);
         var _loc4_:Boolean = _loc2_ == _loc3_;
         var _loc1_:Boolean = day == allDay;
         return _loc4_ || _loc1_;
      }
      
      public function get allIsGetReward() : Boolean
      {
         var _loc2_:int = DateModelManager.getIns().getMonthDateNum(GameData.time);
         return day == allDay;
      }
   }
}

