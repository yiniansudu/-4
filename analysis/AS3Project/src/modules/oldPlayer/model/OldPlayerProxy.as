package modules.oldPlayer.model
{
   import models.constants.Const;
   import models.managers.ActivityTaskManager;
   import models.proxys.RequestProxy;
   import models.vo.module.OldPlayerReturnVo;
   import modules.utils.Unify;
   
   public class OldPlayerProxy extends RequestProxy
   {
      
      public static const NAME:String = "OldPlayerProxy";
      
      private static var _help:OldPlayerReturnVo;
      
      public function OldPlayerProxy(param1:String = null, param2:Object = null)
      {
         super("OldPlayerProxy",param2);
      }
      
      public static function get help() : OldPlayerReturnVo
      {
         if(!_help)
         {
            _help = Unify.vo(1,"OldPlayerReturn.xml");
         }
         return _help;
      }
      
      public static function get task() : Array
      {
         return ActivityTaskManager.getIns().getTasksByTaskClass(101);
      }
      
      public function getBuff(param1:Object) : void
      {
         sendMessage("scene.playerFourthHandler.getOldPlayerBuff",getBuffBack,param1);
      }
      
      private function getBuffBack(param1:Object) : void
      {
         Unify.currPlayer.oldPlayerReturn = param1.oldPlayerReturn;
         this.updateSaveData(param1);
      }
      
      public function getTaskReward(param1:Object) : void
      {
         sendMessage("scene.taskHandler.commitActivityTask",getTaskRewardBack,param1);
      }
      
      private function getTaskRewardBack(param1:Object) : void
      {
         ActivityTaskManager.getIns().updateStatus(param1.qId,2);
         Unify.currPlayer.oldPlayerReturn.returnScore = param1.returnScore;
         this.updateSaveData(param1);
      }
      
      public function getScoreReward(param1:Object) : void
      {
         sendMessage("scene.playerFourthHandler.getOldPlayerReturnScoreReward",getScoreRewardBack,param1,allBack);
      }
      
      private function getScoreRewardBack(param1:Object) : void
      {
         Unify.currPlayer.oldPlayerReturn = param1.oldPlayerReturn;
         this.updateSaveData(param1);
      }
      
      private function allBack(param1:Object) : void
      {
         if(param1.code == 500)
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
   }
}

