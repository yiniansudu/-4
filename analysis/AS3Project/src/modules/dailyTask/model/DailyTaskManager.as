package modules.dailyTask.model
{
   import com.game.utils.Singleton;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.DailyTaskHelperVo;
   import models.vo.module.ItemVoManager;
   import modules.utils.Unify;
   
   public class DailyTaskManager extends Singleton
   {
      
      public var day:int = 0;
      
      public var dailyTaskMoney:Number = 0;
      
      public var lastRefreshTime:Number = 0;
      
      private var createTime:Number = 0;
      
      private var data:Object;
      
      private var progress:Number = 0;
      
      private var totalExp:int = 300;
      
      private var daily:Array = [];
      
      private var progressReward:Object = {};
      
      public function DailyTaskManager()
      {
         super();
      }
      
      public static function getIns() : DailyTaskManager
      {
         return Singleton.getIns(DailyTaskManager);
      }
      
      public function initTaskData(param1:Object) : void
      {
         var _loc2_:DailyTaskDataVo = null;
         progressReward = {};
         daily.length = 0;
         for each(var _loc3_:Object in param1.task)
         {
            _loc2_ = new DailyTaskDataVo();
            _loc2_.buildFromObject(_loc3_);
            daily.push(_loc2_);
         }
         this.initData(param1);
      }
      
      public function initData(param1:Object) : void
      {
         this.data = param1;
         this.setData("progress");
         this.setData("lastRefreshTime");
         this.setData("progressReward");
         this.setData("createTime");
         if(lastRefreshTime > 0)
         {
            if(remainTime > DateModelManager.getIns().oneDayMillisecond)
            {
               day = 0;
            }
         }
      }
      
      private function get remainTime() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Date = new Date(GameData.time);
         _loc2_.setHours(0,0,0,0);
         return _loc2_.getTime() - lastRefreshTime;
      }
      
      protected function setData(param1:String) : void
      {
         if(data && data.hasOwnProperty(param1))
         {
            this[param1] = data[param1];
         }
      }
      
      public function hasProgressReward(param1:int) : Boolean
      {
         return progressReward.hasOwnProperty(param1);
      }
      
      public function get helpVo() : DailyTaskHelperVo
      {
         var _loc1_:Object = ItemVoManager.getIns().getConfigVoById(CommonConfig.dailyTaskSpecial,"DailyTaskHelper.xml");
         return _loc1_ as DailyTaskHelperVo;
      }
      
      public function updateDailyTaskMoney(param1:int) : void
      {
         dailyTaskMoney += param1;
      }
      
      public function get expProgress() : Number
      {
         return progress / totalExp;
      }
      
      public function get expString() : String
      {
         return progress + "/" + totalExp;
      }
      
      public function get exp() : int
      {
         return progress;
      }
      
      public function addExp(param1:int) : void
      {
         progress += param1;
      }
      
      public function get canSigin() : Boolean
      {
         if(lastRefreshTime > 0)
         {
            return remainTime >= DateModelManager.getIns().oneDayMillisecond;
         }
         return true;
      }
      
      public function get siginRewards() : Array
      {
         var _loc1_:int = canSigin ? day + 1 : day;
         var _loc2_:Object = ItemVoManager.getIns().getConfigVoById(_loc1_,"DailyTaskSignIn.xml");
         return String(_loc2_.count).split(",");
      }
      
      public function get fashionIds() : Array
      {
         var _loc3_:Array = helpVo.fashionId.split(";");
         var _loc1_:int = Unify.getRoleIndex(UserModelManager.getIns().playerUserVo1.charID);
         var _loc2_:String = _loc3_[_loc1_];
         return _loc2_.split(",");
      }
      
      public function getRewardId(param1:Array) : String
      {
         return param1[Unify.getRoleFrame(UserModelManager.getIns().playerUserVo1.charID) - 1];
      }
      
      public function get overTime() : Number
      {
         return createTime + helpVo.continueTime * DateModelManager.getIns().oneDayMillisecond;
      }
      
      public function get hasReward() : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:DailyTaskDataVo = null;
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("DailyTaskReward.xml");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(exp >= _loc3_.id)
            {
               if(progressReward[_loc3_.id] == null)
               {
                  return true;
               }
            }
            _loc4_++;
         }
         _loc2_ = ItemVoManager.getIns().getConfigVosByKey("DailyTask.xml");
         Unify.arraySortByParam(_loc2_,"id");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = DailyTaskManager.getIns().getDailyData(_loc2_[_loc4_].id);
            if(_loc1_ && _loc1_.status == 1)
            {
               return true;
            }
            _loc4_++;
         }
         return false;
      }
      
      public function getDailyData(param1:int) : DailyTaskDataVo
      {
         var _loc3_:DailyTaskDataVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < daily.length)
         {
            _loc3_ = daily[_loc2_];
            if(_loc3_.taskId == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function clear() : void
      {
         progress = 0;
         lastRefreshTime = 0;
         createTime = 0;
      }
   }
}

