package controllers
{
   import models.managers.UserModelManager;
   import models.vo.horse.HorseListVo;
   import models.vo.pet.PetListVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HorseUpgradeCmd extends SimpleCommand
   {
      
      private static var isUpgrade:int = 0;
      
      public function HorseUpgradeCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         var _loc4_:HorseListVo = UserModelManager.getIns().getCurretPlayerInfo().horseListVo;
         _loc4_.addFightExp(_loc2_);
         var _loc3_:PetListVo = UserModelManager.getIns().getCurretPlayerInfo().petListVo;
         _loc3_.addFightExp(_loc2_);
      }
   }
}

