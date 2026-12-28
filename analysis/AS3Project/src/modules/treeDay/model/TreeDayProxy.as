package modules.treeDay.model
{
   import models.managers.EveryWeekManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ComposeSeedVo;
   import modules.utils.Unify;
   
   public class TreeDayProxy extends RequestProxy
   {
      
      public static const NAME:String = "PetElfProxy";
      
      private static var help:ComposeSeedVo;
      
      public function TreeDayProxy(param1:String = null, param2:Object = null)
      {
         super("PetElfProxy",param2);
      }
      
      public static function get helpVo() : ComposeSeedVo
      {
         if(!help)
         {
            help = Unify.vo(1,"ComposeSeed.xml");
         }
         return help;
      }
      
      public function start(param1:Object) : void
      {
         sendMessage("scene.playerFourthHandler.beginComposeSeed",startBack,param1);
      }
      
      private function startBack(param1:Object) : void
      {
         if(param1.composeSeed && param1.composeSeed.offlineDay)
            UserModelManager.getIns().getCurretPlayerInfo().composeSeed = param1.composeSeed;
         EveryWeekManager.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("OPEN_TD_GAME",1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","treeDay");
      }
      
      public function end(param1:Object) : void
      {
         sendMessage("scene.playerFourthHandler.endComposeSeed",endBack,param1);
      }
      
      private function endBack(param1:Object) : void
      {
         UserModelManager.getIns().getCurretPlayerInfo().composeSeed = param1.composeSeed;
         facade.sendNotification("GAME_OVER",param1);
      }
   }
}

