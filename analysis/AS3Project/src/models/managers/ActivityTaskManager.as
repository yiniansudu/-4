package models.managers
{
   import com.game.utils.Singleton;
   import models.GameData;
   import models.vo.module.ActivityTaskDataVo;
   import modules.fishing.model.FishingProxy;
   import modules.oldPlayer.model.OldPlayerProxy;
   import modules.utils.Unify;
   
   public class ActivityTaskManager extends Singleton
   {
      
      private var data:Object;
      
      private var _array:Array;
      
      private var taskDic:Object = {};
      
      public function ActivityTaskManager()
      {
         super();
      }
      
      public static function getIns() : ActivityTaskManager
      {
         return Singleton.getIns(ActivityTaskManager);
      }
      
      public function initData(param1:Object) : void
      {
         data = param1;
      }
      
      public function updateStatus(param1:Number, param2:Number) : void
      {
         var _loc3_:Object = data[param1];
         if(_loc3_)
         {
            _loc3_.status = param2;
         }
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(data && param1)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               _loc2_ = param1[_loc3_];
               if(data[_loc2_.id])
               {
                  data[_loc2_.id] = _loc2_;
               }
               _loc3_++;
            }
         }
      }
      
      public function get array() : Array
      {
         if(!_array)
         {
            _array = Unify.vos("ActivityTask.xml");
         }
         return _array;
      }
      
      public function getTasksByTaskClass(param1:int) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         if(taskDic[param1])
         {
            return taskDic[param1];
         }
         var _loc3_:int = int(array.length);
         var _loc2_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = array[_loc5_];
            if(param1 == _loc4_.taskClass)
            {
               _loc2_.push(_loc4_);
            }
            _loc5_++;
         }
         Unify.arraySortByParam(_loc2_,"id");
         taskDic[param1] = _loc2_;
         return _loc2_;
      }
      
      public function getTaskDataVo(param1:Number) : ActivityTaskDataVo
      {
         var _loc3_:ActivityTaskDataVo = null;
         if(!data)
         {
            return null;
         }
         var _loc2_:Object = data[param1];
         if(_loc2_)
         {
            _loc3_ = new ActivityTaskDataVo();
            _loc3_.buildFromObject(_loc2_);
            return _loc3_;
         }
         return null;
      }
      
      public function get canFishReward() : Boolean
      {
         var _loc8_:int = 0;
         var _loc1_:Object = null;
         var _loc7_:ActivityTaskDataVo = null;
         var _loc6_:String = null;
         var _loc3_:Array = FishingProxy.task;
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc8_];
            _loc7_ = getTaskDataVo(_loc1_.id);
            if(_loc7_)
            {
               if(_loc7_.canGetReward)
               {
                  return true;
               }
            }
            _loc8_++;
         }
         var _loc2_:Object = EveryWeekManager.getIns().fishProgressReward;
         var _loc5_:Object = JSON.parse(FishingProxy.config.fishProgress);
         var _loc4_:int = EveryWeekManager.getIns().fishProgress;
         _loc8_ = 1;
         while(_loc8_ <= 5)
         {
            _loc6_ = String(_loc8_);
            if(_loc5_[_loc6_])
            {
               if(!_loc2_[_loc6_])
               {
                  if(_loc4_ >= _loc8_)
                  {
                     return true;
                  }
               }
            }
            _loc8_++;
         }
         return false;
      }
      
      public function get canOldPlayerReward() : Boolean
      {
         var _loc10_:int = 0;
         var _loc1_:Object = null;
         var _loc9_:ActivityTaskDataVo = null;
         var _loc6_:int = 0;
         var _loc5_:Array = OldPlayerProxy.task;
         _loc10_ = 0;
         while(_loc10_ < _loc5_.length)
         {
            _loc1_ = _loc5_[_loc10_];
            _loc9_ = getTaskDataVo(_loc1_.id);
            if(_loc9_)
            {
               if(_loc9_.canGetReward)
               {
                  return true;
               }
            }
            _loc10_++;
         }
         var _loc7_:Object = Unify.currPlayer.oldPlayerReturn;
         var _loc4_:Object = _loc7_.reward;
         var _loc3_:Array = OldPlayerProxy.help.returnScore.split(";");
         _loc10_ = 1;
         while(_loc10_ < _loc3_.length)
         {
            _loc6_ = int(_loc3_[_loc10_]);
            if(_loc7_.returnScore >= _loc6_)
            {
               if(!_loc7_.reward[_loc6_])
               {
                  return true;
               }
            }
            _loc10_++;
         }
         var _loc2_:Number = Number(_loc7_.buffGetTime);
         var _loc8_:Number = GameData.time;
         if(!DateModelManager.getIns().onTheSameDay(_loc2_,_loc8_))
         {
            return true;
         }
         return false;
      }
      
      public function getTiShenTuJianReward(param1:int = 1) : Boolean
      {
         var _loc6_:int = 0;
         var _loc2_:Object = null;
         var _loc5_:ActivityTaskDataVo = null;
         var _loc3_:Array = this.getTasksByTaskClass(103);
         var _loc4_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc6_];
            _loc5_ = getTaskDataVo(_loc2_.id);
            if(_loc5_)
            {
               if(_loc5_.canGetReward)
               {
                  return true;
               }
               if(_loc5_.isComplete)
               {
                  _loc4_++;
               }
            }
            _loc6_++;
         }
         if(param1 == 2)
         {
            if(_loc4_ == _loc3_.length)
            {
               return false;
            }
            return true;
         }
         return false;
      }
   }
}

