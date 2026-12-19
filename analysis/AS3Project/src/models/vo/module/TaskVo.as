package models.vo.module
{
   import com.game.utils.VoBasic;
   import models.managers.LevelModelManager;
   import modules.task.model.TaskModelManager;
   
   public class TaskVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var taskClass:int;
      
      public var taskType:int;
      
      public var isReset:int;
      
      public var isRepeat:int;
      
      public var level:int;
      
      public var preTaskId:int;
      
      public var nextTaskId:int;
      
      public var targetId:int;
      
      public var targetNum:int;
      
      public var dungeonId:int;
      
      public var dungeonIds:String;
      
      public var perDungeonId:String;
      
      public var describe:String;
      
      public var targetDescribe:String;
      
      public var difficulty:int;
      
      public var rewardId1:int;
      
      public var rewardId2:int;
      
      public var rewardId3:int;
      
      public var rewardId4:int;
      
      public var rewardId5:int;
      
      public var rewardId6:int;
      
      public var rewardId7:int;
      
      public var MonsterHp1:int;
      
      public var MonsterAtk1:int;
      
      public var MonsterHp2:int;
      
      public var MonsterAtk2:int;
      
      public var wantedTaskType:int = 1;
      
      public var icon:String;
      
      public var dungeonLevel:int;
      
      public var taskState:int;
      
      public var targetIdList:String;
      
      public var targetNumList:String;
      
      public var killListString:String = "";
      
      public var order:int = 0;
      
      public var order2:int = 0;
      
      public var isClose:int = 0;
      
      public var openModule:String;
      
      public var openModuleParam:String;
      
      public function TaskVo()
      {
         super();
      }
      
      public function cloneTaskVo() : TaskVo
      {
         var _loc2_:TaskVo = new TaskVo();
         var _loc1_:Object = this.cloneToObject();
         _loc2_.buildFromObject(_loc1_);
         return _loc2_;
      }
      
      public function get dungeonName() : String
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc3_:String = "";
         if(dungeonIds && dungeonIds.indexOf(";") >= 0)
         {
            _loc2_ = dungeonIds.split(";");
            _loc4_ = int(_loc2_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc1_ = LevelModelManager.getIns().getLevelByID(_loc2_[_loc5_]).name;
               _loc3_ += _loc1_;
               if(_loc5_ < _loc4_ - 1)
               {
                  _loc3_ += "、";
               }
               _loc5_++;
            }
         }
         else
         {
            _loc3_ = LevelModelManager.getIns().getLevelByID(dungeonId).name;
         }
         return _loc3_;
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         var _loc4_:Array = null;
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         super.buildFormXML(param1);
         killListString = "";
         if(targetIdList != null && targetIdList.length > 2)
         {
            _loc4_ = targetIdList.split(";");
            _loc3_ = targetNumList.split(";");
            _loc5_ = int(_loc4_.length);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc2_ = int(_loc4_[_loc6_]);
               killListString = TaskModelManager.getIns().getKillListString(killListString,_loc2_,taskType,_loc6_,_loc5_,0,_loc3_[_loc6_]);
               _loc6_++;
            }
            killListString = killListString.substr(0,killListString.length - 1);
         }
      }
   }
}

