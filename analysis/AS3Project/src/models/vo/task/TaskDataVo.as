package models.vo.task
{
   import com.game.utils.VoBasic;
   import models.vo.module.TaskVo;
   import modules.task.model.TaskModelManager;
   
   public class TaskDataVo extends VoBasic
   {
      
      public var dungeonCnt:int = 0;
      
      public var collectedNum:int = 0;
      
      public var mobKilled:int = 0;
      
      public var killedList:Array = [];
      
      public var killListString:String = "";
      
      public function TaskDataVo()
      {
         super();
      }
      
      public function setKillListString(param1:TaskVo) : void
      {
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         var _loc7_:Object = null;
         var _loc6_:int = 0;
         killListString = "";
         var _loc5_:Array = param1.targetIdList.split(";");
         var _loc4_:Array = param1.targetNumList.split(";");
         var _loc9_:int = int(_loc5_.length);
         var _loc8_:int = 0;
         _loc11_ = 0;
         while(_loc11_ < _loc9_)
         {
            if(_loc6_ != 9)
            {
               _loc8_ = 0;
            }
            _loc3_ = int(_loc4_[_loc11_]);
            _loc2_ = int(_loc5_[_loc11_]);
            _loc10_ = 0;
            while(_loc10_ < killedList.length)
            {
               _loc7_ = killedList[_loc10_];
               if(_loc7_.modbId == _loc2_)
               {
                  _loc8_ = int(_loc7_.num);
               }
               if(_loc6_ == 10)
               {
                  _loc8_ = _loc5_.indexOf(_loc7_.modbId) == -1 ? 0 : 1;
               }
               _loc10_++;
            }
            _loc6_ = param1.taskType;
            killListString = TaskModelManager.getIns().getKillListString(killListString,_loc2_,_loc6_,_loc11_,_loc9_,_loc8_,_loc3_);
            _loc11_++;
         }
         killListString = killListString.substr(0,killListString.length - 1);
      }
   }
}

