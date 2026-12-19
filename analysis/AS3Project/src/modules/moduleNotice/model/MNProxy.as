package modules.moduleNotice.model
{
   import models.vo.module.ModuleNoticeVo;
   import models.vo.task.TaskInfoVo;
   import modules.moduleNotice.utils.MNConst;
   import modules.task.model.TaskModelManager;
   import modules.task.model.TaskProxy;
   import modules.utils.Unify;
   
   public class MNProxy extends TaskProxy
   {
      
      public static const NAME:String = "MNProxy";
      
      public function MNProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public static function getCurrTask(param1:int = 0) : Object
      {
         var _loc2_:TaskInfoVo = null;
         var _loc6_:int = 0;
         var _loc5_:ModuleNoticeVo = null;
         var _loc4_:Array = Unify.vos("ModuleNotice.xml");
         var _loc3_:Object = TaskModelManager.getIns().moduleNotice;
         Unify.arraySortByParam(_loc4_,"order");
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc6_];
            _loc2_ = TaskModelManager.getIns().getModuleNoticeData(_loc5_.id);
            if(_loc2_ && _loc2_.taskState == param1)
            {
               return {
                  "configVo":_loc5_,
                  "taskVo":_loc2_,
                  "i":_loc6_
               };
            }
            _loc6_++;
         }
         return null;
      }
      
      public static function get isOpen() : Boolean
      {
         var _loc3_:TaskInfoVo = null;
         var _loc1_:Object = TaskModelManager.getIns().moduleNotice;
         for(var _loc2_:String in _loc1_)
         {
            _loc3_ = _loc1_[_loc2_];
            if(_loc3_.taskState != 2)
            {
               return true;
            }
         }
         return false;
      }
      
      override public function commit(param1:Object) : void
      {
         sendMessage("scene.taskHandler.commitModuleNoticeTask",commitBack,param1);
      }
      
      override protected function commitBack(param1:Object) : void
      {
         var _loc2_:TaskInfoVo = TaskModelManager.getIns().getModuleNoticeData(param1.qId) as TaskInfoVo;
         if(_loc2_)
         {
            _loc2_.taskState = 2;
         }
         this.updateSaveData(param1);
         if(isOpen)
         {
            facade.sendNotification("UPDATE_MORE");
         }
         else
         {
            facade.sendNotification(MNConst.CLOSE_MAIN);
         }
      }
   }
}

