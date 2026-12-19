package models.vo.module
{
   import com.game.utils.VoBasic;
   import models.managers.DateModelManager;
   
   public class ActivityTaskDataVo extends VoBasic
   {
      
      public var progress:Object;
      
      public var status:Number;
      
      public var taskId:Number;
      
      public function ActivityTaskDataVo()
      {
         super();
      }
      
      public function getShowProgress(param1:ActivityTaskVo) : String
      {
         var _loc10_:int = 0;
         var _loc2_:String = null;
         var _loc4_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:Array = param1.targetId.split(";");
         var _loc7_:Array = param1.targetNum.split(";");
         var _loc9_:int = param1.taskType;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         if(_loc9_ != 4)
         {
            _loc5_ = int(_loc7_[0]);
            _loc10_ = 0;
            while(_loc10_ < _loc8_.length)
            {
               _loc2_ = _loc8_[_loc10_];
               if(progress[_loc2_])
               {
                  _loc3_ = int(progress[_loc2_]);
                  break;
               }
               _loc10_++;
            }
            if(_loc9_ == 5)
            {
               _loc4_ = DateModelManager.getIns().onLineTime;
               _loc6_ = _loc3_;
               _loc6_ = _loc6_ + _loc4_;
               _loc6_ = int(_loc6_ / 60000);
               _loc3_ = _loc6_ = _loc6_ > _loc5_ ? _loc5_ : _loc6_;
            }
            return _loc3_ + "/" + _loc5_;
         }
         return "0/1";
      }
      
      public function setCanGetReward() : void
      {
         status = 1;
      }
      
      public function get canGetReward() : Boolean
      {
         return status == 1;
      }
      
      public function get isComplete() : Boolean
      {
         return status == 2;
      }
   }
}

