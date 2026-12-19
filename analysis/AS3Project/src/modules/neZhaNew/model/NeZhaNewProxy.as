package modules.neZhaNew.model
{
   import models.managers.ActivityTaskManager;
   import models.managers.BuffSceneManager;
   import models.proxys.RequestProxy;
   import models.vo.module.NeZhaNewVo;
   import modules.utils.Unify;
   
   public class NeZhaNewProxy extends RequestProxy
   {
      
      public static const NAME:String = "NeZhaNewProxy";
      
      private static var _helpVo:NeZhaNewVo;
      
      private static var _newRoleAct:Object;
      
      public function NeZhaNewProxy(param1:String = null, param2:Object = null)
      {
         super("NeZhaNewProxy",param2);
      }
      
      public static function get helpVo() : NeZhaNewVo
      {
         if(!_helpVo)
         {
            _helpVo = Unify.vo(1,"NeZhaNew.xml");
         }
         return _helpVo;
      }
      
      public static function get task() : Array
      {
         return ActivityTaskManager.getIns().getTasksByTaskClass(102);
      }
      
      public static function get onlineTask() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Array = NeZhaNewProxy.task;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].taskType == 5)
            {
               _loc1_.push(_loc2_[_loc3_]);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function get fightTask() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Array = NeZhaNewProxy.task;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].taskType == 1)
            {
               _loc1_.push(_loc2_[_loc3_]);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function setNewRoleAct(param1:Object) : void
      {
         if(param1.newRoleAct)
         {
            _newRoleAct = param1.newRoleAct;
            if(_newRoleAct.endTime)
            {
               Unify.setActivityEndTime(helpVo.activityId,_newRoleAct.endTime);
            }
         }
      }
      
      public static function getBuffIsGet() : Number
      {
         return _newRoleAct.buff;
      }
      
      public static function getEndTime() : Number
      {
         return _newRoleAct.endTime;
      }
      
      public function getBuff(param1:Object) : void
      {
         sendMessage("scene.holidayHandler.getNewRoleActBuffReward",getBuffBack,param1);
      }
      
      private function getBuffBack(param1:Object) : void
      {
         NeZhaNewProxy.setNewRoleAct(param1);
         if(param1.hasOwnProperty("buffs"))
         {
            this.alert(0,"领取成功");
            BuffSceneManager.getIns().data = param1;
            facade.sendNotification("NF_UPDATE_BUFF_SCENE");
         }
      }
      
      public function getReward(param1:Object) : void
      {
         sendMessage("scene.taskHandler.commitActivityTask",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         ActivityTaskManager.getIns().updateStatus(param1.qId,2);
         this.updateSaveData(param1);
      }
   }
}

